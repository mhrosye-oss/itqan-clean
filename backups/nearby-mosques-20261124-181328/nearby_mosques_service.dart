import 'dart:convert';
import 'dart:math';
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

/// خدمة جلب واستعلام المساجد القريبة عبر OpenStreetMap Overpass API
class NearbyMosquesService {
  static const List<String> _overpassEndpoints = [
    'https://overpass-api.de/api/interpreter',
    'https://lz4.overpass-api.de/api/interpreter',
    'https://overpass.kumi.systems/api/interpreter',
  ];

  /// جلب المساجد القريبة من الإحداثيات المعطاة
  Future<List<NearbyMosque>> fetchNearbyMosques({
    required double latitude,
    required double longitude,
    double radiusMeters = 5000,
  }) async {
    final query = '''
[out:json][timeout:20];
(
  nwr["amenity"="mosque"](around:${radiusMeters.round()},$latitude,$longitude);
  nwr["building"="mosque"](around:${radiusMeters.round()},$latitude,$longitude);
  nwr["amenity"="place_of_worship"]["religion"~"muslim",i](around:${radiusMeters.round()},$latitude,$longitude);
);
out center 100;
''';

    Map<String, dynamic>? data;
    Exception? lastException;

    for (final endpoint in _overpassEndpoints) {
      try {
        final response = await http
            .post(
              Uri.parse(endpoint),
              headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
                'Accept': 'application/json',
                'User-Agent': 'ItqanQuranApp/1.0',
              },
              body: {'data': query},
            )
            .timeout(const Duration(seconds: 10));

        if (response.statusCode == 200) {
          data = jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
          break;
        }
        lastException = Exception(
          'Overpass endpoint returned HTTP ${response.statusCode}',
        );
      } catch (e) {
        lastException = Exception('Failed endpoint $endpoint: $e');
        continue;
      }
    }

    if (data == null) {
      if (lastException != null) {
        debugPrint('NearbyMosquesService error: $lastException');
      }
      throw lastException ?? Exception('No Overpass endpoint returned data');
    }

    final elements = data['elements'] as List<dynamic>? ?? [];
    final List<NearbyMosque> mosques = [];

    for (final el in elements) {
      if (el is! Map<String, dynamic>) continue;

      final double? mLat = (el['lat'] as num?)?.toDouble() ??
          (el['center']?['lat'] as num?)?.toDouble();
      final double? mLon = (el['lon'] as num?)?.toDouble() ??
          (el['center']?['lon'] as num?)?.toDouble();

      if (mLat == null || mLon == null) continue;

      final tags = (el['tags'] as Map<String, dynamic>?) ?? {};
      final String rawName = tags['name:ar'] as String? ??
          tags['name'] as String? ??
          tags['name:en'] as String? ??
          'مسجد';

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
        id: el['id'].toString(),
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
