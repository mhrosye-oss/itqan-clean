import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/core/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
  });

  test('migrates a legacy plaintext saved password into secure storage',
      () async {
    SharedPreferences.setMockInitialValues({
      'saved_email': 'reader@example.com',
      'saved_pass': 'legacy-secret',
    });
    FlutterSecureStorage.setMockInitialValues({});

    final credentials = await AuthService.getSavedCredentials();
    final preferences = await SharedPreferences.getInstance();
    const secureStorage = FlutterSecureStorage();

    expect(credentials, {
      'email': 'reader@example.com',
      'pass': 'legacy-secret',
    });
    expect(preferences.getString('saved_pass'), isNull);
    expect(
      await secureStorage.read(key: 'saved_pass_secure'),
      'legacy-secret',
    );
  });

  test('new saved passwords are not written to SharedPreferences', () async {
    await AuthService.saveCredentials('reader@example.com', 'new-secret');
    final preferences = await SharedPreferences.getInstance();
    const secureStorage = FlutterSecureStorage();

    expect(preferences.getString('saved_pass'), isNull);
    expect(
      await secureStorage.read(key: 'saved_pass_secure'),
      'new-secret',
    );
  });

  test('stores and clears the account id with its session', () async {
    await AuthService.saveSession(
      name: 'Reader',
      email: '',
      token: 'session-token',
      userId: 42,
    );
    expect(await AuthService.getUserId(), 42);

    await AuthService.saveSession(
      name: 'Reader without id',
      email: '',
      token: 'new-session-token',
    );
    expect(await AuthService.getUserId(), isNull);
  });

  test('expired sessions clear credentials and notify the app', () async {
    var notified = false;
    await AuthService.saveSession(
      name: 'Reader',
      email: 'reader@example.com',
      token: 'expired-token',
      userId: 42,
    );
    AuthService.setSessionExpiredHandler(() => notified = true);

    await AuthService.expireSession();

    AuthService.setSessionExpiredHandler(null);
    expect(await AuthService.isAuthenticated(), isFalse);
    expect(await AuthService.getUserId(), isNull);
    expect(notified, isTrue);
  });

  test('reads the canonical auth token key and keeps legacy compatibility',
      () async {
    final secureStorage = FlutterSecureStorage();
    await secureStorage.write(key: 'auth_token', value: 'canonical-token');

    expect(await AuthService.getToken(), 'canonical-token');

    await secureStorage.delete(key: 'auth_token');
    await secureStorage.write(key: 'itqan_bearer_token', value: 'legacy-token');

    expect(await AuthService.getToken(), 'legacy-token');
    expect(await secureStorage.read(key: 'auth_token'), 'legacy-token');
    expect(await secureStorage.read(key: 'itqan_bearer_token'), isNull);
  });
}
