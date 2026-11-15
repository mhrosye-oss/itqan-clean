import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:itqan/core/services/auth_service.dart';
import 'package:itqan/features/itqan_journey/data/journey_auth_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('stores the session token after a successful login', () async {
    late http.Request receivedRequest;
    final client = MockClient((request) async {
      receivedRequest = request;
      return http.Response(
        jsonEncode({
          'data': {
            'user': {'id': 42, 'name': 'Reader', 'email': 'reader@example.com'},
            'token': 'server-session-token',
          },
        }),
        200,
      );
    });
    final api = JourneyAuthApi(client: client, baseUrl: 'https://example.test');

    await api.login('reader@example.com', 'password');

    expect(receivedRequest.url.path, '/api/v1/auth/login');
    expect(
      jsonDecode(receivedRequest.body),
      {'email': 'reader@example.com', 'password': 'password'},
    );
    expect(await AuthService.getToken(), 'server-session-token');
    expect(
      await const FlutterSecureStorage().read(key: 'auth_token'),
      'server-session-token',
    );

    client.close();
  });

  test('does not store a token when login fails', () async {
    final client = MockClient(
      (_) async => http.Response('{"message":"Invalid credentials"}', 401),
    );
    final api = JourneyAuthApi(client: client, baseUrl: 'https://example.test');

    await expectLater(
      api.login('reader@example.com', 'wrong-password'),
      throwsA(isA<JourneyAuthException>()),
    );
    expect(await AuthService.getToken(), isNull);

    client.close();
  });

  test('syncs the selected locale using the authenticated API', () async {
    late http.Request receivedRequest;
    final client = MockClient((request) async {
      receivedRequest = request;
      return http.Response('{"success":true}', 200);
    });
    await AuthService.saveSession(
      name: 'Reader',
      email: 'reader@example.com',
      token: 'session-token',
      userId: 42,
    );
    final api = JourneyAuthApi(client: client, baseUrl: 'https://example.test');

    await api.updateLocale('en');

    expect(receivedRequest.method, 'PATCH');
    expect(receivedRequest.url.path, '/api/v1/me/locale');
    expect(receivedRequest.headers['authorization'], 'Bearer session-token');
    expect(jsonDecode(receivedRequest.body), {'locale': 'en'});
    client.close();
    client.close();
  });
  test('preserves the session when the server reports a missing bearer token',
      () async {
    final client = MockClient(
      (_) async => http.Response('{"message":"Unauthenticated"}', 401),
    );
    await AuthService.saveSession(
      name: 'Reader',
      email: 'reader@example.com',
      token: 'session-token',
      userId: 42,
    );
    final api = JourneyAuthApi(client: client, baseUrl: 'https://example.test');

    await expectLater(api.me(), throwsA(isA<JourneyAuthException>()));

    expect(await AuthService.getToken(), 'session-token');
    client.close();
  });

  test('clears the session when the server rejects an expired token', () async {
    final client = MockClient(
      (_) async => http.Response('{"message":"Invalid or expired token"}', 401),
    );
    await AuthService.saveSession(
      name: 'Reader',
      email: 'reader@example.com',
      token: 'session-token',
      userId: 42,
    );
    final api = JourneyAuthApi(client: client, baseUrl: 'https://example.test');

    await expectLater(api.me(), throwsA(isA<JourneyAuthException>()));

    expect(await AuthService.getToken(), isNull);
    client.close();
  });
}
