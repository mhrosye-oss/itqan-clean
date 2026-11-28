import 'dart:convert';
import 'dart:math';
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
class NearbyMosquesCacheEntry {
  const NearbyMosquesCacheEntry({
    required this.mosques,
    required this.searchedRadiusMeters,
    required this.savedAt,
  });

  final List<NearbyMosque> mosques;
  final double searchedRadiusMeters;
  final DateTime savedAt;

  bool get isStale =>
      DateTime.now().difference(savedAt) > NearbyMosquesService.cacheTtl;
}

class NearbyMosquesService {
  static DateTime? _blockedUntil;
  static int? _retryAfterSeconds;
  static final Map<String, DateTime> _endpointCooldowns = {};
  static final Map<String, int> _endpointFailures = {};
  static final Map<String, NearbyMosquesFailureKind> _endpointLastFailures = {};
  static final Map<String, Future<List<NearbyMosque>>> _inFlightRequests = {};
  static final Random _random = Random();
  static Future<void> _requestQueue = Future<void>.value();
  static DateTime? _lastNetworkRequestAt;

  static const Duration cacheTtl = Duration(hours: 12);

  @visibleForTesting
  static void resetRateLimitForTesting() {
    _blockedUntil = null;
    _retryAfterSeconds = null;
    _endpointCooldowns.clear();
    _endpointFailures.clear();
    _endpointLastFailures.clear();
    _inFlightRequests.clear();
    _requestQueue = Future<void>.value();
    _lastNetworkRequestAt = null;
  }

  NearbyMosquesService({http.Client? client, List<String>? endpoints})
      : _client = client ?? _sharedClient,
        _customEndpoints = endpoints;

  static final http.Client _sharedClient = http.Client();

  final http.Client _client;
  final List<String>? _customEndpoints;

  List<String> _endpointsFor(double latitude, double longitude) {
    if (_customEndpoints != null) return _customEndpoints!;
    String region;
    if (latitude >= -35 && latitude <= 38 && longitude >= -20 && longitude <= 55) {
      region = 'af';
    } else if (latitude >= -11 && latitude <= 82 && longitude >= 25 && longitude <= 180) {
      region = 'as';
    } else if (latitude >= 5 && latitude <= 85 && longitude >= -170 && longitude <= -25) {
      region = 'na';
    } else if (latitude >= -60 && latitude < 15 && longitude >= -120 && longitude <= -30) {
      region = 'sa';
    } else if (latitude >= -50 && latitude <= 35 && longitude >= 110 && longitude <= 180) {
      region = 'oc';
    } else if (longitude >= -35 && longitude <= 60 && latitude >= 34) {
      region = 'eu';
    } else {
      region = 'eu';
    }
    return [
      'https://overpass-api.de/api/interpreter',
      'https://overpass.private.coffee/api/interpreter',
      'https://ovp.dresel.systems/api-$region/interpreter',
      'https://maps.mail.ru/osm/tools/overpass/api/interpreter',
    ];
  }

  Future<http.Response> _sendSerializedRequest(
    Uri uri, {
    required Map<String, String> headers,
    required Map<String, String> body,
  }) async {
    final previous = _requestQueue;
    final released = Completer<void>();
    _requestQueue = released.future;
    await previous;
    try {
      final lastRequest = _lastNetworkRequestAt;
      if (lastRequest != null) {
        final elapsed = DateTime.now().difference(lastRequest);
        const minimumGap = Duration(seconds: 2);
        if (elapsed < minimumGap) {
          await Future<void>.delayed(minimumGap - elapsed);
        }
      }
      return await _client
          .post(uri, headers: headers, body: body)
          .timeout(const Duration(seconds: 28));
    } finally {
      _lastNetworkRequestAt = DateTime.now();
      released.complete();
    }
  }
  double _lastSearchRadiusMeters = 3000;

  double get lastSearchRadiusMeters => _lastSearchRadiusMeters;

  static String _cacheKey(double latitude, double longitude) =>
      'nearby_mosques_v3_${latitude.toStringAsFixed(3)}_${longitude.toStringAsFixed(3)}';

  /// حذف كل بيانات المساجد المخزنة محلياً (جميع إصدارات الكاش)
  static Future<void> clearAllCachedMosques() async {
    final preferences = await SharedPreferences.getInstance();
    final keys = preferences.getKeys().where(
      (k) => k.startsWith('nearby_mosques_'),
    );
    for (final key in keys) {
      await preferences.remove(key);
    }
  }

  static void _cooldownEndpoint(
    String endpoint, {
    String? retryAfterHeader,
    NearbyMosquesFailureKind failureKind = NearbyMosquesFailureKind.server,
  }) {
    final failures = (_endpointFailures[endpoint] ?? 0) + 1;
    _endpointFailures[endpoint] = failures;
    final backoffSeconds = min(300, pow(2, min(failures - 1, 8)).toInt()) +
        _random.nextInt(4);
    final advertised = int.tryParse(retryAfterHeader ?? '');
    final waitSeconds =
        max(backoffSeconds, advertised ?? 0).clamp(1, 3600).toInt();
    _endpointCooldowns[endpoint] =
        DateTime.now().add(Duration(seconds: waitSeconds));
    _endpointLastFailures[endpoint] = failureKind;
  }

  static int _retryAfterSecondsFrom(String? value) {
    final seconds = int.tryParse(value ?? '');
    if (seconds != null) return max(30, seconds).clamp(30, 3600).toInt();
    DateTime? retryAt = DateTime.tryParse(value ?? '');
    if (retryAt == null && value != null) {
      try {
        retryAt = DateFormat(
          "EEE, dd MMM yyyy HH:mm:ss 'GMT'",
          'en_US',
        ).parseUtc(value);
      } catch (_) {
        retryAt = null;
      }
    }
    if (retryAt != null) {
      return max(30, retryAt.difference(DateTime.now()).inSeconds)
          .clamp(30, 3600)
          .toInt();
    }
    return 30;
  }

  Future<NearbyMosquesCacheEntry?> readCachedNearbyMosques({
    required double latitude,
    required double longitude,
    required double requiredRadiusMeters,
  }) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final raw = preferences.getString(_cacheKey(latitude, longitude));
      if (raw == null) return null;
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return null;

      final centerLatitude = (decoded['latitude'] as num).toDouble();
      final centerLongitude = (decoded['longitude'] as num).toDouble();
      final coveredRadius = (decoded['radiusMeters'] as num).toDouble();
      final centerOffset = Geolocator.distanceBetween(
        latitude,
        longitude,
        centerLatitude,
        centerLongitude,
      );
      if (centerOffset > 120 || requiredRadiusMeters > coveredRadius) return null;

      final savedAt = DateTime.parse(decoded['savedAt'] as String);
      final rawMosques = decoded['mosques'];
      if (rawMosques is! List) return null;
      final mosques = <NearbyMosque>[];
      for (final rawMosque in rawMosques) {
        if (rawMosque is! Map<String, dynamic>) continue;
        final mosqueLatitude = (rawMosque['latitude'] as num).toDouble();
        final mosqueLongitude = (rawMosque['longitude'] as num).toDouble();
        final distance = Geolocator.distanceBetween(
          latitude,
          longitude,
          mosqueLatitude,
          mosqueLongitude,
        );
        if (distance > coveredRadius) continue;
        mosques.add(NearbyMosque(
          id: rawMosque['id'] as String,
          name: rawMosque['name'] as String,
          latitude: mosqueLatitude,
          longitude: mosqueLongitude,
          distanceMeters: distance,
          address: rawMosque['address'] as String,
          facilities: List<String>.from(rawMosque['facilities'] as List),
          isFridayMosque: rawMosque['isFridayMosque'] as bool,
        ));
      }
      mosques.sort((a, b) => a.distanceMeters.compareTo(b.distanceMeters));
      return NearbyMosquesCacheEntry(
        mosques: mosques,
        searchedRadiusMeters: coveredRadius,
        savedAt: savedAt,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeCache({
    required double latitude,
    required double longitude,
    required double radiusMeters,
    required List<NearbyMosque> mosques,
  }) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final payload = {
        'latitude': latitude,
        'longitude': longitude,
        'radiusMeters': radiusMeters,
        'savedAt': DateTime.now().toIso8601String(),
        'mosques': mosques
            .map((mosque) => {
                  'id': mosque.id,
                  'name': mosque.name,
                  'latitude': mosque.latitude,
                  'longitude': mosque.longitude,
                  'address': mosque.address,
                  'facilities': mosque.facilities,
                  'isFridayMosque': mosque.isFridayMosque,
                })
            .toList(),
      };
      await preferences.setString(
        _cacheKey(latitude, longitude),
        jsonEncode(payload),
      );
    } catch (e) {
      debugPrint('NearbyMosques cache write failed (${e.runtimeType})');
    }
  }

  /// جلب المساجد القريبة من الإحداثيات المعطاة
  Future<List<NearbyMosque>> fetchNearbyMosques({
    required double latitude,
    required double longitude,
    double radiusMeters = 3000,
    bool forceRefresh = false,
  }) async {
    final initialRadius = max(3000, radiusMeters).toDouble();

    // عند التحديث الإجباري: أعد تهيئة حالة الـ endpoints المحجوبة
    if (forceRefresh) {
      _blockedUntil = null;
      _retryAfterSeconds = null;
      _endpointCooldowns.clear();
      _endpointFailures.clear();
      _endpointLastFailures.clear();
    }

    final cached = await readCachedNearbyMosques(
      latitude: latitude,
      longitude: longitude,
      requiredRadiusMeters: initialRadius,
    );
    if (!forceRefresh && cached != null && !cached.isStale) {
      _lastSearchRadiusMeters = cached.searchedRadiusMeters;
      return cached.mosques;
    }

    final requestKey =
        '${_cacheKey(latitude, longitude)}_${initialRadius.round()}';
    final activeRequest = _inFlightRequests[requestKey];
    if (activeRequest != null) return activeRequest;

    final request = _searchAndCache(
      latitude: latitude,
      longitude: longitude,
      initialRadius: initialRadius,
    );
    _inFlightRequests[requestKey] = request;
    try {
      return await request;
    } finally {
      _inFlightRequests.remove(requestKey);
    }
  }

  Future<List<NearbyMosque>> _searchAndCache({
    required double latitude,
    required double longitude,
    required double initialRadius,
  }) async {
    // نجرب نطاقات متدرجة: المطلوب → 5 كم → 10 كم
    final radii = <double>[initialRadius];
    if (initialRadius < 5000) radii.add(5000);
    if (initialRadius < 10000) radii.add(10000);

    for (final radius in radii) {
      final results = await _fetchAtRadiusFromNetwork(
        latitude: latitude,
        longitude: longitude,
        radiusMeters: radius,
      );
      _lastSearchRadiusMeters = radius;
      if (results.isNotEmpty || radius == radii.last) {
        await _writeCache(
          latitude: latitude,
          longitude: longitude,
          radiusMeters: radius,
          mosques: results,
        );
        return results;
      }
    }
    return const [];
  }

  Future<List<NearbyMosque>> _fetchAtRadiusFromNetwork({
    required double latitude,
    required double longitude,
    required double radiusMeters,
  }) async {
    final blockedUntil = _blockedUntil;
    if (blockedUntil != null && DateTime.now().isBefore(blockedUntil)) {
      throw NearbyMosquesException(
        NearbyMosquesFailureKind.rateLimited,
        retryAfterSeconds: _retryAfterSeconds,
      );
    }

    final query = '''
[out:json][timeout:25];
(
  nwr["amenity"="mosque"](around:${radiusMeters.round()},$latitude,$longitude);
  nwr["building"="mosque"](around:${radiusMeters.round()},$latitude,$longitude);
  nwr["amenity"="place_of_worship"]["religion"="muslim"](around:${radiusMeters.round()},$latitude,$longitude);
  nwr["amenity"="place_of_worship"]["religion"="Islam"](around:${radiusMeters.round()},$latitude,$longitude);
  nwr["amenity"="place_of_worship"]["religion"="islamic"](around:${radiusMeters.round()},$latitude,$longitude);
);
out center 500;
''';

    Map<String, dynamic>? data;
    var lastFailure = NearbyMosquesFailureKind.network;
    int? rateLimitWaitSeconds;

    for (final endpoint in _endpointsFor(latitude, longitude)) {
      final cooldown = _endpointCooldowns[endpoint];
      if (cooldown != null && DateTime.now().isBefore(cooldown)) {
        lastFailure =
            _endpointLastFailures[endpoint] ?? NearbyMosquesFailureKind.server;
        continue;
      }
      try {
        final response = await _sendSerializedRequest(
          Uri.parse(endpoint),
          headers: const {
            'Content-Type': 'application/x-www-form-urlencoded',
            'Accept': 'application/json',
            'User-Agent': 'ItqanApp/1.0 (nearby mosque search; OpenStreetMap)',
          },
          body: {'data': query},
        );

        if (response.statusCode == 200) {
          final decoded = jsonDecode(utf8.decode(response.bodyBytes));
          if (decoded is Map<String, dynamic> && decoded['elements'] is List) {
            _endpointCooldowns.remove(endpoint);
            _endpointFailures.remove(endpoint);
            data = decoded;
            break;
          }
          lastFailure = NearbyMosquesFailureKind.invalidData;
          continue;
        }
        if (response.statusCode == 429) {
          final waitSeconds = _retryAfterSecondsFrom(
            response.headers['retry-after'],
          );
          rateLimitWaitSeconds = max(rateLimitWaitSeconds ?? 0, waitSeconds);
          lastFailure = NearbyMosquesFailureKind.rateLimited;
          _cooldownEndpoint(
            endpoint,
            retryAfterHeader: waitSeconds.toString(),
            failureKind: NearbyMosquesFailureKind.rateLimited,
          );
          continue;
        } else if (response.statusCode == 403 || response.statusCode >= 500) {
          lastFailure = NearbyMosquesFailureKind.server;
          _cooldownEndpoint(
            endpoint,
            retryAfterHeader: response.headers['retry-after'],
            failureKind: NearbyMosquesFailureKind.server,
          );
        } else {
          lastFailure = NearbyMosquesFailureKind.invalidData;
        }
        await Future<void>.delayed(const Duration(milliseconds: 250));
      } on NearbyMosquesException {
        rethrow;
      } on TimeoutException {
        lastFailure = NearbyMosquesFailureKind.timeout;
        _cooldownEndpoint(
          endpoint,
          failureKind: NearbyMosquesFailureKind.timeout,
        );
      } on FormatException {
        lastFailure = NearbyMosquesFailureKind.invalidData;
        _cooldownEndpoint(
          endpoint,
          failureKind: NearbyMosquesFailureKind.invalidData,
        );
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
        _cooldownEndpoint(endpoint, failureKind: lastFailure);
      }
    }

    if (data == null) {
      final endpoints = _endpointsFor(latitude, longitude);
      final allEndpointsCooling = endpoints.isNotEmpty &&
          endpoints.every((endpoint) {
            final cooldown = _endpointCooldowns[endpoint];
            return cooldown != null && DateTime.now().isBefore(cooldown);
          });
      if (rateLimitWaitSeconds != null && allEndpointsCooling) {
        _retryAfterSeconds = rateLimitWaitSeconds;
        _blockedUntil = DateTime.now().add(
          Duration(seconds: rateLimitWaitSeconds),
        );
        throw NearbyMosquesException(
          NearbyMosquesFailureKind.rateLimited,
          retryAfterSeconds: rateLimitWaitSeconds,
        );
      }
      throw NearbyMosquesException(lastFailure);
    }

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
