import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:itqan/features/nearby_mosques/presentation/nearby_mosques_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    NearbyMosquesService.resetRateLimitForTesting();
  });

  group('NearbyMosquesService', () {
    test('fails over after 503 and removes duplicate OSM IDs', () async {
      var calls = 0;
      final client = MockClient((request) async {
        calls++;
        expect(request.method, 'POST');
        expect(request.body, contains('amenity'));
        if (calls == 1) return http.Response('unavailable', 503);
        return http.Response(
          jsonEncode({
            'elements': [
              {
                'type': 'node',
                'id': 11,
                'lat': 41.9030,
                'lon': 12.4964,
                'tags': {'name': 'مسجد الاختبار'},
              },
              {
                'type': 'node',
                'id': 11,
                'lat': 41.9030,
                'lon': 12.4964,
                'tags': {'name': 'مسجد الاختبار'},
              },
              {
                'type': 'way',
                'id': 12,
                'center': {'lat': 41.9040, 'lon': 12.4964},
                'tags': {'amenity': 'mosque'},
              },
            ],
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      });
      addTearDown(client.close);

      final service = NearbyMosquesService(
        client: client,
        endpoints: const ['https://one.invalid/api', 'https://two.invalid/api'],
      );
      final mosques = await service.fetchNearbyMosques(
        latitude: 41.9028,
        longitude: 12.4964,
      );

      expect(calls, 2);
      expect(mosques, hasLength(2));
      expect(mosques.first.name, 'مسجد الاختبار');
      expect(mosques.last.name, 'مسجد دون اسم');
      expect(mosques.first.id, 'node/11');
      expect(mosques.last.id, 'way/12');
      expect(mosques.first.distanceMeters, lessThan(mosques.last.distanceMeters));
    });

    test('uses the regional hosted Overpass server first and falls back after 503', () async {
      var calls = 0;
      final client = MockClient((request) async {
        calls++;
        if (calls == 1) {
          expect(request.url.host, 'ovp.dresel.systems');
          expect(request.url.path, '/api-as/interpreter');
          return http.Response('unavailable', 503);
        }
        expect(request.url.host, 'overpass.private.coffee');
        return http.Response('{"elements":[]}', 200);
      });
      addTearDown(client.close);
      final service = NearbyMosquesService(client: client);

      expect(
        await service.fetchNearbyMosques(latitude: 15.3694, longitude: 44.1910),
        isEmpty,
      );
      expect(calls, 3); // fallback for 3 km, then one expanded 8 km query.
    });

    test('searches once at 3 km, expands once to 8 km, and caches a valid empty result', () async {
      var calls = 0;
      final client = MockClient((request) async {
        calls++;
        final query = Uri.splitQueryString(request.body)['data'] ?? '';
        if (calls == 1) expect(query, contains('(around:3000,'));
        if (calls == 2) expect(query, contains('(around:8000,'));
        return http.Response('{"elements":[]}', 200);
      });
      addTearDown(client.close);
      final service = NearbyMosquesService(
        client: client,
        endpoints: const ['https://one.invalid/api'],
      );

      expect(
        await service.fetchNearbyMosques(latitude: 41.9, longitude: 12.5),
        isEmpty,
      );
      expect(calls, 2);
      expect(service.lastSearchRadiusMeters, 8000);
      final cached = await service.readCachedNearbyMosques(
        latitude: 41.9,
        longitude: 12.5,
        requiredRadiusMeters: 3000,
      );
      expect(cached, isNotNull);
      expect(cached!.mosques, isEmpty);
      expect(cached.isStale, isFalse);
    });

    test('tries all endpoints after HTTP 429 and blocks immediate requests app-wide', () async {
      var firstCalls = 0;
      final firstClient = MockClient((_) async {
        firstCalls++;
        return http.Response('rate limited', 429, headers: {'retry-after': '90'});
      });
      addTearDown(firstClient.close);
      final firstService = NearbyMosquesService(
        client: firstClient,
        endpoints: const ['https://one.invalid/api', 'https://two.invalid/api'],
      );

      await expectLater(
        firstService.fetchNearbyMosques(latitude: 41.9, longitude: 12.5),
        throwsA(
          isA<NearbyMosquesException>()
              .having((error) => error.kind, 'kind', NearbyMosquesFailureKind.rateLimited)
              .having((error) => error.retryAfterSeconds, 'retryAfterSeconds', 90),
        ),
      );
      expect(firstCalls, 2);

      var secondCalls = 0;
      final secondClient = MockClient((_) async {
        secondCalls++;
        return http.Response('{"elements":[]}', 200);
      });
      addTearDown(secondClient.close);
      final secondService = NearbyMosquesService(
        client: secondClient,
        endpoints: const ['https://three.invalid/api'],
      );
      await expectLater(
        secondService.fetchNearbyMosques(latitude: 41.9, longitude: 12.5),
        throwsA(isA<NearbyMosquesException>()),
      );
      expect(secondCalls, 0);
    });

    test('continues to the next endpoint after a rate-limited response', () async {
      var calls = 0;
      final client = MockClient((request) async {
        calls++;
        if (request.url.host == 'one.invalid') {
          return http.Response('rate limited', 429, headers: {'retry-after': '90'});
        }
        return http.Response('{"elements":[]}', 200);
      });
      addTearDown(client.close);
      final service = NearbyMosquesService(
        client: client,
        endpoints: const ['https://one.invalid/api', 'https://two.invalid/api'],
      );

      expect(
        await service.fetchNearbyMosques(latitude: 41.9, longitude: 12.5),
        isEmpty,
      );
      expect(calls, 3); // fallback succeeds at 3 km; empty results expand to 8 km.
    });

    test('uses fresh local cache without another HTTP request', () async {
      var networkCalls = 0;
      final firstClient = MockClient((_) async {
        networkCalls++;
        return http.Response(
          jsonEncode({
            'elements': [
              {
                'type': 'node',
                'id': 25,
                'lat': 41.901,
                'lon': 12.5,
                'tags': {'name': 'مسجد محفوظ'},
              },
            ],
          }),
          200,
        );
      });
      addTearDown(firstClient.close);
      final firstService = NearbyMosquesService(
        client: firstClient,
        endpoints: const ['https://one.invalid/api'],
      );
      final original = await firstService.fetchNearbyMosques(
        latitude: 41.9,
        longitude: 12.5,
      );
      expect(original, hasLength(1));
      expect(networkCalls, 1);

      final secondClient = MockClient((_) async {
        networkCalls++;
        return http.Response('unexpected network request', 500);
      });
      addTearDown(secondClient.close);
      final secondService = NearbyMosquesService(
        client: secondClient,
        endpoints: const ['https://one.invalid/api'],
      );
      final fromCache = await secondService.fetchNearbyMosques(
        latitude: 41.9,
        longitude: 12.5,
      );
      expect(fromCache, hasLength(1));
      expect(fromCache.single.name, 'مسجد محفوظ');
      expect(networkCalls, 1);
    });

    test('returns expired local cache as stale data for offline fallback', () async {
      final savedAt = DateTime.now().subtract(const Duration(hours: 13));
      SharedPreferences.setMockInitialValues({
        'nearby_mosques_v2_41.900_12.500': jsonEncode({
          'latitude': 41.9,
          'longitude': 12.5,
          'radiusMeters': 3000,
          'savedAt': savedAt.toIso8601String(),
          'mosques': [
            {
              'id': 'node/42',
              'name': 'مسجد محفوظ قديماً',
              'latitude': 41.901,
              'longitude': 12.5,
              'address': 'بالقرب من موقعك الجغرافي',
              'facilities': ['صلوات الجماعة'],
              'isFridayMosque': false,
            },
          ],
        }),
      });

      final cached = await NearbyMosquesService().readCachedNearbyMosques(
        latitude: 41.9,
        longitude: 12.5,
        requiredRadiusMeters: 3000,
      );

      expect(cached, isNotNull);
      expect(cached!.isStale, isTrue);
      expect(cached.mosques.single.name, 'مسجد محفوظ قديماً');
    });

    test('coalesces simultaneous requests for the same location and radius', () async {
      var calls = 0;
      final client = MockClient((_) async {
        calls++;
        await Future<void>.delayed(const Duration(milliseconds: 20));
        return http.Response('{"elements":[]}', 200);
      });
      addTearDown(client.close);
      final service = NearbyMosquesService(
        client: client,
        endpoints: const ['https://one.invalid/api'],
      );

      final responses = await Future.wait([
        service.fetchNearbyMosques(latitude: 41.9, longitude: 12.5),
        service.fetchNearbyMosques(latitude: 41.9, longitude: 12.5),
      ]);

      expect(responses, everyElement(isEmpty));
      expect(calls, 2); // One request per radius (3 km, then 8 km), shared by both callers.
    });

    test('does not accept malformed JSON as an empty result', () async {
      final client = MockClient((_) async => http.Response('<html>bad gateway</html>', 200));
      addTearDown(client.close);
      final service = NearbyMosquesService(
        client: client,
        endpoints: const ['https://one.invalid/api'],
      );

      await expectLater(
        service.fetchNearbyMosques(latitude: 41.9, longitude: 12.5),
        throwsA(
          isA<NearbyMosquesException>().having(
            (error) => error.kind,
            'kind',
            NearbyMosquesFailureKind.invalidData,
          ),
        ),
      );
    });
  });
}
