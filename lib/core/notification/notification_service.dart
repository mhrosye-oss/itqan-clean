import 'dart:async';
import 'dart:ui' show DartPluginRegistrant;

import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../../features/fazakkir/application/fazakkir_notification_service.dart';

@pragma('vm:entry-point')
Future<void> itqanBackgroundNotificationResponse(
  NotificationResponse response,
) async {
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  await NotificationService().ensureTimeZoneInitialized();
  await FazakkirNotificationService.handleNotificationResponse(response);
}

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  FlutterLocalNotificationsPlugin get plugin => _plugin;

  static const String _prayerChannelId = 'prayer_times_v3';
  static const String _systemChannelId = 'system_events_v2';

  static const Map<String, String> _legacyTimeZoneAliases = {
    'Asia/Calcutta': 'Asia/Kolkata',
    'Asia/Katmandu': 'Asia/Kathmandu',
    'Asia/Rangoon': 'Asia/Yangon',
    'Asia/Saigon': 'Asia/Ho_Chi_Minh',
    'Asia/Chungking': 'Asia/Shanghai',
    'Europe/Kiev': 'Europe/Kyiv',
    'America/Buenos_Aires': 'America/Argentina/Buenos_Aires',
    'Africa/Asmera': 'Africa/Asmara',
  };

  bool _initialized = false;
  bool _timeZoneInitialized = false;
  Future<void>? _initFuture;
  final Map<String, void Function(NotificationResponse)> _responseHandlers =
      {};

  void setNotificationResponseHandler(
    String key,
    void Function(NotificationResponse) handler,
  ) {
    _responseHandlers[key] = handler;
  }

  void removeNotificationResponseHandler(String key) {
    _responseHandlers.remove(key);
  }

  Future<void> ensureTimeZoneInitialized({bool forceRefresh = false}) async {
    if (!_timeZoneInitialized) {
      tz_data.initializeTimeZones();
      _timeZoneInitialized = true;
    } else if (!forceRefresh) {
      return;
    }

    try {
      final String rawZone = await FlutterTimezone.getLocalTimezone();
      final String resolvedZone = _legacyTimeZoneAliases[rawZone] ?? rawZone;
      tz.setLocalLocation(tz.getLocation(resolvedZone));
    } catch (e) {
      debugPrint('Failed to resolve local timezone, keeping ${tz.local.name}: $e');
    }
  }

  Future<void> init() {
    if (_initialized) return Future.value();
    final active = _initFuture;
    if (active != null) return active;

    final task = _initInternal().catchError((Object error, StackTrace stack) {
      _initFuture = null;
      Error.throwWithStackTrace(error, stack);
    });
    _initFuture = task;
    return task;
  }

  Future<void> _initInternal() async {
    await ensureTimeZoneInitialized();

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@drawable/ic_notification');
    const DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
    );

    await _plugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _dispatchNotificationResponse,
      onDidReceiveBackgroundNotificationResponse:
          itqanBackgroundNotificationResponse,
    );
    await _createChannels();
    _initialized = true;
  }

  void _dispatchNotificationResponse(NotificationResponse response) {
    for (final handler in _responseHandlers.values.toList()) {
      try {
        handler(response);
      } catch (e) {
        debugPrint('Notification response handler error: $e');
      }
    }
    final payload = response.payload ?? '';
    if (payload.startsWith('fazakkir:')) {
      unawaited(FazakkirNotificationService.handleNotificationResponse(response));
    }
  }

  Future<void> _createChannels() async {
    const AndroidNotificationChannel prayerChannel = AndroidNotificationChannel(
      _prayerChannelId,
      'مواقيت الصلاة والأذان',
      description: 'إشعارات الأذان وتذكيرات مواقيت الصلوات الخمس',
      importance: Importance.max,
      playSound: true,
      sound: RawResourceAndroidNotificationSound('adhan'),
      audioAttributesUsage: AudioAttributesUsage.alarm,
    );
    const AndroidNotificationChannel systemChannel = AndroidNotificationChannel(
      _systemChannelId,
      'إشعارات النظام والرسائل',
      description: 'إشعارات الحلقات والهمسات وتحديثات التطبيق العامة',
      importance: Importance.high,
      playSound: true,
    );
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await android?.createNotificationChannel(prayerChannel);
    await android?.createNotificationChannel(systemChannel);
  }

  /// جدولة إشعار لمواقيت الصلاة اليومية
  Future<void> schedulePrayerNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
    bool playSound = true,
  }) async {
    await init();
    final tz.TZDateTime tzTime = tz.TZDateTime.from(scheduledDate, tz.local);
    if (tzTime.isBefore(tz.TZDateTime.now(tz.local))) return;

    final details = NotificationDetails(
      android: AndroidNotificationDetails(
        _prayerChannelId,
        'مواقيت الصلاة والأذان',
        channelDescription: 'إشعارات الأذان وتذكيرات مواقيت الصلوات الخمس',
        importance: Importance.max,
        priority: Priority.high,
        icon: '@drawable/ic_notification',
        playSound: playSound,
        sound: playSound
            ? const RawResourceAndroidNotificationSound('adhan')
            : null,
        audioAttributesUsage: AudioAttributesUsage.alarm,
      ),
    );

    try {
      await _plugin.zonedSchedule(
        id,
        title,
        body,
        tzTime,
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (_) {
      await _plugin.zonedSchedule(
        id,
        title,
        body,
        tzTime,
        details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    }
  }

  /// إشعار فوري من نظام (Firebase) أو أي مصدر آخر
  Future<void> showSystemNotification({
    int id = 9999,
    required String title,
    required String body,
    String? payload,
  }) async {
    await init();
    await _plugin.show(
      id,
      title,
      body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          _systemChannelId,
          'إشعارات النظام والرسائل',
          channelDescription: 'إشعارات الحلقات والهمسات وتحديثات التطبيق العامة',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@drawable/ic_notification',
          playSound: true,
        ),
      ),
      payload: payload,
    );
  }
}
