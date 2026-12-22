import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:itqan/core/notification/notification_service.dart';
import 'package:itqan/features/fazakkir/application/fazakkir_notification_service.dart';
import 'package:itqan/features/fazakkir/application/scheduling_engine.dart';
import 'package:itqan/features/fazakkir/data/fazakkir_repository.dart';
import 'package:itqan/features/fazakkir/domain/models/interaction_record.dart';
import 'package:itqan/features/fazakkir/domain/models/quiet_hours.dart';
import 'package:itqan/features/fazakkir/domain/models/recurrence_rule.dart';
import 'package:itqan/features/fazakkir/domain/models/reminder_item.dart';
import 'package:itqan/features/fazakkir/domain/models/reminder_type.dart';
import 'package:itqan/features/prayer/services/prayer_times_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const notifChannel = MethodChannel('dexterous.com/flutter/local_notifications');
  const tzChannel = MethodChannel('flutter_timezone');

  late List<MethodCall> recordedCalls;
  late bool mockNotificationsEnabled;
  late bool mockExactAlarmsEnabled;
  late String mockTimezone;

  setUp(() {
    recordedCalls = <MethodCall>[];
    mockNotificationsEnabled = true;
    mockExactAlarmsEnabled = false;
    mockTimezone = 'Asia/Riyadh';
    SharedPreferences.setMockInitialValues(<String, Object>{});

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(notifChannel, (MethodCall call) async {
      recordedCalls.add(call);
      switch (call.method) {
        case 'initialize':
          return true;
        case 'areNotificationsEnabled':
          return mockNotificationsEnabled;
        case 'canScheduleExactNotifications':
          return mockExactAlarmsEnabled;
        case 'requestNotificationsPermission':
          return mockNotificationsEnabled;
        case 'requestExactAlarmsPermission':
          return mockExactAlarmsEnabled;
        case 'createNotificationChannel':
        case 'zonedSchedule':
        case 'cancel':
        case 'show':
          return null;
        default:
          return null;
      }
    });

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(tzChannel, (MethodCall call) async {
      if (call.method == 'getLocalTimezone') return mockTimezone;
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(notifChannel, null);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(tzChannel, null);
  });

  group('PrayerTimesService notification scheduling', () {
    test(
        'schedules 15-min reminder and adhan with inexact fallback when exact alarm is denied',
        () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'prayer_location_latitude': 21.4225,
        'prayer_location_longitude': 39.8262,
        'prayer_sound_mode': 'full',
      });
      mockNotificationsEnabled = true;
      mockExactAlarmsEnabled = false;

      await PrayerTimesService.scheduleUpcomingNotifications(
        days: 2,
        interactive: true,
      );

      final scheduled = recordedCalls
          .where((c) => c.method == 'zonedSchedule')
          .map((c) => Map<String, dynamic>.from(c.arguments as Map))
          .toList();

      expect(scheduled, isNotEmpty);

      final channelIds = scheduled
          .map((args) => (args['platformSpecifics'] as Map)['channelId'])
          .toSet();
      expect(channelIds, contains('prayer_reminder_v2'));
      expect(channelIds, contains('prayer_azan_full_v3'));

      for (final args in scheduled) {
        final specs = args['platformSpecifics'] as Map;
        expect(specs['scheduleMode'], equals('inexactAllowWhileIdle'));
      }
    });

    test(
        'non-interactive startup reschedule exits silently without saved coordinates',
        () async {
      await PrayerTimesService.scheduleUpcomingNotifications(
        days: 2,
        interactive: false,
      );

      final scheduled =
          recordedCalls.where((c) => c.method == 'zonedSchedule').toList();
      expect(scheduled, isEmpty);
    });
  });

  group('NotificationService timezone resilience', () {
    test('handles legacy timezone alias without throwing', () async {
      mockTimezone = 'Asia/Calcutta';
      await NotificationService().ensureTimeZoneInitialized(forceRefresh: true);
    });

    test('handles invalid timezone string without throwing', () async {
      mockTimezone = 'Invalid/Timezone_XYZ';
      await NotificationService().ensureTimeZoneInitialized(forceRefresh: true);
    });
  });

  group('SchedulingEngine & FazakkirNotificationService', () {
    test('everyXHours generates multiple occurrences within a day', () {
      final engine = SchedulingEngine();
      final from = DateTime(2026, 12, 19, 6, 0);
      final reminder = ReminderItem(
        id: 'rem_hourly',
        category: ReminderTypeCategory.istighfar,
        title: 'استغفار',
        text: 'أستغفر الله',
        reference: 'السنة',
        recurrenceRule: const RecurrenceRule(
          frequency: RecurrenceFrequency.everyXHours,
          interval: 4,
        ),
        targetTimes: const [TimeOfDay(hour: 8, minute: 0)],
        createdAt: from,
      );

      final occs = engine.calculateOccurrences(
        reminder: reminder,
        from: from,
        window: const Duration(hours: 24),
      );

      // 08:00, 12:00, 16:00, 20:00 on 19 Dec + 00:00, 04:00 (not matched since base is 08:00 on next day)
      expect(occs.map((d) => d.hour).toList(), [8, 12, 16, 20]);
    });

    test('once recurrence respects rule.startDate on a future day', () {
      final engine = SchedulingEngine();
      final from = DateTime(2026, 12, 19, 9, 0);
      final tomorrow = DateTime(2026, 12, 20);
      final reminder = ReminderItem(
        id: 'rem_once',
        category: ReminderTypeCategory.morningEvening,
        title: 'تذكير لمرة واحدة',
        text: 'سبحان الله',
        reference: 'السنة',
        recurrenceRule: RecurrenceRule(
          frequency: RecurrenceFrequency.once,
          startDate: tomorrow,
        ),
        targetTimes: const [TimeOfDay(hour: 10, minute: 30)],
        createdAt: from,
      );

      final occs = engine.calculateOccurrences(
        reminder: reminder,
        from: from,
        window: const Duration(hours: 48),
      );

      expect(occs, [DateTime(2026, 12, 20, 10, 30)]);
    });

    test('biweekly skips off-week anchored to startDate', () {
      final engine = SchedulingEngine();
      final start = DateTime(2026, 12, 4); // Friday
      final from = DateTime(2026, 12, 10, 8, 0); // Week 1 (off-week)
      final reminder = ReminderItem(
        id: 'rem_biweekly',
        category: ReminderTypeCategory.quranWird,
        title: 'سورة الكهف',
        text: 'قراءة سورة الكهف',
        reference: 'الحاكم',
        recurrenceRule: RecurrenceRule(
          frequency: RecurrenceFrequency.biweekly,
          weekdays: const [DateTime.friday],
          startDate: start,
        ),
        targetTimes: const [TimeOfDay(hour: 10, minute: 0)],
        createdAt: start,
      );

      // 11 Dec is week 1 (skip), 18 Dec is week 2 (match)
      final occs = engine.calculateOccurrences(
        reminder: reminder,
        from: from,
        window: const Duration(days: 10),
      );

      expect(occs, [DateTime(2026, 12, 18, 10, 0)]);
    });

    test('rebuildSchedule cancels previously tracked ids and tracks new ones',
        () async {
      final repo = FazakkirRepository.instance;
      await repo.saveQuietHours(const QuietHoursSettings(isEnabled: false));
      final futureHour = (DateTime.now().hour + 2) % 24;
      await repo.saveReminder(
        ReminderItem(
          id: 'rem_track_test',
          category: ReminderTypeCategory.istighfar,
          title: 'ورد',
          text: 'أستغفر الله',
          reference: 'السنة',
          recurrenceRule:
              const RecurrenceRule(frequency: RecurrenceFrequency.daily),
          targetTimes: [TimeOfDay(hour: futureHour, minute: 0)],
          createdAt: DateTime.now(),
        ),
      );

      final engine = SchedulingEngine();
      await engine.rebuildSchedule(window: const Duration(hours: 24));
      final firstScheduledCount =
          recordedCalls.where((c) => c.method == 'zonedSchedule').length;
      expect(firstScheduledCount, greaterThan(0));

      recordedCalls.clear();
      await engine.rebuildSchedule(window: const Duration(hours: 24));
      final cancelledCalls =
          recordedCalls.where((c) => c.method == 'cancel').toList();
      expect(cancelledCalls.length, equals(firstScheduledCount));
    });

    test('handleNotificationResponse records completion and snooze actions',
        () async {
      final repo = FazakkirRepository.instance;
      final now = DateTime.now();
      await repo.saveReminder(
        ReminderItem(
          id: 'rem_action_test',
          category: ReminderTypeCategory.istighfar,
          title: 'ورد',
          text: 'أستغفر الله',
          reference: 'السنة',
          recurrenceRule:
              const RecurrenceRule(frequency: RecurrenceFrequency.daily),
          targetTimes: const [TimeOfDay(hour: 9, minute: 0)],
          createdAt: now,
        ),
      );

      await FazakkirNotificationService.handleNotificationResponse(
        NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotificationAction,
          id: 50001,
          actionId: 'action_completed',
          payload: 'fazakkir:rem_action_test:${now.toIso8601String()}',
        ),
      );

      final recordsAfterComplete = await repo.getRecords();
      expect(
        recordsAfterComplete.any(
          (r) =>
              r.reminderId == 'rem_action_test' &&
              r.status == ReminderStatus.completed,
        ),
        isTrue,
      );

      await FazakkirNotificationService.handleNotificationResponse(
        NotificationResponse(
          notificationResponseType:
              NotificationResponseType.selectedNotificationAction,
          id: 50001,
          actionId: 'action_snooze',
          payload: 'fazakkir:rem_action_test:${now.toIso8601String()}',
        ),
      );

      final scheduledSnooze =
          recordedCalls.where((c) => c.method == 'zonedSchedule').toList();
      expect(scheduledSnooze, hasLength(1));
      final reminders = await repo.getReminders();
      final updated = reminders.firstWhere((r) => r.id == 'rem_action_test');
      expect(updated.snoozeUntil, isNotNull);
    });
  });
}

