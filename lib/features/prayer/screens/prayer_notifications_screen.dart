import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../services/prayer_times_service.dart';

class PrayerNotificationsScreen extends StatefulWidget {
  const PrayerNotificationsScreen({super.key});

  @override
  State<PrayerNotificationsScreen> createState() => _PrayerNotificationsScreenState();
}

class _PrayerNotificationsScreenState extends State<PrayerNotificationsScreen> {
  final AudioPlayer _player = AudioPlayer();
  int _method = 0;
  int _madhab = 0;
  String _soundMode = 'short';
  final List<bool> _enabled = List<bool>.filled(5, true);
  (double?, double?) _coordinates = (null, null);
  bool _loading = true;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final values = await Future.wait<Object>([
      PrayerTimesService.calculationMethod(),
      PrayerTimesService.asrMadhab(),
      PrayerTimesService.soundMode(),
      PrayerTimesService.savedCoordinates(),
      ...List.generate(5, PrayerTimesService.prayerEnabled),
    ]);
    if (!mounted) return;
    setState(() {
      _method = values[0] as int;
      _madhab = values[1] as int;
      _soundMode = values[2] as String;
      _coordinates = values[3] as (double?, double?);
      for (var i = 0; i < 5; i++) {
        _enabled[i] = values[4 + i] as bool;
      }
      _loading = false;
    });
  }

  Future<void> _saveAndReschedule() async {
    try {
      await PrayerTimesService.saveCalculationSettings(method: _method, madhab: _madhab);
      await PrayerTimesService.setSoundMode(_soundMode);
      await PrayerTimesService.scheduleUpcomingNotifications();
      _message('حُفظت الإعدادات وأُعيدت جدولة التنبيهات محلياً.');
    } catch (error) {
      _message(error.toString().replaceFirst('Bad state: ', ''));
    }
  }

  Future<void> _useGps() async {
    setState(() => _busy = true);
    try {
      await PrayerTimesService.useCurrentLocation();
      _coordinates = await PrayerTimesService.savedCoordinates();
      await _saveAndReschedule();
    } catch (error) {
      _message(error.toString().replaceFirst('Bad state: ', ''));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _chooseCoordinates() async {
    final latController = TextEditingController(text: _coordinates.$1?.toString() ?? '');
    final lonController = TextEditingController(text: _coordinates.$2?.toString() ?? '');
    final result = await showDialog<(double, double)>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('إدخال موقع المدينة'),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('أدخل خط العرض والطول للمدينة (مثال مكة: 21.4225، 39.8262).'),
            const SizedBox(height: 12),
            TextField(controller: latController, keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true), decoration: const InputDecoration(labelText: 'خط العرض')),
            TextField(controller: lonController, keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true), decoration: const InputDecoration(labelText: 'خط الطول')),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إلغاء')),
            FilledButton(onPressed: () {
              final lat = double.tryParse(latController.text.trim());
              final lon = double.tryParse(lonController.text.trim());
              if (lat == null || lon == null || lat < -90 || lat > 90 || lon < -180 || lon > 180) return;
              Navigator.pop(dialogContext, (lat, lon));
            }, child: const Text('حفظ')),
          ],
        ),
      ),
    );
    latController.dispose();
    lonController.dispose();
    if (result == null) return;
    await PrayerTimesService.saveCoordinates(result.$1, result.$2);
    setState(() => _coordinates = result);
    await _saveAndReschedule();
  }

  Future<void> _testSound() async {
    try {
      await _player.stop();
      await _player.setAsset('assets/audio/adhan.mp3');
      await _player.play();
    } catch (error) {
      _message('تعذر تشغيل ملف الأذان: $error');
    }
  }

  void _message(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text), duration: const Duration(seconds: 4)));
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('الأذان والتنبيهات'), centerTitle: true),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(padding: const EdgeInsets.all(16), children: [
                _section(colorScheme, 'الموقع والحساب', Icons.location_on_rounded, [
                  ListTile(contentPadding: EdgeInsets.zero, title: const Text('موقع الحساب'), subtitle: Text(_coordinates.$1 == null ? 'لم يُحدد بعد — اختر GPS أو أدخل الإحداثيات' : '${_coordinates.$1!.toStringAsFixed(4)}, ${_coordinates.$2!.toStringAsFixed(4)}'), leading: const Icon(Icons.place_outlined)),
                  Wrap(spacing: 8, runSpacing: 8, children: [
                    OutlinedButton.icon(onPressed: _busy ? null : _useGps, icon: const Icon(Icons.my_location), label: const Text('استخدام موقعي')),
                    OutlinedButton.icon(onPressed: _chooseCoordinates, icon: const Icon(Icons.edit_location_alt_outlined), label: const Text('مدينة / إحداثيات يدوية')),
                  ]),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(initialValue: _method, decoration: const InputDecoration(labelText: 'طريقة حساب المواقيت'), items: List.generate(PrayerTimesService.methodNames.length, (i) => DropdownMenuItem(value: i, child: Text(PrayerTimesService.methodNames[i]))), onChanged: (value) { if (value != null) setState(() => _method = value); }),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(initialValue: _madhab, decoration: const InputDecoration(labelText: 'طريقة حساب العصر'), items: const [DropdownMenuItem(value: 0, child: Text('الشافعي / المالكي / الحنبلي')), DropdownMenuItem(value: 1, child: Text('الحنفي'))], onChanged: (value) { if (value != null) setState(() => _madhab = value); }),
                ]),
                const SizedBox(height: 14),
                _section(colorScheme, 'تنبيهات الصلوات', Icons.notifications_active_outlined, [
                  for (var i = 0; i < 5; i++) SwitchListTile.adaptive(contentPadding: EdgeInsets.zero, title: Text('صلاة ${PrayerTimesService.prayerLabels[i]}'), subtitle: Text(_enabled[i] ? 'إشعار عند دخول الوقت' : 'متوقف'), value: _enabled[i], onChanged: (value) async { setState(() => _enabled[i] = value); await PrayerTimesService.setPrayerEnabled(i, value); await _saveAndReschedule(); }),
                ]),
                const SizedBox(height: 14),
                _section(colorScheme, 'الصوت', Icons.volume_up_rounded, [
                  const Text('اختيار نوع التنبيه الصوتي'),
                  const SizedBox(height: 8),
                  SegmentedButton<String>(segments: const [ButtonSegment(value: 'short', label: Text('تنبيه قصير'), icon: Icon(Icons.notifications_active_outlined)), ButtonSegment(value: 'full', label: Text('الأذان الكامل'), icon: Icon(Icons.mosque_outlined))], selected: {_soundMode}, onSelectionChanged: (value) { setState(() => _soundMode = value.first); }),
                  const SizedBox(height: 8),
                  const Text('الصوت المحلي المتاح: الأذان المرفق بالتطبيق. في الخلفية يعتمد تشغيل الصوت ومدته على نظام التشغيل وإعدادات القناة والصامت؛ لا يمكن ضمان الأذان الكامل على كل جهاز.', style: TextStyle(fontSize: 12)),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(onPressed: _testSound, icon: const Icon(Icons.play_arrow_rounded), label: const Text('تجربة صوت الأذان')),
                ]),
                const SizedBox(height: 16),
                FilledButton.icon(onPressed: _busy ? null : _saveAndReschedule, icon: const Icon(Icons.sync_rounded), label: const Text('حفظ وإعادة جدولة التنبيهات')),
                const SizedBox(height: 12),
                Text('تُحسب المواقيت محلياً دون اتصال. تُجدول التنبيهات لستة أيام؛ يتطلب Android إذن الإشعارات والسماح بالتنبيهات الدقيقة، وقد يقيّد توفير الطاقة التنفيذ. بعد تغيير المنطقة الزمنية أو الموقع افتح هذه الصفحة وأعد الجدولة.', style: TextStyle(color: colorScheme.onSurfaceVariant, fontSize: 12, height: 1.5)),
              ]),
      ),
    );
  }

  Widget _section(ColorScheme scheme, String title, IconData icon, List<Widget> children) => Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [Icon(icon, color: scheme.primary), const SizedBox(width: 8), Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))]),
            const SizedBox(height: 12),
            ...children,
          ]),
        ),
      );
}
