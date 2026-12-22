import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/services/auth_service.dart';
import '../../../core/theme/colors.dart';
import '../../auth/screens/login_screen.dart';
import 'create_circle_screen.dart';
import 'my_circles_screen.dart';

class CirclesIntroScreen extends StatelessWidget {
  const CirclesIntroScreen({super.key, this.fromCirclesScreen = false});

  static const String leaderDashboardUrl =
      'https://blueviolet-viper-439935.hostingersite.com/leader/login';

  final bool fromCirclesScreen;

  Future<void> _openLeaderDashboard(BuildContext context) async {
    final uri = Uri.parse(leaderDashboardUrl);
    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذر فتح الرابط، يمكنك نسخه وفتحه في المتصفح.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تعذر فتح الرابط، يمكنك نسخه وفتحه في المتصفح.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _copyLink(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: leaderDashboardUrl));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم نسخ رابط لوحة تحكم القائد'),
        backgroundColor: ItqanColors.emerald,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<bool> _ensureAuthenticated(BuildContext context) async {
    final authenticated = await AuthService.isAuthenticated();
    if (authenticated) return true;
    if (!context.mounted) return false;
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(builder: (_) => const LoginScreen()),
    );
    return result == true;
  }

  Future<void> _enterCircles(BuildContext context) async {
    if (fromCirclesScreen) {
      Navigator.pop(context);
      return;
    }
    final isAuthed = await _ensureAuthenticated(context);
    if (!isAuthed || !context.mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MyCirclesScreen()),
    );
  }

  Future<void> _openCreateCircle(BuildContext context) async {
    final isAuthed = await _ensureAuthenticated(context);
    if (!isAuthed || !context.mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CreateCircleScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ItqanColors.cream,
        appBar: AppBar(
          backgroundColor: ItqanColors.cream,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            'خدمة الدوائر',
            style: TextStyle(
              fontFamily: 'Tajawal',
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: ItqanColors.ink,
            ),
          ),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          children: [
            // Hero Banner
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [ItqanColors.emeraldDark, ItqanColors.emerald],
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: ItqanColors.emerald.withValues(alpha: 0.22),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Icon(
                      Icons.diversity_3_rounded,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'مرحباً بك في خدمة الدوائر',
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'مساحة جماعية تجمعك بالأسرة أو طلاب الحلقة أو الأصدقاء للتعاون على الطاعة، ومتابعة المهام القرآنية والأذكار والختمات الجماعية بسهولة وتنظيم.',
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 13.5,
                      height: 1.65,
                      color: Colors.white.withValues(alpha: 0.92),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'ماذا تقدم لك الخدمة؟',
              style: TextStyle(
                fontFamily: 'Tajawal',
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: ItqanColors.ink,
              ),
            ),
            const SizedBox(height: 12),

            const _FeatureTile(
              icon: Icons.groups_rounded,
              iconColor: ItqanColors.emerald,
              title: 'إنشاء دوائر متعددة',
              subtitle:
                  'أنشئ دائرة عائلية أو حلقة تحفيظ أو مجموعة صحبة خير، وادعُ الأعضاء برمز الانضمام أو عبر QR.',
            ),
            const SizedBox(height: 10),
            const _FeatureTile(
              icon: Icons.checklist_rounded,
              iconColor: Color(0xFF0284C7),
              title: 'متابعة المهام والختمات',
              subtitle:
                  'وزّع الأوراد والمهام اليومية وتابع نسب الإنجاز والتسبيح والختمات الجماعية لحظة بلحظة.',
            ),
            const SizedBox(height: 10),
            const _FeatureTile(
              icon: Icons.forum_outlined,
              iconColor: ItqanColors.roseGold,
              title: 'همسات وتحفيز مستمر',
              subtitle:
                  'تواصل هادئ مع أعضاء الدائرة عبر الهمسات والإشعارات لتشجيعهم على الثبات والاستمرار.',
            ),

            const SizedBox(height: 22),

            // Leader / Admin Web Dashboard Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: ItqanColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: ItqanColors.roseGold.withValues(alpha: 0.45),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: ItqanColors.ink.withValues(alpha: 0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: ItqanColors.roseGold.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.admin_panel_settings_rounded,
                          color: ItqanColors.roseGold,
                          size: 23,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'إدارة متكاملة للقائد والأدمن',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: ItqanColors.ink,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'بعد إنشاء حساب للقائد، يمكنه إدارة الخدمة المتكاملة من رابط الموقع عبر لوحة تحكم متكاملة تشمل إدارة الدوائر والأعضاء والمهام والتقارير:',
                    style: TextStyle(
                      fontFamily: 'Tajawal',
                      fontSize: 13,
                      height: 1.6,
                      color: ItqanColors.inkSoft,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: ItqanColors.cream,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: ItqanColors.border),
                    ),
                    child: const SelectableText(
                      leaderDashboardUrl,
                      textDirection: TextDirection.ltr,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: ItqanColors.emeraldDark,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () => _openLeaderDashboard(context),
                          icon: const Icon(Icons.open_in_new_rounded, size: 18),
                          label: const Text(
                            'فتح لوحة التحكم',
                            style: TextStyle(
                              fontFamily: 'Tajawal',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: ItqanColors.emerald,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton.icon(
                        onPressed: () => _copyLink(context),
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        label: const Text(
                          'نسخ الرابط',
                          style: TextStyle(
                            fontFamily: 'Tajawal',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: ItqanColors.emeraldDark,
                          side: BorderSide(
                            color: ItqanColors.emerald.withValues(alpha: 0.4),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Bottom Actions
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _enterCircles(context),
                icon: const Icon(Icons.arrow_back_rounded),
                label: Text(
                  fromCirclesScreen
                      ? 'العودة إلى الرفقة الصالحة'
                      : 'دخول إلى الرفقة الصالحة',
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: ItqanColors.emerald,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _openCreateCircle(context),
                icon: const Icon(Icons.add_circle_outline_rounded),
                label: const Text(
                  'إنشاء دائرة جديدة',
                  style: TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: ItqanColors.emeraldDark,
                  side: BorderSide(
                    color: ItqanColors.emerald.withValues(alpha: 0.45),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: ItqanColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ItqanColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: ItqanColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 12.5,
                    height: 1.5,
                    color: ItqanColors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
