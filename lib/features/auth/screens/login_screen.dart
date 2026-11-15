import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../../core/services/auth_service.dart';
import '../../../core/services/fcm_service.dart';
import '../../../core/services/google_auth_service.dart';
import '../../itqan_journey/data/journey_auth_api.dart';
import 'register_screen.dart';
import '../../home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  final bool sessionExpired;

  const LoginScreen({super.key, this.sessionExpired = false});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  bool _remember = true;
  bool _obscure = true;
  late final JourneyAuthApi _api = JourneyAuthApi(client: http.Client());

  @override
  void initState() {
    super.initState();
    _restoreSavedCredentials();
    if (widget.sessionExpired) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _message('انتهت الجلسة. سجّل الدخول للمتابعة.');
      });
    }
  }

  Future<void> _restoreSavedCredentials() async {
    try {
      final saved = await AuthService.getSavedCredentials();
      if (!mounted || saved == null) return;
      _email.text = saved['email'] ?? '';
      _password.text = saved['pass'] ?? '';
    } catch (_) {
      if (mounted) _message('تعذر استعادة بيانات الدخول المحفوظة.');
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (_email.text.trim().isEmpty || _password.text.isEmpty) {
      _message('أدخل البريد وكلمة المرور.');
      return;
    }
    setState(() => _busy = true);
    try {
      await _api.login(_email.text.trim(), _password.text);
      await _registerPushNotifications();
      if (_remember) {
        await AuthService.saveCredentials(_email.text.trim(), _password.text);
      } else {
        await AuthService.clearCredentials();
      }
      if (mounted) {
        if (Navigator.canPop(context)) {
          Navigator.pop(context, true);
        } else {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
            (_) => false,
          );
        }
      }
    } catch (e) {
      _message('$e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _loginWithGoogle() async {
    setState(() => _busy = true);
    try {
      final result = await GoogleAuthService.signIn();
      if (!mounted) return;
      if (result.isCancelled) return;
      if (!result.success || result.firebaseIdToken == null) {
        _message(result.message ?? 'فشل تسجيل الدخول بواسطة Google');
        return;
      }

      // Send Firebase ID token to backend and store session token
      await _api.firebaseLogin(idToken: result.firebaseIdToken!);
      if (!mounted) return;
      _message('تم تسجيل الدخول بنجاح');

      await _registerPushNotifications();

      if (!mounted) return;
      if (Navigator.canPop(context)) {
        Navigator.pop(context, true);
      } else {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
          (_) => false,
        );
      }
    } catch (e) {
      if (mounted) _message('حدث خطأ أثناء الاتصال: $e');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _registerPushNotifications() async {
    try {
      final registered = await FcmService.registerCurrentDevice();
      if (!registered) {
        _message(
            'لم تُفعّل إشعارات إتقان. تحقق من إذن الإشعارات في إعدادات الجهاز.');
      }
    } catch (error) {
      _message('تم تسجيل الدخول، لكن تعذر تفعيل الإشعارات: $error');
    }
  }

  void _message(String value) => ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(value)));

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('تسجيل الدخول')),
        body: ListView(padding: const EdgeInsets.all(24), children: [
          const Icon(Icons.auto_awesome, size: 64),
          const SizedBox(height: 24),
          TextField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                  labelText: 'البريد الإلكتروني',
                  border: OutlineInputBorder())),
          const SizedBox(height: 16),
          TextField(
              controller: _password,
              obscureText: _obscure,
              decoration: InputDecoration(
                  labelText: 'كلمة المرور',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                      onPressed: () => setState(() => _obscure = !_obscure),
                      icon: Icon(_obscure
                          ? Icons.visibility
                          : Icons.visibility_off)))),
          CheckboxListTile(
              value: _remember,
              onChanged: (v) => setState(() => _remember = v ?? false),
              title: const Text('تذكر بيانات الدخول'),
              contentPadding: EdgeInsets.zero),
          FilledButton(
              onPressed: _busy ? null : _login,
              child: _busy
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: Colors.white))
                  : const Text('دخول')),
          const SizedBox(height: 16),
          Row(
            children: const [
              Expanded(child: Divider()),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'أو',
                  style: TextStyle(
                      color: Colors.grey, fontWeight: FontWeight.bold),
                ),
              ),
              Expanded(child: Divider()),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _busy ? null : _loginWithGoogle,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            icon: Image.network(
              'https://www.gstatic.com/images/branding/product/2x/googleg_48dp.png',
              width: 22,
              height: 22,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.g_mobiledata, size: 28, color: Colors.blue),
            ),
            label: const Text(
              'الدخول بواسطة Google',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),
          TextButton(
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                      builder: (_) => const RegisterScreen())),
              child: const Text('إنشاء حساب')),
          TextButton(
              onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
                  (_) => false),
              child: const Text('المتابعة كضيف'))
        ]),
      );
}
