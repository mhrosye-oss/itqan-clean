import 'dart:convert';
import 'dart:math';
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

/// نموذج بيانات المسجد القريب
class NearbyMosque {
  final String id;
  final String name;
  final double latitude;
  final double longitude;
  final double distanceMeters;
  final String address;
  final List<String> facilities;
  final bool isFridayMosque;
  bool isFavorite;

  NearbyMosque({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.distanceMeters,
    required this.address,
    required this.facilities,
    required this.isFridayMosque,
    this.isFavorite = false,
  });

  /// المسافة منسقة بشكل مقروء
  String get distanceFormatted {
    if (distanceMeters < 1000) {
      return '${distanceMeters.round()} م';
    } else {
      return '${(distanceMeters / 1000).toStringAsFixed(1)} كم';
    }
  }

  /// الوقت التقديري مشياً (بمتوسط 4.5 كم/ساعة)
  String get timeToWalk {
    final minutes = (distanceMeters / (4500 / 60)).round();
    if (minutes <= 1) return 'دقيقة واحدة مشياً';
    if (minutes < 60) return '$minutes دقيقة مشياً';
    final hours = minutes ~/ 60;
    final rem = minutes % 60;
    return '$hours س $rem د مشياً';
  }

  /// الوقت التقديري بالسيارة (بمتوسط 30 كم/ساعة داخل المدينة)
  String get timeToDrive {
    final minutes = max(1, (distanceMeters / (30000 / 60)).round());
    return '$minutes دقيقة بالسيارة';
  }

  /// رابط الاتجاهات المباشر في خرائط جوجل
  String get googleMapsDirectionsUrl {
    return 'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude';
  }
}

enum NearbyMosquesFailureKind {
  network,
  dns,
  tls,
  timeout,
  rateLimited,
  server,
  invalidData,
}

class NearbyMosquesException implements Exception {
  const NearbyMosquesException(this.kind, {this.retryAfterSeconds});

  final NearbyMosquesFailureKind kind;
  final int? retryAfterSeconds;

  String get userMessage => switch (kind) {
        NearbyMosquesFailureKind.network =>
          'تعذر الاتصال بخوادم بيانات المساجد. تحقق من اتصال الإنترنت ثم أعد المحاولة.',
        NearbyMosquesFailureKind.dns =>
          'تعذر الوصول إلى عنوان خوادم المساجد (DNS). تحقق من الشبكة أو إعدادات DNS.',
        NearbyMosquesFailureKind.tls =>
          'تعذر إنشاء اتصال آمن بخوادم المساجد. تحقق من وقت الجهاز والشبكة ثم أعد المحاولة.',
        NearbyMosquesFailureKind.timeout =>
          'استغرق الاتصال بخوادم المساجد وقتاً طويلاً. أعد المحاولة بعد قليل.',
        NearbyMosquesFailureKind.rateLimited =>
          'خوادم المساجد مشغولة بسبب كثرة الطلبات. انتظر ${retryAfterSeconds ?? 120} ثانية قبل إعادة المحاولة.',
        NearbyMosquesFailureKind.server =>
          'خوادم بيانات المساجد غير متاحة مؤقتاً. أعد المحاولة لاحقاً.',
        NearbyMosquesFailureKind.invalidData =>
          'وصلت استجابة غير مفهومة من خوادم المساجد. أعد المحاولة لاحقاً.',
      };
}

/// خدمة جلب واستعلام المساجد القريبة عبر OpenStreetMap Overpass API
class NearbyMosquesService {
  static DateTime? _blockedUntil;
  static int? _retryAfterSeconds;

  @visibleForTesting
  static void resetRateLimitForTesting() {
    _blockedUntil = null;
    _retryAfterSeconds = null;
  }

  NearbyMosquesService({http.Client? client, List<String>? endpoints})
      : _client = client ?? _sharedClient,
        _endpoints = endpoints ?? _overpassEndpoints;

  static final http.Client _sharedClient = http.Client();

  static const List<String> _overpassEndpoints = [
    'https://overpass-api.de/api/interpreter',
    'https://overpass.kumi.systems/api/interpreter',
    'https://overpass.private.coffee/api/interpreter',
  ];

  final http.Client _client;
  final List<String> _endpoints;

  /// جلب المساجد القريبة من الإحداثيات المعطاة
  Future<List<NearbyMosque>> fetchNearbyMosques({
    required double latitude,
    required double longitude,
    double radiusMeters = 5000,
  }) async {
    final blockedUntil = _blockedUntil;
    if (blockedUntil != null && DateTime.now().isBefore(blockedUntil)) {
      throw NearbyMosquesException(
        NearbyMosquesFailureKind.rateLimited,
        retryAfterSeconds: _retryAfterSeconds,
      );
    }

    final query = '''
[out:json][timeout:18];
(
  nwr["amenity"="mosque"](around:${radiusMeters.round()},$latitude,$longitude);
  nwr["building"="mosque"](around:${radiusMeters.round()},$latitude,$longitude);
  nwr["amenity"="place_of_worship"]["religion"~"muslim|^\$",i](around:${radiusMeters.round()},$latitude,$longitude);
);
out center 300;
''';

    Map<String, dynamic>? data;
    var lastFailure = NearbyMosquesFailureKind.network;

    for (final endpoint in _endpoints) {
      try {
        final response = await _client
            .post(
              Uri.parse(endpoint),
              headers: const {
                'Content-Type': 'application/x-www-form-urlencoded',
                'Accept': 'application/json',
              },
              body: {'data': query},
            )
            .timeout(const Duration(seconds: 8));

        if (response.statusCode == 200) {
          final decoded = jsonDecode(utf8.decode(response.bodyBytes));
          if (decoded is Map<String, dynamic> && decoded['elements'] is List) {
            data = decoded;
            break;
          }
          lastFailure = NearbyMosquesFailureKind.invalidData;
          continue;
        }
        if (response.statusCode == 429) {
          final advertised = int.tryParse(response.headers['retry-after'] ?? '');
          final waitSeconds = (advertised ?? 120).clamp(60, 900).toInt();
          _retryAfterSeconds = waitSeconds;
          _blockedUntil = DateTime.now().add(Duration(seconds: waitSeconds));
          throw NearbyMosquesException(
            NearbyMosquesFailureKind.rateLimited,
            retryAfterSeconds: waitSeconds,
          );
        } else if (response.statusCode == 403 || response.statusCode >= 500) {
          lastFailure = NearbyMosquesFailureKind.server;
        } else {
          lastFailure = NearbyMosquesFailureKind.invalidData;
        }
        await Future<void>.delayed(const Duration(milliseconds: 250));
      } on NearbyMosquesException {
        rethrow;
      } on TimeoutException {
        lastFailure = NearbyMosquesFailureKind.timeout;
      } on FormatException {
        lastFailure = NearbyMosquesFailureKind.invalidData;
      } catch (e) {
        debugPrint('NearbyMosquesService request failed (${e.runtimeType})');
        final message = e.toString().toLowerCase();
        if (message.contains('handshake') ||
            message.contains('certificate') ||
            message.contains('tls') ||
            message.contains('ssl')) {
          lastFailure = NearbyMosquesFailureKind.tls;
        } else if (message.contains('failed host lookup') ||
            message.contains('name or service not known') ||
            message.contains('dns')) {
          lastFailure = NearbyMosquesFailureKind.dns;
        } else {
          lastFailure = NearbyMosquesFailureKind.network;
        }
      }
    }

    if (data == null) throw NearbyMosquesException(lastFailure);

    final elements = data['elements'] as List<dynamic>? ?? [];
    final List<NearbyMosque> mosques = [];
    final seenOsmIds = <String>{};

    for (final el in elements) {
      if (el is! Map<String, dynamic>) continue;
      final osmId = '${el['type'] ?? 'element'}/${el['id'] ?? ''}';
      if (osmId.endsWith('/') || !seenOsmIds.add(osmId)) continue;

      final double? mLat = (el['lat'] as num?)?.toDouble() ??
          (el['center']?['lat'] as num?)?.toDouble();
      final double? mLon = (el['lon'] as num?)?.toDouble() ??
          (el['center']?['lon'] as num?)?.toDouble();

      if (mLat == null || mLon == null) continue;

      final tags = (el['tags'] as Map<String, dynamic>?) ?? {};
      final String rawName = tags['name:ar'] as String? ??
          tags['name'] as String? ??
          tags['name:en'] as String? ??
          'مسجد دون اسم';

      // استخراج المرافق
      final List<String> facilities = [];
      final bool isFriday = rawName.contains('جامع') ||
          (tags['service_times']?.toString().contains('friday') ?? false);

      if (isFriday) facilities.add('صلاة الجمعة');
      if (tags['female:prayer_room'] == 'yes' || tags['women'] == 'yes') {
        facilities.add('مصلى نساء');
      }
      if (tags['wheelchair'] == 'yes') {
        facilities.add('ميسر لذوي الإعاقة');
      }
      if (tags['toilets'] == 'yes') {
        facilities.add('دورة مياه ووضوء');
      }
      if (facilities.isEmpty) {
        facilities.add('صلوات الجماعة');
      }

      // العنوان والحي
      final street = tags['addr:street'] as String?;
      final suburb = tags['addr:suburb'] as String? ?? tags['addr:district'] as String?;
      final city = tags['addr:city'] as String?;
      final List<String> addressParts = [
        if (suburb != null) 'حي $suburb',
        if (street != null) 'شارع $street',
        if (city != null) city,
      ];
      final address = addressParts.isNotEmpty
          ? addressParts.join(' - ')
          : 'بالقرب من موقعك الجغرافي';

      final distance = Geolocator.distanceBetween(latitude, longitude, mLat, mLon);

      mosques.add(NearbyMosque(
        id: osmId,
        name: rawName,
        latitude: mLat,
        longitude: mLon,
        distanceMeters: distance,
        address: address,
        facilities: facilities,
        isFridayMosque: isFriday,
      ));
    }

    // ترتيب المساجد من الأقرب إلى الأبعد
    mosques.sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
    return mosques;
  }

  /// فتح خرائط Google للتنقل والملاحة المباشرة إلى المسجد
  static Future<bool> openDirections({
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude',
    );
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  /// فتح خرائط Google للبحث العام عن المساجد حول الإحداثيات الحالية
  static Future<bool> openNearbySearchInMaps({
    required double latitude,
    required double longitude,
  }) async {
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=مسجد&query_place_id=&center=$latitude,$longitude',
    );
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
