import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/notification/notification_service.dart';

/// Owns only prayer notification channels, leaving other app notifications intact.
class PrayerNotificationService {
  PrayerNotificationService._();

  static final PrayerNotificationService instance =
      PrayerNotificationService._();

  FlutterLocalNotificationsPlugin get _plugin => NotificationService().plugin;
  bool _initialized = false;

  static const String _reminderChannelId = 'prayer_reminder_v2';
  static const String _azanShortChannelId = 'prayer_azan_short_v4';
  static const String _azanFullChannelId = 'prayer_azan_full_v3';
  static const String _journeyChannelId = 'journey_reminder_v1';

  Future<void> initialize() async {
    await NotificationService().init();
    if (_initialized) return;

    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      await android.createNotificationChannel(const AndroidNotificationChannel(
        _reminderChannelId,
        'تذكير الصلاة',
        description: 'تنبيه قبل دخول وقت الصلاة بخمس عشرة دقيقة',
        importance: Importance.high,
        playSound: true,
        sound: RawResourceAndroidNotificationSound('adhan'),
        audioAttributesUsage: AudioAttributesUsage.alarm,
      ));
      await android.createNotificationChannel(const AndroidNotificationChannel(
        _azanShortChannelId,
        'تنبيه الصلاة القصير',
        description: 'ملف الأذان المحلي عبر نظام الإشعارات',
        importance: Importance.max,
        playSound: true,
        sound: RawResourceAndroidNotificationSound('adhan'),
        audioAttributesUsage: AudioAttributesUsage.alarm,
      ));
      await android.createNotificationChannel(const AndroidNotificationChannel(
        _azanFullChannelId,
        'الأذان المحلي',
        description: 'ملف الأذان المحلي عبر نظام الإشعارات',
        importance: Importance.max,
        playSound: true,
        sound: RawResourceAndroidNotificationSound('adhan'),
        audioAttributesUsage: AudioAttributesUsage.alarm,
      ));
      await android.createNotificationChannel(const AndroidNotificationChannel(
        _journeyChannelId,
        'تذكيرات الرحلة',
        description:
            'تذكيرات محلية اختيارية للقرآن والأذكار والأدعية والمهام',
        importance: Importance.defaultImportance,
        playSound: true,
      ));
    }

    _initialized = true;
  }

  /// Non-prompting check used during background/startup rescheduling.
  Future<bool> hasNotificationPermission() async {
    await initialize();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      return await android.areNotificationsEnabled() ?? true;
    }
    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (ios != null) {
      final perms = await ios.checkPermissions();
      return perms?.isEnabled ?? false;
    }
    return false;
  }

  Future<bool> canScheduleExactAlarms() async {
    await initialize();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return true;
    return await android.canScheduleExactNotifications() ?? false;
  }

  /// Requests notification permission (and optionally exact alarm permission),
  /// allowing graceful fallback to inexact alarms if exact alarms are denied.
  Future<bool> requestPermissions({bool requestExactAlarms = true}) async {
    await initialize();

    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      final alreadyEnabled = await android.areNotificationsEnabled() ?? false;
      final notificationsGranted = alreadyEnabled
          ? true
          : (await android.requestNotificationsPermission() ?? false);
      if (!notificationsGranted) return false;

      if (requestExactAlarms && !await canScheduleExactAlarms()) {
        try {
          await android.requestExactAlarmsPermission();
        } catch (e) {
          debugPrint('Exact alarm permission request failed: $e');
        }
      }
      return true;
    }

    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (ios != null) {
      final granted = await ios.requestPermissions(
        alert: true,
        badge: false,
        sound: true,
      );
      return granted ?? false;
    }

    return false;
  }

  Future<void> cancelPrayerNotifications() async {
    await initialize();
    // Avoid pendingNotificationRequests: older release builds can fail while
    // Gson reconstructs persisted generic notification data. Prayer IDs are
    // deterministic, so cancel only the IDs owned by this service directly.
    final now = DateTime.now();
    for (var dayOffset = -1; dayOffset <= 6; dayOffset++) {
      final day = DateTime(now.year, now.month, now.day + dayOffset);
      for (var prayerIndex = 0; prayerIndex < 5; prayerIndex++) {
        final baseId = _notificationId(day, prayerIndex);
        await _plugin.cancel(baseId);
        await _plugin.cancel(baseId + 1);
      }
    }
  }

  int _notificationId(DateTime day, int prayerIndex) {
    final dateKey = day.year * 10000 + day.month * 100 + day.day;
    return dateKey * 10 + prayerIndex * 2;
  }

  Future<void> schedulePrayer({
    required int id,
    required String prayerName,
    required DateTime at,
    required bool playAzan,
    String soundMode = 'short',
    required String payload,
  }) async {
    await initialize();
    final tzTime = tz.TZDateTime.from(at, tz.local);
    if (!tzTime.isAfter(tz.TZDateTime.now(tz.local))) return;

    final channelId = !playAzan
        ? _reminderChannelId
        : soundMode == 'full'
            ? _azanFullChannelId
            : _azanShortChannelId;
    final channelName = !playAzan
        ? 'تذكير الصلاة'
        : soundMode == 'full'
            ? 'الأذان المحلي'
            : 'تنبيه الصلاة القصير';
    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: playAzan
          ? 'ملف الأذان المحلي عبر نظام الإشعارات'
          : 'تنبيه قبل دخول وقت الصلاة بخمس عشرة دقيقة',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@drawable/ic_notification',
      playSound: true,
      sound: const RawResourceAndroidNotificationSound('adhan'),
      audioAttributesUsage: AudioAttributesUsage.alarm,
    );
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: false,
      presentSound: true,
      sound: 'adhan.caf',
    );
    final details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    final useExact = await canScheduleExactAlarms();
    if (useExact) {
      try {
        await _plugin.zonedSchedule(
          id,
          playAzan ? 'حان وقت صلاة $prayerName' : 'اقترب وقت صلاة $prayerName',
          playAzan ? 'حيّ على الصلاة' : 'بقي 15 دقيقة على الصلاة',
          tzTime,
          details,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          payload: payload,
        );
        return;
      } catch (e) {
        debugPrint('Exact prayer alarm failed, falling back to inexact: $e');
      }
    }

    await _plugin.zonedSchedule(
      id,
      playAzan ? 'حان وقت صلاة $prayerName' : 'اقترب وقت صلاة $prayerName',
      playAzan ? 'حيّ على الصلاة' : 'بقي 15 دقيقة على الصلاة',
      tzTime,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload,
    );
  }

  Future<bool> requestReminderPermissions() async {
    await initialize();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      final alreadyEnabled = await android.areNotificationsEnabled() ?? false;
      if (alreadyEnabled) return true;
      return await android.requestNotificationsPermission() != false;
    }
    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (ios != null) {
      return await ios.requestPermissions(
            alert: true,
            badge: false,
            sound: true,
          ) ??
          false;
    }
    return false;
  }

  Future<void> scheduleJourneyReminder({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
  }) async {
    await initialize();
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    if (!scheduled.isAfter(now)) {
      scheduled = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day + 1,
        hour,
        minute,
      );
    }
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        _journeyChannelId,
        'تذكيرات الرحلة',
        channelDescription:
            'تذكيرات محلية اختيارية للقرآن والأذكار والأدعية والمهام',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
        icon: '@drawable/ic_notification',
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: false,
        presentSound: true,
      ),
    );
    await _plugin.zonedSchedule(
      id,
      title,
      body,
      scheduled,
      details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> cancelJourneyReminder(int id) async {
    await initialize();
    await _plugin.cancel(id);
  }
}
