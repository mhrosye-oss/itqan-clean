import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/fazakkir/application/fazakkir_notification_service.dart';
import '../../features/fazakkir/application/scheduling_engine.dart';
import '../../features/fazakkir/data/fazakkir_repository.dart';
import '../../features/prayer/services/prayer_notification_service.dart';
import '../../features/prayer/services/prayer_times_service.dart';
import 'notification_service.dart';

class JourneyReminderDefinition {
  const JourneyReminderDefinition({
    required this.key,
    required this.id,
    required this.title,
    required this.body,
    required this.defaultTime,
  });

  final String key;
  final int id;
  final String title;
  final String body;
  final String defaultTime;
}

/// Coordinates non-interactive local notification rescheduling on startup/resume.
class LocalNotificationsCoordinator {
  LocalNotificationsCoordinator._();

  static const List<JourneyReminderDefinition> journeyReminders = [
    JourneyReminderDefinition(
      key: 'quran',
      id: 910001,
      title: 'ورد القرآن',
      body: 'حان وقت وردك من القرآن الكريم.',
      defaultTime: '20:00',
    ),
    JourneyReminderDefinition(
      key: 'adhkar',
      id: 910002,
      title: 'الأذكار',
      body: 'خصص وقتاً لأذكارك اليومية.',
      defaultTime: '08:00',
    ),
    JourneyReminderDefinition(
      key: 'dua',
      id: 910003,
      title: 'الأدعية',
      body: 'تذكّر قراءة دعاء اليوم.',
      defaultTime: '19:00',
    ),
    JourneyReminderDefinition(
      key: 'tasks',
      id: 910004,
      title: 'مهام الرحلة',
      body: 'تحقق من مهام رحلتك غير المكتملة.',
      defaultTime: '18:00',
    ),
  ];

  static String validJourneyTime(String? value, String fallback) {
    if (value == null || !RegExp(r'^\d{2}:\d{2}$').hasMatch(value)) {
      return fallback;
    }
    final parts = value.split(':').map(int.tryParse).toList();
    if (parts[0] == null ||
        parts[1] == null ||
        parts[0]! > 23 ||
        parts[1]! > 59) {
      return fallback;
    }
    return value;
  }

  static Future<void> rescheduleAll({
    bool forceRefreshTimezone = false,
  }) async {
    try {
      await NotificationService().ensureTimeZoneInitialized(
        forceRefresh: forceRefreshTimezone,
      );
    } catch (e) {
      debugPrint('Timezone refresh failed: $e');
    }

    await _reschedulePrayerNotifications();
    await _rescheduleFazakkirReminders();
    await _rescheduleJourneyReminders();
  }

  static Future<void> _reschedulePrayerNotifications() async {
    try {
      if (!Hive.isBoxOpen('settings')) return;
      final rawPrefs = Hive.box('settings').get('prefs');
      final notificationsEnabled = rawPrefs is Map
          ? (rawPrefs['notifications'] ?? true) == true
          : true;
      if (!notificationsEnabled) return;

      await PrayerTimesService.scheduleUpcomingNotifications(
        interactive: false,
      );
    } catch (e) {
      debugPrint('Prayer startup reschedule failed: $e');
    }
  }

  static Future<void> _rescheduleFazakkirReminders() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isInitialized =
          prefs.getBool('fazakkir_is_initialized_v1') ?? false;
      final reminders = await FazakkirRepository.instance.getReminders();
      if (!isInitialized && reminders.isEmpty) return;

      if (!await FazakkirNotificationService.instance
          .hasNotificationPermission()) {
        return;
      }
      await SchedulingEngine().rebuildSchedule();
    } catch (e) {
      debugPrint('Fazakkir startup reschedule failed: $e');
    }
  }

  static Future<void> _rescheduleJourneyReminders() async {
    try {
      if (!Hive.isBoxOpen('settings')) return;
      final raw = Hive.box('settings').get('journey_reminders');
      if (raw is! Map) return;
      final saved = Map<String, dynamic>.from(raw);
      final enabledReminders = journeyReminders
          .where((item) => saved['${item.key}_enabled'] == true)
          .toList();
      if (enabledReminders.isEmpty) return;

      if (!await PrayerNotificationService.instance
          .hasNotificationPermission()) {
        return;
      }

      for (final reminder in enabledReminders) {
        final timeStr = validJourneyTime(
          saved['${reminder.key}_time']?.toString(),
          reminder.defaultTime,
        );
        final parts = timeStr.split(':').map(int.parse).toList();
        await PrayerNotificationService.instance.scheduleJourneyReminder(
          id: reminder.id,
          title: reminder.title,
          body: reminder.body,
          hour: parts[0],
          minute: parts[1],
        );
      }
    } catch (e) {
      debugPrint('Journey reminders startup reschedule failed: $e');
    }
  }
}

