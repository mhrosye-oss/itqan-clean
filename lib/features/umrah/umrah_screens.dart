import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _green = Color(0xFF064E3B);
const _gold = Color(0xFFE1B45A);

class UmrahWelcomeScreen extends StatelessWidget {
  const UmrahWelcomeScreen({super.key});

  void _open(BuildContext context, Widget screen) => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => screen),
      );

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF7F5EF),
        body: SafeArea(
          child: CustomScrollView(slivers: [
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.all(16),
                height: 310,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(28),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF145A43), Color(0xFF062F25)],
                  ),
                ),
                child: Stack(children: [
                  Positioned(left: 18, top: 16, child: Icon(Icons.auto_awesome, color: _gold.withValues(alpha: .55))),
                  Positioned(right: 20, top: 42, child: Icon(Icons.nights_stay_outlined, color: _gold.withValues(alpha: .55), size: 28)),
                  Center(
                    child: Column(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.mosque_rounded, size: 54, color: _gold),
                      const SizedBox(height: 18),
                      Container(
                        width: 116, height: 112,
                        decoration: BoxDecoration(color: const Color(0xFF171816), borderRadius: BorderRadius.circular(12), border: Border.all(color: _gold, width: 2)),
                        child: Column(children: [
                          Container(height: 22, margin: const EdgeInsets.only(top: 23), decoration: const BoxDecoration(color: _gold, border: Border.symmetric(horizontal: BorderSide(color: Color(0xFF9B7730), width: 2)))),
                          const Spacer(),
                          const Icon(Icons.door_front_door, color: _gold, size: 26),
                          const SizedBox(height: 8),
                        ]),
                      ),
                      const SizedBox(height: 20),
                      const Text('رحلة إلى بيت الله', style: TextStyle(fontFamily: 'Tajawal', color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                    ]),
                  ),
                  Positioned(right: 18, bottom: 15, child: Text('محتوى يعمل دون إنترنت', style: TextStyle(fontFamily: 'Tajawal', color: Colors.white.withValues(alpha: .7), fontSize: 12))),
                ]),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
              sliver: SliverList(delegate: SliverChildListDelegate([
                const Text('رفيقك في رحلة العمرة', textAlign: TextAlign.right, style: TextStyle(fontFamily: 'Tajawal', color: _green, fontSize: 26, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                const Text('دليل مبسّط يعينك على معرفة المناسك ومتابعة أشواطك والاستعداد لرحلتك المباركة.', textAlign: TextAlign.right, style: TextStyle(fontFamily: 'Tajawal', color: Color(0xFF65736C), fontSize: 15, height: 1.7)),
                const SizedBox(height: 20),
                _UmrahButton(label: 'ابدأ رحلة العمرة', icon: Icons.arrow_back_rounded, filled: true, onTap: () => _open(context, const UmrahHomeScreen())),
                const SizedBox(height: 10),
                _UmrahButton(label: 'تعرّف على مناسك العمرة', icon: Icons.menu_book_rounded, onTap: () => _open(context, const UmrahGuideScreen())),
                const SizedBox(height: 20),
                Row(children: [
                  Expanded(child: _Shortcut(label: 'الأدعية', icon: Icons.volunteer_activism_rounded, onTap: () => _open(context, const UmrahDuasScreen()))),
                  const SizedBox(width: 10),
                  Expanded(child: _Shortcut(label: 'الطواف', icon: Icons.sync_rounded, onTap: () => _open(context, const UmrahCounterScreen(kind: 'tawaf')))),
                  const SizedBox(width: 10),
                  Expanded(child: _Shortcut(label: 'السعي', icon: Icons.directions_walk_rounded, onTap: () => _open(context, const UmrahCounterScreen(kind: 'sai')))),
                ]),
              ])),
            ),
          ]),
        ),
      );
}

class UmrahHomeScreen extends StatelessWidget {
  const UmrahHomeScreen({super.key});
  static const _items = <(String, String, IconData, Widget)>[
    ('دليل العمرة', 'المناسك بالترتيب', Icons.menu_book_rounded, UmrahGuideScreen()),
    ('الإحرام', 'النية ومحظورات الإحرام', Icons.checkroom_rounded, UmrahGuideScreen(initialIndex: 0)),
    ('الطواف', 'تتبّع الأشواط السبعة', Icons.sync_rounded, UmrahCounterScreen(kind: 'tawaf')),
    ('السعي', 'من الصفا إلى المروة', Icons.directions_walk_rounded, UmrahCounterScreen(kind: 'sai')),
    ('الأدعية والأذكار', 'أدعية مأثورة مختارة', Icons.volunteer_activism_rounded, UmrahDuasScreen()),
    ('الاستعداد للعمرة', 'قائمة تجهيزاتك', Icons.luggage_rounded, UmrahChecklistScreen()),
    ('مواقيت الإحرام', 'تعرف على المواقيت', Icons.location_on_rounded, UmrahGuideScreen(initialIndex: 1)),
    ('الأسئلة الشائعة', 'إجابات موجزة', Icons.help_outline_rounded, UmrahFaqScreen()),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFFF7F5EF),
        appBar: AppBar(title: const Text('رحلة العمرة', style: TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.bold)), backgroundColor: _green, foregroundColor: Colors.white),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: _green, borderRadius: BorderRadius.circular(22)), child: const Column(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('بداية مباركة', style: TextStyle(fontFamily: 'Tajawal', fontSize: 20, fontWeight: FontWeight.bold, color: _gold)), SizedBox(height: 6), Text('اختر ما تحتاج إليه في رحلتك، وتابع تقدمك محفوظًا على جهازك.', textAlign: TextAlign.right, style: TextStyle(fontFamily: 'Tajawal', color: Colors.white, height: 1.6))])),
          const SizedBox(height: 14),
          for (final item in _items) Card(color: Colors.white, elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: Color(0xFFE7E4DC))), child: ListTile(leading: const Icon(Icons.chevron_left_rounded, color: _gold), trailing: Icon(item.$3, color: _green), title: Text(item.$1, textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.bold)), subtitle: Text(item.$2, textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'Tajawal')), onTap: () => Navigator.push<void>(context, MaterialPageRoute<void>(builder: (_) => item.$4)))),
        ]),
      );
}

class UmrahGuideScreen extends StatelessWidget {
  const UmrahGuideScreen({super.key, this.initialIndex = 0});
  final int initialIndex;
  static const steps = <(String, String)>[
    ('1. الإحرام', 'يُحرم المعتمر من الميقات المحدد لطريقه، ويغتسل ويتطيب قبل الإحرام إن تيسر، ثم ينوي الدخول في النسك بقلبه ويلبي. لا تُشترط صيغة لفظية للنية.'),
    ('2. الميقات', 'المواقيت المكانية: ذو الحليفة لأهل المدينة، والجحفة (رابغ) لأهل الشام ومصر والمغرب، وقرن المنازل (السيل الكبير) لأهل نجد، ويلملم لأهل اليمن، وذات عرق لأهل العراق. من مرّ بميقات وهو يريد النسك لا يتجاوزه دون إحرام.'),
    ('3. التلبية', 'يستمر المعتمر في التلبية: «لبيك اللهم لبيك، لبيك لا شريك لك لبيك، إن الحمد والنعمة لك والملك، لا شريك لك»، ويقطعها عند بدء الطواف.'),
    ('4. الطواف', 'يطوف سبعة أشواط حول الكعبة، جاعلًا الكعبة عن يساره، مبتدئًا من محاذاة الحجر الأسود ومنتهيًا إليه. يذكر الله ويدعوه بما تيسر، ولا يُخصص لكل شوط دعاء ثابت.'),
    ('5. ركعتا الطواف', 'بعد الطواف يصلي ركعتين إن تيسر دون مزاحمة، ويقرأ ما تيسر. إن تعذر فالصلاة في أي موضع من المسجد الحرام.'),
    ('6. السعي', 'يسعى سبعة أشواط بين الصفا والمروة، يبدأ بالصفا وينتهي بالمروة. الذهاب من الصفا إلى المروة شوط، والعودة شوط. يذكر الله ويدعو بما شاء.'),
    ('7. الحلق أو التقصير', 'بعد إتمام السعي يحلق الرجل أو يقصر من جميع شعره، والحلق أفضل، والمرأة تقصر من أطراف شعرها قدر أنملة تقريبًا. بذلك تتم العمرة.'),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('دليل مناسك العمرة', style: TextStyle(fontFamily: 'Tajawal')), backgroundColor: _green, foregroundColor: Colors.white), body: ListView(padding: const EdgeInsets.all(16), children: [const Text('خطوات العمرة', textAlign: TextAlign.right, style: TextStyle(fontFamily: 'Tajawal', fontSize: 23, fontWeight: FontWeight.bold, color: _green)), const SizedBox(height: 12), for (var i = 0; i < steps.length; i++) Card(color: Colors.white, child: ExpansionTile(initiallyExpanded: i == initialIndex, iconColor: _green, title: Text(steps[i].$1, textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.bold, color: _green)), children: [Padding(padding: const EdgeInsets.fromLTRB(16, 0, 16, 16), child: Text(steps[i].$2, textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'Tajawal', height: 1.8)))])), const SizedBox(height: 10), const Text('تنبيه: هذا دليل تعريفي موجز، وقد تختلف بعض التفاصيل الفقهية؛ اسأل أهل العلم عند الحاجة، واتبع إرشادات الجهات المنظمة.', textAlign: TextAlign.right, style: TextStyle(fontFamily: 'Tajawal', color: Colors.black54, height: 1.6))]));
}

class UmrahCounterScreen extends StatefulWidget {
  const UmrahCounterScreen({super.key, required this.kind});
  final String kind;
  @override
  State<UmrahCounterScreen> createState() => _UmrahCounterScreenState();
}
class _UmrahCounterScreenState extends State<UmrahCounterScreen> {
  int count = 0;
  late final String keyName;
  bool get isTawaf => widget.kind == 'tawaf';
  @override
  void initState() { super.initState(); keyName = 'umrah_${widget.kind}_count'; _load(); }
  Future<void> _load() async { final prefs = await SharedPreferences.getInstance(); if (mounted) setState(() => count = (prefs.getInt(keyName) ?? 0).clamp(0, 7)); }
  Future<void> _save(int value) async { final prefs = await SharedPreferences.getInstance(); await prefs.setInt(keyName, value); if (mounted) setState(() => count = value); }
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: Text(isTawaf ? 'عداد الطواف' : 'عداد السعي', style: const TextStyle(fontFamily: 'Tajawal')), backgroundColor: _green, foregroundColor: Colors.white, actions: [IconButton(tooltip: 'تصحيح العدد', icon: const Icon(Icons.edit_rounded), onPressed: () async { final controller = TextEditingController(text: '$count'); final value = await showDialog<int>(context: context, builder: (dialogContext) => AlertDialog(title: const Text('تصحيح عدد الأشواط'), content: TextField(controller: controller, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'من 0 إلى 7')), actions: [TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إلغاء')), TextButton(onPressed: () => Navigator.pop(dialogContext, int.tryParse(controller.text)), child: const Text('حفظ'))])); if (value != null) _save(value.clamp(0, 7)); })]), body: Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Text(isTawaf ? 'أشواط الطواف' : 'أشواط السعي', style: const TextStyle(fontFamily: 'Tajawal', color: _green, fontSize: 24, fontWeight: FontWeight.bold)), if (!isTawaf) Padding(padding: const EdgeInsets.only(top: 8), child: Text(count.isEven ? 'الموقع التالي: ${count == 0 ? 'الصفا' : 'الصفا'}' : 'الموقع التالي: المروة', style: const TextStyle(fontFamily: 'Tajawal', fontSize: 16))), const SizedBox(height: 30), Stack(alignment: Alignment.center, children: [SizedBox(width: 220, height: 220, child: CircularProgressIndicator(value: count / 7, strokeWidth: 12, backgroundColor: const Color(0xFFEAE7DF), color: _gold)), Column(children: [Text('$count', style: const TextStyle(fontSize: 68, fontWeight: FontWeight.bold, color: _green)), const Text('من ٧ أشواط', style: TextStyle(fontFamily: 'Tajawal', fontSize: 17))])]), const SizedBox(height: 34), Row(mainAxisAlignment: MainAxisAlignment.center, children: [OutlinedButton.icon(onPressed: count > 0 ? () => _save(count - 1) : null, icon: const Icon(Icons.undo_rounded), label: const Text('تراجع', style: TextStyle(fontFamily: 'Tajawal'))), const SizedBox(width: 16), FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: _green, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14)), onPressed: count < 7 ? () => _save(count + 1) : null, icon: const Icon(Icons.add), label: const Text('تسجيل شوط', style: TextStyle(fontFamily: 'Tajawal')))]), if (count == 7) const Padding(padding: EdgeInsets.only(top: 20), child: Text('اكتملت الأشواط السبعة، تقبّل الله منك.', textAlign: TextAlign.center, style: TextStyle(fontFamily: 'Tajawal', color: _green, fontWeight: FontWeight.bold)))])));
}

class UmrahDuasScreen extends StatefulWidget { const UmrahDuasScreen({super.key}); @override State<UmrahDuasScreen> createState() => _UmrahDuasScreenState(); }
class _UmrahDuasScreenState extends State<UmrahDuasScreen> {
  final search = TextEditingController(); String query = ''; Set<int> favorites = {};
  static const entries = <(String,String)>[
    ('دعاء السفر', 'الله أكبر، الله أكبر، الله أكبر، سبحان الذي سخر لنا هذا وما كنا له مقرنين وإنا إلى ربنا لمنقلبون. اللهم إنا نسألك في سفرنا هذا البر والتقوى، ومن العمل ما ترضى.'),
    ('التلبية', 'لبيك اللهم لبيك، لبيك لا شريك لك لبيك، إن الحمد والنعمة لك والملك، لا شريك لك.'),
    ('دعاء قرآني', 'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ.'),
    ('دعاء جامع', 'اللهم إني أسألك الهدى والتقى والعفاف والغنى.'),
    ('ذكر عام', 'سبحان الله، والحمد لله، ولا إله إلا الله، والله أكبر.'),
    ('الدعاء بين الركنين', 'ربنا آتنا في الدنيا حسنة وفي الآخرة حسنة وقنا عذاب النار. (يستحب الدعاء به، وليس دعاءً لازمًا للطواف)'),
  ];
  @override void dispose() { search.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) { final visible = List.generate(entries.length, (i) => i).where((i) => entries[i].$1.contains(query) || entries[i].$2.contains(query)).toList(); return Scaffold(appBar: AppBar(title: const Text('الأدعية والأذكار', style: TextStyle(fontFamily: 'Tajawal')), backgroundColor: _green, foregroundColor: Colors.white), body: Column(children: [Padding(padding: const EdgeInsets.all(14), child: TextField(controller: search, textAlign: TextAlign.right, decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'ابحث في الأدعية', border: OutlineInputBorder()), onChanged: (v) => setState(() => query = v))), Expanded(child: ListView(padding: const EdgeInsets.symmetric(horizontal: 14), children: [for (final i in visible) Card(color: Colors.white, child: ExpansionTile(title: Text(entries[i].$1, textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'Tajawal', color: _green, fontWeight: FontWeight.bold)), trailing: IconButton(icon: Icon(favorites.contains(i) ? Icons.favorite : Icons.favorite_border, color: _gold), onPressed: () => setState(() => favorites.contains(i) ? favorites.remove(i) : favorites.add(i))), children: [Padding(padding: const EdgeInsets.all(14), child: SelectableText(entries[i].$2, textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'NotoNaskhArabic', fontSize: 18, height: 1.8)))]))]))])); }
}

class UmrahChecklistScreen extends StatefulWidget { const UmrahChecklistScreen({super.key}); @override State<UmrahChecklistScreen> createState() => _UmrahChecklistScreenState(); }
class _UmrahChecklistScreenState extends State<UmrahChecklistScreen> {
  static const items = ['جواز السفر والوثائق اللازمة', 'تذاكر السفر والحجوزات', 'ملابس الإحرام (للرجل)', 'ملابس مريحة ومناسبة', 'أدوية شخصية وكمامات', 'حذاء مريح للمشي', 'حقيبة صغيرة للمناسك', 'التعرّف على الميقات وخطة الوصول'];
  Set<int> done = {};
  @override void initState() { super.initState(); _load(); }
  Future<void> _load() async { final p = await SharedPreferences.getInstance(); if (mounted) setState(() => done = (p.getStringList('umrah_checklist') ?? []).map(int.tryParse).whereType<int>().toSet()); }
  Future<void> _toggle(int i, bool? value) async { setState(() => value == true ? done.add(i) : done.remove(i)); final p = await SharedPreferences.getInstance(); await p.setStringList('umrah_checklist', done.map((e) => '$e').toList()); }
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('الاستعداد للعمرة', style: TextStyle(fontFamily: 'Tajawal')), backgroundColor: _green, foregroundColor: Colors.white), body: ListView(padding: const EdgeInsets.all(16), children: [Text('أنجزت ${done.length} من ${items.length}', textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'Tajawal', color: _green, fontWeight: FontWeight.bold)), const SizedBox(height: 10), LinearProgressIndicator(value: done.length / items.length, color: _gold, backgroundColor: const Color(0xFFEAE7DF)), const SizedBox(height: 12), for (var i = 0; i < items.length; i++) Card(color: Colors.white, child: CheckboxListTile(value: done.contains(i), activeColor: _green, controlAffinity: ListTileControlAffinity.trailing, title: Text(items[i], textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'Tajawal')), onChanged: (value) => _toggle(i, value)))]));
}

class UmrahFaqScreen extends StatelessWidget { const UmrahFaqScreen({super.key});
 static const qa = <(String,String)>[
  ('هل يوجد دعاء مخصوص لكل شوط؟', 'لم يثبت دعاء مخصوص لكل شوط؛ يذكر المعتمر الله ويدعوه بما تيسر.'),
  ('من أين أبدأ الطواف؟', 'يبدأ من محاذاة الحجر الأسود، ويجعل الكعبة عن يساره، ويتم سبعة أشواط.'),
  ('كيف أحسب أشواط السعي؟', 'الذهاب من الصفا إلى المروة شوط، والعودة إلى الصفا شوط آخر؛ يبدأ بالصفا وينتهي بالمروة.'),
  ('هل يصح الطواف عند الزحام؟', 'اتبع تعليمات الجهات المنظمة وتجنب مزاحمة الناس؛ اسأل عالمًا موثوقًا عن حالتك الخاصة.'),
  ('ماذا تفعل المرأة بعد السعي؟', 'تقص من أطراف شعرها قدر أنملة تقريبًا، ولا تحلق رأسها.'),
 ];
 @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('الأسئلة الشائعة', style: TextStyle(fontFamily: 'Tajawal')), backgroundColor: _green, foregroundColor: Colors.white), body: ListView(padding: const EdgeInsets.all(16), children: [for (final item in qa) Card(color: Colors.white, child: ExpansionTile(title: Text(item.$1, textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'Tajawal', color: _green, fontWeight: FontWeight.bold)), children: [Padding(padding: const EdgeInsets.all(16), child: Text(item.$2, textAlign: TextAlign.right, style: const TextStyle(fontFamily: 'Tajawal', height: 1.7)))]))]));
}

class _UmrahButton extends StatelessWidget { const _UmrahButton({required this.label, required this.icon, required this.onTap, this.filled = false}); final String label; final IconData icon; final VoidCallback onTap; final bool filled; @override Widget build(BuildContext context) => SizedBox(height: 52, child: filled ? FilledButton.icon(style: FilledButton.styleFrom(backgroundColor: _green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))), onPressed: onTap, icon: Icon(icon), label: Text(label, style: const TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.bold))) : OutlinedButton.icon(style: OutlinedButton.styleFrom(foregroundColor: _green, side: const BorderSide(color: _green), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))), onPressed: onTap, icon: Icon(icon), label: Text(label, style: const TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.bold)))); }
class _Shortcut extends StatelessWidget { const _Shortcut({required this.label, required this.icon, required this.onTap}); final String label; final IconData icon; final VoidCallback onTap; @override Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(16), child: Container(padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE7E4DC))), child: Column(children: [Icon(icon, color: _green), const SizedBox(height: 6), Text(label, style: const TextStyle(fontFamily: 'Tajawal', fontWeight: FontWeight.bold, fontSize: 12))]))); }
