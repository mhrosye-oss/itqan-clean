import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:itqan/features/nearby_mosques/presentation/nearby_mosques_service.dart';

void main() {
  group('NearbyMosquesService', () {
    test('uses the next endpoint after a server error and removes duplicate OSM IDs', () async {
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
        radiusMeters: 3000,
      );

      expect(calls, 2);
      expect(mosques, hasLength(2));
      expect(mosques.first.name, 'مسجد الاختبار');
      expect(mosques.last.name, 'مسجد دون اسم');
      expect(mosques.first.id, 'node/11');
      expect(mosques.last.id, 'way/12');
      expect(mosques.first.distanceMeters, lessThan(mosques.last.distanceMeters));
    });

    test('treats valid HTTP 200 with no elements as an empty result', () async {
      final client = MockClient((_) async => http.Response('{"elements":[]}', 200));
      addTearDown(client.close);
      final service = NearbyMosquesService(client: client, endpoints: const ['https://one.invalid']);

      expect(
        await service.fetchNearbyMosques(latitude: 41.9, longitude: 12.5),
        isEmpty,
      );
    });

    test('reports rate limiting after all endpoints return HTTP 429', () async {
      final client = MockClient((_) async => http.Response('rate limited', 429));
      addTearDown(client.close);
      final service = NearbyMosquesService(
        client: client,
        endpoints: const ['https://one.invalid', 'https://two.invalid'],
      );

      await expectLater(
        service.fetchNearbyMosques(latitude: 41.9, longitude: 12.5),
        throwsA(
          isA<NearbyMosquesException>().having(
            (error) => error.kind,
            'kind',
            NearbyMosquesFailureKind.rateLimited,
          ),
        ),
      );
    });

    test('does not accept malformed JSON as an empty result', () async {
      final client = MockClient((_) async => http.Response('<html>bad gateway</html>', 200));
      addTearDown(client.close);
      final service = NearbyMosquesService(client: client, endpoints: const ['https://one.invalid']);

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
