import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../data/fazakkir_repository.dart';
import '../../application/scheduling_engine.dart';
import '../../domain/models/reminder_item.dart';
import '../screens/fazakkir_dashboard_screen.dart';

/// زر الدخول المعتمد لخدمة «فَذَكِّر» في الصفحة الرئيسية لتطبيق إتقان
/// يتبع الهوية البصرية للأزرار الحالية، وليس بانراً إعلانياً
class FazakkirHomeButton extends StatefulWidget {
  const FazakkirHomeButton({super.key});

  @override
  State<FazakkirHomeButton> createState() => _FazakkirHomeButtonState();
}

class _FazakkirHomeButtonState extends State<FazakkirHomeButton> {
  String? _nextReminderTimeText;
  int _activeRemindersCount = 0;

  @override
  void initState() {
    super.initState();
    _loadStatus();
  }

  Future<void> _loadStatus() async {
    try {
      final repo = FazakkirRepository.instance;
      await repo.ensureInitialized();
      final reminders = await repo.getReminders();
      final active = reminders.where((r) => r.isActive).toList();

      if (mounted) {
        setState(() {
          _activeRemindersCount = active.length;
        });
      }

      final scheduler = SchedulingEngine();
      final occurrences = <({ReminderItem reminder, DateTime time})>[];
      final now = DateTime.now();

      for (final r in active) {
        final occs = scheduler.calculateOccurrences(
          reminder: r,
          from: now,
          window: const Duration(hours: 24),
        );
        for (final o in occs) {
          occurrences.add((reminder: r, time: o));
        }
      }

      if (occurrences.isNotEmpty) {
        occurrences.sort((a, b) => a.time.compareTo(b.time));
        final next = occurrences.first;
        final h = next.time.hour > 12
            ? next.time.hour - 12
            : (next.time.hour == 0 ? 12 : next.time.hour);
        final m = next.time.minute.toString().padLeft(2, '0');
        final period = next.time.hour >= 12 ? 'م' : 'ص';

        if (mounted) {
          setState(() {
            _nextReminderTimeText = '$h:$m $period';
          });
        }
      }
    } catch (_) {}
  }

  void _onTap() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const FazakkirDashboardScreen(),
      ),
    ).then((_) => _loadStatus());
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ItqanColors.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: _onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: ItqanColors.border),
            boxShadow: [
              BoxShadow(
                color: ItqanColors.ink.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              // الأيقونة المعبرة عن الذكر والتذكير الهادئ
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: ItqanColors.emerald.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.notifications_active_rounded,
                  color: ItqanColors.emerald,
                  size: 22,
                ),
              ),
              const SizedBox(width: 14),

              // العنوان والوصف الهادئ
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'فَذَكِّر',
                          style: TextStyle(
                            fontFamily: 'Amiri',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: ItqanColors.ink,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0x1A0A5C36),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'تذكير شخصي هادئ',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: ItqanColors.emerald,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _nextReminderTimeText != null
                          ? 'القادم: $_nextReminderTimeText'
                          : (_activeRemindersCount > 0
                              ? '$_activeRemindersCount أوراد نشطة'
                              : 'نظّم أورادك وأذكارك اليومية'),
                      style: ItqanTypography.caption.copyWith(
                        color: ItqanColors.inkSoft,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              // نقطة الحالة الهادئة وسهم الانتقال
              if (_nextReminderTimeText != null)
                Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: ItqanColors.correct,
                  ),
                ),

              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: ItqanColors.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
