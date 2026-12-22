import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:integration_test/integration_test.dart';
import 'package:itqan/core/notification/local_notifications_coordinator.dart';
import 'package:itqan/core/notification/notification_service.dart';
import 'package:itqan/features/fazakkir/application/fazakkir_notification_service.dart';
import 'package:itqan/features/fazakkir/application/scheduling_engine.dart';
import 'package:itqan/features/fazakkir/data/fazakkir_repository.dart';
import 'package:itqan/features/fazakkir/domain/models/quiet_hours.dart';
import 'package:itqan/features/fazakkir/domain/models/recurrence_rule.dart';
import 'package:itqan/features/fazakkir/domain/models/reminder_item.dart';
import 'package:itqan/features/fazakkir/domain/models/reminder_type.dart';
import 'package:itqan/features/prayer/services/prayer_notification_service.dart';
import 'package:itqan/features/prayer/services/prayer_times_service.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('verifies real Android scheduling for prayer, fazakkir, and journey notifications',
      (tester) async {
    await Hive.initFlutter();
    if (!Hive.isBoxOpen('settings')) {
      await Hive.openBox('settings');
    }

    await NotificationService().init();
    await PrayerNotificationService.instance.initialize();
    await FazakkirNotificationService.instance.initialize();

    final plugin = NotificationService().plugin;
    await plugin.cancelAll();

    // 1. Test Prayer Times real scheduling (Makkah coordinates)
    await PrayerTimesService.saveCoordinates(21.4225, 39.8262);
    final hasPrayerPerm =
        await PrayerNotificationService.instance.hasNotificationPermission();
    if (hasPrayerPerm) {
      await PrayerTimesService.scheduleUpcomingNotifications(
        days: 2,
        interactive: false,
      );
    }

    // 2. Test Fazakkir real scheduling
    final repo = FazakkirRepository.instance;
    await repo.saveQuietHours(const QuietHoursSettings(isEnabled: false));
    final now = DateTime.now();
    final targetTime = now.add(const Duration(minutes: 10));
    await repo.saveReminder(
      ReminderItem(
        id: 'device_test_fazakkir',
        category: ReminderTypeCategory.istighfar,
        title: 'اختبار فَذَكِّر على الجهاز',
        text: 'أستغفر الله العظيم وأتوب إليه',
        reference: 'اختبار فعلي',
        recurrenceRule:
            const RecurrenceRule(frequency: RecurrenceFrequency.daily),
        targetTimes: [TimeOfDay(hour: targetTime.hour, minute: targetTime.minute)],
        createdAt: now,
      ),
    );
    if (await FazakkirNotificationService.instance.hasNotificationPermission()) {
      await SchedulingEngine().rebuildSchedule(window: const Duration(hours: 24));
    }

    // 3. Test Journey reminder real scheduling
    if (hasPrayerPerm) {
      final journeyAt = now.add(const Duration(minutes: 20));
      await PrayerNotificationService.instance.scheduleJourneyReminder(
        id: 910099,
        title: 'اختبار تذكير الرحلة',
        body: 'ورد القرآن التجريبي',
        hour: journeyAt.hour,
        minute: journeyAt.minute,
      );
    }

    final pending = await plugin.pendingNotificationRequests();
    debugPrint('=== DEVICE PENDING NOTIFICATIONS COUNT: ${pending.length} ===');
    for (final p in pending) {
      debugPrint('Pending id=${p.id} title=${p.title} payload=${p.payload}');
    }

    if (hasPrayerPerm) {
      expect(
        pending.any((p) => (p.payload ?? '').startsWith('prayer:')),
        isTrue,
        reason: 'Expected prayer notifications to be scheduled on device',
      );
      expect(
        pending.any((p) => (p.payload ?? '').startsWith('fazakkir:')),
        isTrue,
        reason: 'Expected Fazakkir notifications to be scheduled on device',
      );
      expect(
        pending.any((p) => p.id == 910099),
        isTrue,
        reason: 'Expected Journey reminder notification to be scheduled on device',
      );
    }

    // Clean up test notifications
    await plugin.cancelAll();
    await LocalNotificationsCoordinator.rescheduleAll();
  });
}
