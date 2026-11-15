import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:itqan/core/localization/app_localizations.dart';
import 'package:itqan/core/services/auth_service.dart';
import 'package:itqan/core/settings/app_settings_provider.dart';
import 'package:itqan/features/auth/screens/login_screen.dart';
import 'package:itqan/features/about/screens/about_screen.dart';
import 'package:itqan/features/ai/screens/ai_chat_screen.dart';
import 'package:itqan/features/settings/settings_service.dart';
import 'package:itqan/features/settings/settings_screen.dart';
import 'package:itqan/features/waqf/screens/waqf_screen.dart';
import 'package:itqan/features/kids/screens/kids_mode_screen.dart';
import 'package:itqan/features/contributors/screens/hall_of_fame_screen.dart';
import 'package:itqan/features/itqan_journey/world/presentation/itqan_world_screen.dart';
import 'package:itqan/features/itqan_journey/social_share/presentation/share_card_generator_screen.dart';
import 'package:itqan/features/itqan_journey/presentation/achievements_screen.dart';
import 'package:itqan/features/itqan_journey/presentation/profile_screen.dart';
import 'package:itqan/features/gamification/presentation/screens/leaderboard_screen.dart';
import 'package:itqan/features/fazakkir/presentation/screens/fazakkir_dashboard_screen.dart';
import 'package:itqan/features/circles/presentation/invitations_screen.dart';
import 'package:itqan/features/circles/presentation/my_circles_screen.dart';
import 'package:itqan/features/circles/presentation/my_tasks_screen.dart';
import 'package:itqan/features/circles/presentation/owner_dashboard_screen.dart';
import 'package:itqan/features/circles/domain/circles_providers.dart';

class CustomDrawer extends ConsumerStatefulWidget {
  const CustomDrawer({super.key});

  @override
  ConsumerState<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends ConsumerState<CustomDrawer> {
  Map<String, String>? _user;
  bool _isLoading = true;

  /// خريطة اللغات المدعومة: كود اللغة → اسمها بلغتها الأصلية
  static const _languages = {
    'ar': 'العربية',
    'en': 'English',
    'fr': 'Français',
    'id': 'Bahasa Indonesia',
    'bn': 'বাংলা',
    'hi': 'हिन्दी',
    'tr': 'Türkçe',
    'ur': 'اردو',
    'uz': "Oʻzbekcha",
    'es': 'Español',
  };

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await AuthService.getUser();
    if (mounted) {
      setState(() {
        _user = user;
        _isLoading = false;
      });
    }
  }

  Future<void> _logout() async {
    await AuthService.logout();
    if (!mounted) return;
    setState(() => _user = null);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  /// يفتح حوار اختيار اللغة ثم يطبّق اللغة المختارة على كامل التطبيق
  Future<void> _selectLanguage() async {
    final l = AppLocalizations.tr;
    final selected = await showDialog<Locale>(
      context: context,
      builder: (c) => SimpleDialog(
        title: Text(l(c, 'choose_language')),
        children: _languages.entries
            .map(
              (e) => SimpleDialogOption(
                onPressed: () => Navigator.pop(c, Locale(e.key)),
                child: Row(
                  children: [
                    Text(e.value, style: const TextStyle(fontSize: 16)),
                    if (Localizations.localeOf(c).languageCode == e.key) ...[
                      const SizedBox(width: 8),
                      const Icon(Icons.check, size: 16, color: Color(0xFF0A5C36)),
                    ],
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );

    if (selected == null || !mounted) return;

    try {
      // تغيير اللغة في AppSettingsProvider → سيُخطر AnimatedBuilder في app.dart
      await AppSettingsScope.of(context).setLocale(selected);

      if (!mounted) return;

      // تحديث settingsProvider (للتوافق مع الكود القديم)
      final langName = switch (selected.languageCode) {
        'en' => 'english',
        'fr' => 'french',
        'es' => 'spanish',
        'id' => 'indonesian',
        'hi' => 'hindi',
        'bn' => 'bengali',
        'tr' => 'turkish',
        'ur' => 'urdu',
        'uz' => 'uzbek',
        _ => 'arabic',
      };

      await ref
          .read(settingsProvider.notifier)
          .update(ref.read(settingsProvider).copyWith(language: langName));
    } catch (e) {
      if (mounted) {
        final errMsg = AppLocalizations.tr(context, 'language_error');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$errMsg$e')),
        );
      }
    }
  }

  void _open(Widget page) {
    Navigator.pop(context);
    Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
  }

  Future<void> _login() async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(builder: (_) => const LoginScreen()),
    );
    _loadUser();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.tr; // مختصر للترجمة
    final currentLang = Localizations.localeOf(context).languageCode;
    final currentLangName = _languages[currentLang] ?? 'العربية';

    return Drawer(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // ─── رأس الدرج ───────────────────────────────────────────────
            Container(
              color: const Color(0xFF0A5C36),
              padding: const EdgeInsets.all(20),
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: const Color(0xFFFFF4D0),
                          child: Icon(
                            _user == null ? Icons.person_outline : Icons.person,
                            color: const Color(0xFF0A5C36),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _user?['name'] ?? l(context, 'drawer_welcome'),
                          style: theme.textTheme.titleLarge?.copyWith(
                              color: Colors.white, fontWeight: FontWeight.w700),
                        ),
                        if (_user != null)
                          Text(_user?['email'] ?? '',
                              style: const TextStyle(color: Colors.white70)),
                        const SizedBox(height: 6),
                        if (_user == null)
                          OutlinedButton(
                            onPressed: _login,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: const BorderSide(color: Color(0xFFFFF4D0)),
                            ),
                            child: Text(l(context, 'drawer_login')),
                          ),
                        if (_user != null)
                          TextButton(
                            onPressed: _logout,
                            child: Text(l(context, 'drawer_logout'),
                                style: const TextStyle(color: Colors.white70)),
                          ),
                      ],
                    ),
            ),

            const Divider(),

            // ─── الرئيسية ─────────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.home_rounded, color: Color(0xFF0A5C36)),
              title: Text(l(context, 'home')),
              onTap: () => Navigator.pop(context),
            ),

            // ─── دوائري ───────────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.diversity_3_rounded, color: Color(0xFF0A5C36)),
              title: const Text('دوائري', style: TextStyle(fontWeight: FontWeight.bold)),
              onTap: () => _open(const MyCirclesScreen()),
            ),

            ListTile(
              leading: const Icon(Icons.assignment_turned_in_rounded, color: Color(0xFF0A5C36)),
              title: const Text('مهامي في الدوائر'),
              onTap: () => _open(const MyTasksScreen()),
            ),

            ListTile(
              leading: const Icon(Icons.mail_outline_rounded, color: Color(0xFF0A5C36)),
              title: const Text('دعواتي', style: TextStyle(fontWeight: FontWeight.bold)),
              trailing: const Icon(Icons.chevron_right_rounded, size: 18),
              onTap: () => _open(const InvitationsScreen()),
            ),

            if (ref.watch(hasOwnedCirclesProvider))
              ListTile(
                leading: const Icon(Icons.admin_panel_settings_rounded, color: Color(0xFFB76E79)),
                title: const Text('لوحة القائد', style: TextStyle(color: Color(0xFFB76E79), fontWeight: FontWeight.bold)),
                onTap: () => _open(const OwnerDashboardScreen()),
              ),

            // ─── فذكّر ────────────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.notifications_active_rounded,
                  color: Color(0xFF0A5C36)),
              title: Text(l(context, 'drawer_fazakkir')),
              onTap: () => _open(const FazakkirDashboardScreen()),
            ),

            // ─── عالم إتقان ───────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.explore_rounded,
                  color: Color(0xFFD4AF37)),
              title: Text(l(context, 'drawer_world')),
              onTap: () => _open(const ItqanWorldScreen()),
            ),

            // ─── الملف الشخصي ─────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.person_rounded,
                  color: Color(0xFF0A5C36)),
              title: Text(l(context, 'drawer_profile')),
              onTap: () => _open(const JourneyProfileScreen()),
            ),

            // ─── بطاقات المشاركة ──────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.share_rounded,
                  color: Color(0xFF0A5C36)),
              title: Text(l(context, 'drawer_share_cards')),
              onTap: () => _open(const ShareCardGeneratorScreen()),
            ),

            // ─── لوحة الصدارة ─────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.leaderboard_rounded,
                  color: Color(0xFF0A5C36)),
              title: Text(l(context, 'drawer_leaderboard')),
              onTap: () => _open(const LeaderboardScreen()),
            ),

            // ─── الأوسمة والإنجازات ───────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.military_tech_rounded,
                  color: Color(0xFFD4AF37)),
              title: Text(l(context, 'drawer_achievements')),
              onTap: () => _open(const JourneyAchievementsScreen()),
            ),

            // ─── الإعدادات ────────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.settings_rounded,
                  color: Color(0xFF0A5C36)),
              title: Text(l(context, 'settings')),
              onTap: () => _open(const SettingsScreen()),
            ),

            const Divider(),

            // ─── تغيير اللغة ──────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.language_rounded,
                  color: Color(0xFF0A5C36)),
              title: Text(l(context, 'drawer_language_title')),
              subtitle: Text(currentLangName,
                  style: const TextStyle(fontWeight: FontWeight.w500)),
              trailing: const Icon(Icons.arrow_drop_down),
              onTap: _selectLanguage,
            ),

            const Divider(),

            // ─── المساعد الذكي ────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.smart_toy_rounded),
              title: Text(l(context, 'drawer_ai')),
              onTap: () => _open(const AiChatScreen()),
            ),

            // ─── وضع الأطفال ──────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.child_care_rounded),
              title: Text(l(context, 'drawer_kids')),
              onTap: () => _open(const KidsModeScreen()),
            ),

            // ─── الصدقة الجارية ───────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.volunteer_activism_rounded),
              title: Text(l(context, 'drawer_waqf')),
              onTap: () => _open(const WaqfScreen()),
            ),

            // ─── المساهمون ────────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.diversity_3_rounded),
              title: Text(l(context, 'drawer_contributors')),
              onTap: () => _open(const HallOfFameScreen()),
            ),

            // ─── من نحن ───────────────────────────────────────────────────
            ListTile(
              leading: const Icon(Icons.info_outline_rounded),
              title: Text(l(context, 'drawer_about')),
              onTap: () => _open(const AboutScreen()),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
