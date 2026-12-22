import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../../core/notification/notification_service.dart';
import '../data/fazakkir_repository.dart';
import '../domain/models/interaction_record.dart';
import '../domain/models/reminder_item.dart';

/// خدمة الإشعارات الخاصة حصراً بـ «فَذَكِّر»
class FazakkirNotificationService {
  FazakkirNotificationService._();
  static final FazakkirNotificationService instance =
      FazakkirNotificationService._();

  FlutterLocalNotificationsPlugin get _plugin => NotificationService().plugin;
  bool _initialized = false;

  static const String channelId = 'itqan_fazakkir_channel_v3';
  static const String channelName = 'تذكيرات فَذَكِّر';
  static const String channelDescription =
      'إشعارات الأوراد والأذكار الهادئة لتطبيق إتقان';

  // نطاق المعرفات الخاصة بخدمة فَذَكِّر (50,000 إلى 89,999) لضمان عدم التداخل مع مواقيت الصلاة
  static const int _baseNotificationId = 50000;
  static const int _idRangeSize = 40000;
  static const String _scheduledIdsPrefsKey = 'fazakkir_scheduled_ids_v1';

  Future<void> initialize({
    void Function(NotificationResponse)? onNotificationResponse,
  }) async {
    if (onNotificationResponse != null) {
      NotificationService().setNotificationResponseHandler(
        'fazakkir',
        onNotificationResponse,
      );
    }

    await NotificationService().init();
    if (_initialized) return;

    // إنشاء قناة إشعار أندرويد مستقلة وهادئة
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin != null) {
      const channel = AndroidNotificationChannel(
        channelId,
        channelName,
        description: channelDescription,
        importance: Importance.high,
        playSound: true,
        enableVibration: true,
      );
      await androidPlugin.createNotificationChannel(channel);
    }

    _initialized = true;
  }

  /// فحص الصلاحيات بدون إظهار نوافذ نظام (مناسب لإعادة الجدولة التلقائية)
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

  /// فحص وطلب صلاحيات الإشعارات والتنبيه الدقيق
  Future<({bool notificationsGranted, bool exactAlarmGranted})>
      checkAndRequestPermissions({bool requestExactAlarm = false}) async {
    await initialize();

    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      final alreadyEnabled = await android.areNotificationsEnabled() ?? false;
      final notif = alreadyEnabled
          ? true
          : (await android.requestNotificationsPermission() ?? false);
      var exact = await android.canScheduleExactNotifications() ?? false;
      if (!exact && requestExactAlarm) {
        try {
          exact = await android.requestExactAlarmsPermission() ?? false;
        } catch (e) {
          debugPrint('Fazakkir exact alarm permission request failed: $e');
        }
      }
      return (notificationsGranted: notif, exactAlarmGranted: exact);
    }

    final ios = _plugin.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    if (ios != null) {
      final res = await ios.requestPermissions(alert: true, sound: true);
      return (
        notificationsGranted: res ?? false,
        exactAlarmGranted: true,
      );
    }

    return (notificationsGranted: false, exactAlarmGranted: false);
  }

  /// حساب معرف فريد وثابت عبر جلسات التطبيق لكل موعد (FNV-1a 32-bit)
  int generateNotificationId(String reminderId, DateTime time) {
    final seed = '${reminderId}_${time.millisecondsSinceEpoch}';
    var hash = 0x811c9dc5;
    for (final unit in seed.codeUnits) {
      hash ^= unit;
      hash = (hash * 0x01000193) & 0x7fffffff;
    }
    return _baseNotificationId + (hash % _idRangeSize);
  }

  Future<void> _trackScheduledId(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = prefs.getStringList(_scheduledIdsPrefsKey) ?? <String>[];
    final key = id.toString();
    if (!existing.contains(key)) {
      existing.add(key);
      await prefs.setStringList(_scheduledIdsPrefsKey, existing);
    }
  }

  /// جدولة إشعار تذكير لموعد محدد
  Future<bool> scheduleNotification({
    required ReminderItem reminder,
    required DateTime scheduledDate,
  }) async {
    await initialize();

    final id = generateNotificationId(reminder.id, scheduledDate);
    final tzScheduled = tz.TZDateTime.from(scheduledDate, tz.local);

    // إذا كان الموعد في الماضي، لا نقوم بجدولته
    if (!tzScheduled.isAfter(tz.TZDateTime.now(tz.local))) return false;

    final bigTextStyle = BigTextStyleInformation(
      reminder.fullText != null && reminder.fullText!.isNotEmpty
          ? '${reminder.fullText}\n— ${reminder.reference}'
          : '${reminder.text}\n— ${reminder.reference}',
      contentTitle: reminder.title,
      summaryText: 'فَذَكِّر • ${reminder.reference}',
    );

    final androidDetails = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.high,
      priority: Priority.high,
      icon: '@drawable/ic_notification',
      playSound: reminder.soundEnabled,
      enableVibration: reminder.vibrationEnabled,
      styleInformation: bigTextStyle,
      actions: const <AndroidNotificationAction>[
        AndroidNotificationAction(
          'action_completed',
          'تمّ',
          showsUserInterface: false,
          cancelNotification: true,
        ),
        AndroidNotificationAction(
          'action_snooze',
          'تأجيل (١٥ دقيقة)',
          showsUserInterface: false,
          cancelNotification: true,
        ),
      ],
    );

    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentSound: reminder.soundEnabled,
      categoryIdentifier: 'fazakkir_category',
    );

    final notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    final payload =
        'fazakkir:${reminder.id}:${scheduledDate.toIso8601String()}';
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    final canExact =
        await androidPlugin?.canScheduleExactNotifications() ?? true;

    if (canExact) {
      try {
        await _plugin.zonedSchedule(
          id,
          reminder.title,
          reminder.text,
          tzScheduled,
          notificationDetails,
          androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
          uiLocalNotificationDateInterpretation:
              UILocalNotificationDateInterpretation.absoluteTime,
          payload: payload,
        );
        await _trackScheduledId(id);
        return true;
      } catch (e) {
        debugPrint('Fazakkir exact schedule failed, trying inexact: $e');
      }
    }

    try {
      await _plugin.zonedSchedule(
        id,
        reminder.title,
        reminder.text,
        tzScheduled,
        notificationDetails,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        payload: payload,
      );
      await _trackScheduledId(id);
      return true;
    } catch (e) {
      debugPrint('Fazakkir notification scheduling failed for ${reminder.id}: $e');
      return false;
    }
  }

  /// إلغاء إشعار محدد لموعد
  Future<void> cancelScheduledNotification(
      String reminderId, DateTime time) async {
    await initialize();
    final id = generateNotificationId(reminderId, time);
    await _plugin.cancel(id);
  }

  /// إلغاء كافة إشعارات فَذَكِّر المجدولة دون المساس بإشعارات مواقيت الصلاة
  Future<void> cancelAllFazakkirNotifications() async {
    await initialize();
    final prefs = await SharedPreferences.getInstance();
    final tracked = prefs.getStringList(_scheduledIdsPrefsKey) ?? const [];
    for (final rawId in tracked) {
      final id = int.tryParse(rawId);
      if (id != null &&
          id >= _baseNotificationId &&
          id < _baseNotificationId + _idRangeSize) {
        await _plugin.cancel(id);
      }
    }
    await prefs.remove(_scheduledIdsPrefsKey);
  }

  /// معالجة استجابة المستخدم لأزرار إشعار «فَذَكِّر» في الواجهة أو الخلفية
  static Future<void> handleNotificationResponse(
    NotificationResponse response,
  ) async {
    final payload = response.payload ?? '';
    if (!payload.startsWith('fazakkir:')) return;

    final parts = payload.split(':');
    if (parts.length < 3) return;
    final reminderId = parts[1];
    final scheduledIso = parts.sublist(2).join(':');
    final scheduledTime = DateTime.tryParse(scheduledIso) ?? DateTime.now();

    final repo = FazakkirRepository.instance;
    if (response.actionId == 'action_completed') {
      await repo.saveRecord(InteractionRecord(
        id: 'comp_${reminderId}_${scheduledTime.millisecondsSinceEpoch}',
        reminderId: reminderId,
        scheduledTime: scheduledTime,
        actionTime: DateTime.now(),
        status: ReminderStatus.completed,
        note: 'تمّ من الإشعار',
      ));
    } else if (response.actionId == 'action_snooze') {
      final snoozeUntil = DateTime.now().add(const Duration(minutes: 15));
      final reminders = await repo.getReminders();
      final match = reminders.where((r) => r.id == reminderId).firstOrNull;
      if (match != null) {
        final updated = match.copyWith(snoozeUntil: snoozeUntil);
        await repo.saveReminder(updated);
        await instance.scheduleNotification(
          reminder: updated,
          scheduledDate: snoozeUntil,
        );
      }
      await repo.saveRecord(InteractionRecord(
        id: 'snooze_${reminderId}_${scheduledTime.millisecondsSinceEpoch}',
        reminderId: reminderId,
        scheduledTime: scheduledTime,
        actionTime: DateTime.now(),
        status: ReminderStatus.snoozed,
        note: 'تأجيل 15 دقيقة من الإشعار',
      ));
    } else {
      await repo.saveRecord(InteractionRecord(
        id: 'open_${reminderId}_${scheduledTime.millisecondsSinceEpoch}',
        reminderId: reminderId,
        scheduledTime: scheduledTime,
        actionTime: DateTime.now(),
        status: ReminderStatus.opened,
      ));
    }
  }
}
