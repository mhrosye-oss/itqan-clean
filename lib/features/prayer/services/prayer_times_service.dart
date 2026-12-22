import 'package:adhan/adhan.dart' as adhan;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'prayer_notification_service.dart';

enum PrayerName { fajr, dhuhr, asr, maghrib, isha }

class PrayerTime {
  final PrayerName name;
  final DateTime time;
  final String labelAr;

  const PrayerTime({required this.name, required this.time, required this.labelAr});
}

/// Local-only calculation and notification scheduling. No network or backend.
class PrayerTimesService {
  PrayerTimesService._();

  static const int scheduleDays = 6;
  static const String _latitudeKey = 'prayer_location_latitude';
  static const String _longitudeKey = 'prayer_location_longitude';
  static const String _methodKey = 'prayer_calculation_method';
  static const String _madhabKey = 'prayer_asr_madhab';
  static const String _enabledKey = 'prayer_alert_enabled_';
  static const String _soundModeKey = 'prayer_sound_mode';
  static const List<String> methodNames = [
    'رابطة العالم الإسلامي', 'الهيئة المصرية العامة للمساحة', 'كراتشي',
    'أم القرى', 'دبي', 'قطر', 'الكويت', 'سنغافورة', 'تركيا', 'طهران',
    'أمريكا الشمالية', 'لجنة رؤية الهلال',
  ];
  static const List<String> prayerLabels = ['الفجر', 'الظهر', 'العصر', 'المغرب', 'العشاء'];

  static final PrayerNotificationService _notifications = PrayerNotificationService.instance;

  static Future<Position> getCurrentPosition() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw StateError('خدمة الموقع غير مفعّلة. فعّل GPS ثم أعد المحاولة.');
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.deniedForever || permission == LocationPermission.denied) {
      throw StateError('لم يُمنح التطبيق إذن الوصول إلى الموقع.');
    }
    return Geolocator.getCurrentPosition(locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high, timeLimit: Duration(seconds: 20),
    ));
  }

  static Future<void> saveCoordinates(double latitude, double longitude) async {
    if (latitude < -90 || latitude > 90 || longitude < -180 || longitude > 180) {
      throw ArgumentError('الإحداثيات خارج النطاق الصحيح.');
    }
    final preferences = await SharedPreferences.getInstance();
    await preferences.setDouble(_latitudeKey, latitude);
    await preferences.setDouble(_longitudeKey, longitude);
  }

  static Future<(double?, double?)> savedCoordinates() async {
    final preferences = await SharedPreferences.getInstance();
    return (preferences.getDouble(_latitudeKey), preferences.getDouble(_longitudeKey));
  }

  static Future<void> useCurrentLocation() async {
    final position = await getCurrentPosition();
    await saveCoordinates(position.latitude, position.longitude);
  }

  static Future<int> calculationMethod() async =>
      (await SharedPreferences.getInstance()).getInt(_methodKey) ?? 0;

  static Future<int> asrMadhab() async =>
      (await SharedPreferences.getInstance()).getInt(_madhabKey) ?? 0;

  static Future<bool> prayerEnabled(int index) async =>
      (await SharedPreferences.getInstance()).getBool('$_enabledKey$index') ?? true;

  static Future<String> soundMode() async =>
      (await SharedPreferences.getInstance()).getString(_soundModeKey) ?? 'full';

  static Future<void> saveCalculationSettings({required int method, required int madhab}) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setInt(_methodKey, method.clamp(0, 11).toInt());
    await preferences.setInt(_madhabKey, madhab.clamp(0, 1).toInt());
  }

  static Future<void> setPrayerEnabled(int index, bool enabled) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool('$_enabledKey$index', enabled);
  }

  static Future<void> setSoundMode(String mode) async {
    if (mode != 'full' && mode != 'short') throw ArgumentError.value(mode);
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_soundModeKey, mode);
  }

  static Future<List<PrayerTime>> getTodayPrayerTimes({
    double? latitude, double? longitude, String? timeZoneId,
  }) async {
    if ((latitude == null) != (longitude == null)) throw ArgumentError('يجب إدخال الإحداثيين معاً.');
    final saved = await savedCoordinates();
    final lat = latitude ?? saved.$1;
    final lon = longitude ?? saved.$2;
    final adhan.Coordinates coordinates;
    if (lat != null && lon != null) {
      coordinates = adhan.Coordinates(lat, lon, validate: true);
    } else {
      final position = await getCurrentPosition();
      await saveCoordinates(position.latitude, position.longitude);
      coordinates = adhan.Coordinates(position.latitude, position.longitude, validate: true);
    }
    final parameters = await _parameters(timeZoneId ?? await _getDeviceTimeZone());
    return _prayersForDate(coordinates, DateTime.now(), parameters);
  }

  static Future<PrayerTime?> getNextPrayerPreview() async {
    final saved = await savedCoordinates();
    if (saved.$1 == null || saved.$2 == null) return null;
    final coordinates = adhan.Coordinates(saved.$1!, saved.$2!, validate: true);
    final parameters = await _parameters(await _getDeviceTimeZone());
    final now = DateTime.now();
    for (var offset = 0; offset <= 1; offset++) {
      for (final prayer in _prayersForDate(coordinates, DateTime(now.year, now.month, now.day + offset), parameters)) {
        if (prayer.time.isAfter(now)) return prayer;
      }
    }
    return null;
  }

  static Future<void> scheduleUpcomingNotifications({
    int days = scheduleDays,
    bool interactive = true,
  }) async {
    if (days < 1 || days > scheduleDays) throw ArgumentError.value(days, 'days');
    final saved = await savedCoordinates();
    if (saved.$1 == null || saved.$2 == null) {
      if (!interactive) return;
      await useCurrentLocation();
    }
    final position = await savedCoordinates();
    if (position.$1 == null || position.$2 == null) return;
    final coordinates = adhan.Coordinates(position.$1!, position.$2!, validate: true);
    final parameters = await _parameters(await _getDeviceTimeZone());
    if (interactive) {
      if (!await _notifications.requestPermissions()) {
        throw StateError('اسمح بالإشعارات من إعدادات الجهاز لتفعيل الجدولة.');
      }
    } else {
      if (!await _notifications.hasNotificationPermission()) return;
    }
    await _notifications.cancelPrayerNotifications();
    final preferences = await SharedPreferences.getInstance();
    final now = DateTime.now();
    for (var dayOffset = 0; dayOffset < days; dayOffset++) {
      final day = DateTime(now.year, now.month, now.day + dayOffset);
      final prayers = _prayersForDate(coordinates, day, parameters);
      for (var index = 0; index < prayers.length; index++) {
        if (!(preferences.getBool('$_enabledKey$index') ?? true)) continue;
        final prayer = prayers[index];
        final id = _notificationId(day, index);
        final reminderAt = prayer.time.subtract(const Duration(minutes: 15));
        if (reminderAt.isAfter(now)) {
          await _notifications.schedulePrayer(
            id: id,
            prayerName: prayer.labelAr,
            at: reminderAt,
            playAzan: false,
            payload: 'prayer:${day.toIso8601String()}:$index:reminder',
          );
        }
        if (prayer.time.isAfter(now)) {
          final soundMode = preferences.getString(_soundModeKey) ?? 'full';
          await _notifications.schedulePrayer(
            id: id + 1,
            prayerName: prayer.labelAr,
            at: prayer.time,
            playAzan: true,
            soundMode: soundMode,
            payload: 'prayer:${day.toIso8601String()}:$index:adhan:$soundMode',
          );
        }
      }
    }
  }

  static List<PrayerTime> _prayersForDate(adhan.Coordinates coordinates, DateTime date, adhan.CalculationParameters parameters) {
    final times = adhan.PrayerTimes(coordinates, adhan.DateComponents.from(date), parameters);
    return [
      PrayerTime(name: PrayerName.fajr, time: times.fajr, labelAr: 'الفجر'),
      PrayerTime(name: PrayerName.dhuhr, time: times.dhuhr, labelAr: 'الظهر'),
      PrayerTime(name: PrayerName.asr, time: times.asr, labelAr: 'العصر'),
      PrayerTime(name: PrayerName.maghrib, time: times.maghrib, labelAr: 'المغرب'),
      PrayerTime(name: PrayerName.isha, time: times.isha, labelAr: 'العشاء'),
    ];
  }

  static Future<String> _getDeviceTimeZone() async {
    try { return await FlutterTimezone.getLocalTimezone(); } catch (_) { return DateTime.now().timeZoneName; }
  }

  static Future<adhan.CalculationParameters> _parameters(String timeZoneId) async {
    final prefs = await SharedPreferences.getInstance();
    final selected = prefs.getInt(_methodKey);
    final zone = timeZoneId.toLowerCase();
    final adhan.CalculationMethod method;
    if (selected != null) {
      method = _methodForIndex(selected);
    } else if (zone == 'asia/riyadh') {
      method = adhan.CalculationMethod.umm_al_qura;
    } else if (zone == 'africa/cairo') {
      method = adhan.CalculationMethod.egyptian;
    } else if (zone == 'asia/dubai') {
      method = adhan.CalculationMethod.dubai;
    } else if (zone == 'asia/qatar') {
      method = adhan.CalculationMethod.qatar;
    } else if (zone == 'asia/kuwait') {
      method = adhan.CalculationMethod.kuwait;
    } else if (zone == 'asia/tehran') {
      method = adhan.CalculationMethod.tehran;
    } else if (zone == 'asia/karachi' || zone == 'asia/kolkata' || zone == 'asia/dhaka') {
      method = adhan.CalculationMethod.karachi;
    } else if (zone == 'asia/singapore' || zone == 'asia/kuala_lumpur' || zone.startsWith('asia/jakarta')) {
      method = adhan.CalculationMethod.singapore;
    } else if (zone == 'europe/istanbul') {
      method = adhan.CalculationMethod.turkey;
    } else if (zone.startsWith('america/') || zone.startsWith('canada/') || zone == 'europe/london') {
      method = adhan.CalculationMethod.moon_sighting_committee;
    } else {
      method = adhan.CalculationMethod.muslim_world_league;
    }
    final parameters = method.getParameters();
    final savedMadhab = prefs.getInt(_madhabKey);
    if (savedMadhab != null) {
      parameters.madhab =
          savedMadhab == 1 ? adhan.Madhab.hanafi : adhan.Madhab.shafi;
    } else if (method == adhan.CalculationMethod.karachi ||
        method == adhan.CalculationMethod.turkey) {
      parameters.madhab = adhan.Madhab.hanafi;
    } else {
      parameters.madhab = adhan.Madhab.shafi;
    }
    return parameters;
  }

  static adhan.CalculationMethod _methodForIndex(int index) => switch (index) {
    1 => adhan.CalculationMethod.egyptian,
    2 => adhan.CalculationMethod.karachi,
    3 => adhan.CalculationMethod.umm_al_qura,
    4 => adhan.CalculationMethod.dubai,
    5 => adhan.CalculationMethod.qatar,
    6 => adhan.CalculationMethod.kuwait,
    7 => adhan.CalculationMethod.singapore,
    8 => adhan.CalculationMethod.turkey,
    9 => adhan.CalculationMethod.tehran,
    10 => adhan.CalculationMethod.north_america,
    11 => adhan.CalculationMethod.moon_sighting_committee,
    _ => adhan.CalculationMethod.muslim_world_league,
  };

  static int _notificationId(DateTime day, int index) => (day.year * 10000 + day.month * 100 + day.day) * 10 + index * 2;
}
