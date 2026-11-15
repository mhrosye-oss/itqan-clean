import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:itqan/core/services/auth_service.dart';
import 'package:itqan/features/auth/screens/login_screen.dart';
import 'package:itqan/shared/widgets/itqan_points_icon.dart';
import '../../../itqan_journey/application/itqan_journey_provider.dart';
import '../../../itqan_journey/world/presentation/itqan_world_screen.dart';

class JourneyBanner extends ConsumerStatefulWidget {
  const JourneyBanner({super.key});

  @override
  ConsumerState<JourneyBanner> createState() => _JourneyBannerState();
}

class _JourneyBannerState extends ConsumerState<JourneyBanner>
    with WidgetsBindingObserver {
  bool _authChecked = false;
  bool _isGuest = true;
  bool _checkingSession = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    Future.microtask(_refreshSessionAndJourney);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshSessionAndJourney();
    }
  }

  Future<void> _refreshSessionAndJourney() async {
    if (_checkingSession) return;
    _checkingSession = true;
    try {
      final token = await AuthService.getToken();
      final authenticated = token != null && token.trim().isNotEmpty;
      if (!mounted) return;
      setState(() {
        _authChecked = true;
        _isGuest = !authenticated;
      });
      if (!authenticated) return;

      await ref.read(itqanJourneyProvider.notifier).loadAll();
      final refreshedToken = await AuthService.getToken();
      if (mounted && (refreshedToken == null || refreshedToken.trim().isEmpty)) {
        setState(() => _isGuest = true);
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _authChecked = true;
          _isGuest = true;
        });
      }
    } finally {
      _checkingSession = false;
    }
  }

  /// المستخدم غير المسجل: عند الضغط على «ابدأ رحلتك» ينتقل إلى شاشة تسجيل الدخول
  Future<void> _handleStartJourney() async {
    if (_isGuest) {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      );
      if (mounted) await _refreshSessionAndJourney();
    } else {
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(builder: (_) => const ItqanWorldScreen()),
      );
    }
  }

  Widget _guestCard(BuildContext context) => Card(
        clipBehavior: Clip.antiAlias,
        color: const Color(0xFF0A5C36),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: InkWell(
          onTap: _handleStartJourney,
          child: const Padding(
            padding: EdgeInsets.all(18),
            child: Directionality(
              textDirection: TextDirection.rtl,
              child: Row(
                children: [
                  Icon(Icons.auto_stories_rounded, color: Color(0xFFFFF4D0), size: 32),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ابدأ رحلتك',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'سجّل دخولك لحفظ وردك ومتابعة مهامك وعالم إتقان',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.chevron_left, color: Color(0xFFFFF4D0)),
                ],
              ),
            ),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(itqanJourneyProvider);
    final profile = state.profile;
    if (!_authChecked) {
      return const Card(
        child: SizedBox(
          height: 118,
          child: Center(child: CircularProgressIndicator(color: Color(0xFF0A5C36))),
        ),
      );
    }
    if (_isGuest) return _guestCard(context);
    if (state.loading && profile == null) {
      return const Card(
        child: SizedBox(
          height: 118,
          child: Center(child: CircularProgressIndicator(color: Color(0xFF0A5C36))),
        ),
      );
    }
    if (state.error != null && profile == null) {
      return Card(
        child: ListTile(
          title: const Text('تعذر تحميل رحلتك'),
          subtitle: Text(state.error!),
          trailing: IconButton(
            tooltip: 'إعادة المحاولة',
            icon: const Icon(Icons.refresh, color: Color(0xFF0A5C36)),
            onPressed: () => ref.read(itqanJourneyProvider.notifier).loadAll(),
          ),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute<void>(
              builder: (_) => const ItqanWorldScreen(),
            ),
          ),
        ),
      );
    }
    if (profile == null) return const SizedBox.shrink();

    final stats = profile['stats'] is Map ? profile['stats'] as Map : const {};
    final level = stats['level'] is Map ? stats['level'] as Map : const {};
    final rawProgress = level['progress_percentage'];
    final progress = rawProgress is num
        ? (rawProgress.toDouble() / 100).clamp(0.0, 1.0)
        : null;
    final totalPoints = stats['total_xp'] ?? 0;
    final journey = state.journey;
    final rawStage = journey?['current_stage'];
    final currentStage = rawStage is Map ? rawStage : const {};
    final stageTitle = currentStage['name'] ?? currentStage['title'];

    return Card(
      color: const Color(0xFF0A5C36),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (_) => const ItqanWorldScreen(),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.auto_stories_rounded,
                        color: Color(0xFFFFF4D0), size: 32),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'رحلتك إلى الإتقان',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'المستوى ${level['number'] ?? 1} • ${level['title'] ?? 'المبتدئ'}',
                            style: const TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        ItqanPointsBadge(
                          points: totalPoints,
                          iconSize: 16,
                          style: const TextStyle(
                            color: Color(0xFFFFF4D0),
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                if (progress != null) ...[
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFFD4AF37)),
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        stageTitle == null
                            ? 'افتح عالم إتقان لمتابعة مهامك العشرين'
                            : 'المرحلة الحالية: $stageTitle',
                        style: const TextStyle(color: Color(0xFFFFF4D0), fontSize: 12),
                      ),
                    ),
                    const Icon(Icons.chevron_left, color: Color(0xFFFFF4D0)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
