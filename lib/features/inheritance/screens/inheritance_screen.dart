import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import '../services/inheritance_engine.dart';

const _green = Color(0xFF0A5C36);
const _storeKey = 'itqan_inheritance_cases_v1';

class InheritanceScreen extends StatefulWidget {
  const InheritanceScreen({super.key});
  @override
  State<InheritanceScreen> createState() => _InheritanceScreenState();
}

class _InheritanceScreenState extends State<InheritanceScreen> {
  int _page = 0;
  final _engine = InheritanceEngine();
  final _estate = TextEditingController();
  final _debt = TextEditingController(text: '0');
  final _funeral = TextEditingController(text: '0');
  final _will = TextEditingController(text: '0');
  bool _male = true;
  bool _special = false;
  final Map<Heir, int> _counts = {for (final h in Heir.values) h: 0};
  InheritanceResult? _result;
  String? _error;
  List<Map<String, dynamic>> _history = [];

  @override
  void initState() { super.initState(); _loadHistory(); }
  @override
  void dispose() { for (final c in [_estate, _debt, _funeral, _will]) { c.dispose(); } super.dispose(); }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storeKey);
    if (raw == null) return;
    try { final items = (jsonDecode(raw) as List).cast<Map<String, dynamic>>(); if (mounted) setState(() => _history = items); } catch (_) { /* ignore malformed local cache */ }
  }
  Future<void> _saveHistory() async {
    final result = _result!;
    final item = {'date': DateTime.now().toIso8601String(), 'net': result.netEstateCents,
      'method': result.method, 'shares': result.shares.map((s) => {'heir': s.heir.name, 'count': s.count, 'fraction': s.fraction.toString(), 'cents': s.amountCents}).toList()};
    _history.insert(0, item); if (_history.length > 30) _history = _history.take(30).toList();
    final prefs = await SharedPreferences.getInstance(); await prefs.setString(_storeKey, jsonEncode(_history));
    if (mounted) setState(() {});
  }

  int _money(TextEditingController c) {
    final v = double.tryParse(c.text.trim().replaceAll(',', '.'));
    if (v == null || v < 0) throw InheritanceException('أدخل مبالغ صحيحة غير سالبة.');
    return (v * 100).round();
  }
  void _calculate() {
    try {
      final result = _engine.calculate(InheritanceInput(estateCents: _money(_estate), debtCents: _money(_debt), funeralCents: _money(_funeral), willCents: _money(_will), deceasedMale: _male,
        husbands: _counts[Heir.husband]!, wives: _counts[Heir.wife]!, fathers: _counts[Heir.father]!, mothers: _counts[Heir.mother]!, sons: _counts[Heir.sons]!, daughters: _counts[Heir.daughters]!, otherHeirs: _special, specialCase: _special));
      setState(() { _result = result; _error = null; _page = 3; });
    } on InheritanceException catch (e) { setState(() => _error = e.message); }
  }
  String _currency(int cents) => '${(cents / 100).toStringAsFixed(2)}';
  Future<void> _share() async {
    final r = _result; if (r == null) return;
    final text = StringBuffer('حاسبة المواريث الشرعية\nصافي التركة: ${_currency(r.netEstateCents)}\n${r.method}\n');
    for (final s in r.shares) { text.writeln('${InheritanceEngine.label(s.heir)} (${s.count}): ${s.fraction} — ${s.percent.toStringAsFixed(2)}% — ${_currency(s.amountCents)}'); }
    text.writeln('\nهذه نتيجة آلية للحالات المحددة وليست فتوى. راجع مختصاً عند الشك.');
    await Share.share(text.toString(), subject: 'نتيجة قسمة التركة');
  }

  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: const Color(0xFFF9F6F0), appBar: AppBar(title: const Text('المواريث'), backgroundColor: const Color(0xFFF9F6F0), foregroundColor: _green), body: SafeArea(child: _page == 0 ? _welcome() : _page == 1 ? _menu() : _page == 2 ? _form() : _page == 3 ? _resultPage() : _historyPage()));

  Widget _welcome() => Center(child: Padding(padding: const EdgeInsets.all(28), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Container(width: 116, height: 116, decoration: BoxDecoration(color: _green, borderRadius: BorderRadius.circular(36)), child: const Icon(Icons.balance_rounded, color: Colors.white, size: 66)), const SizedBox(height: 26), const Text('حاسبة المواريث الشرعية', textAlign: TextAlign.center, style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: _green)), const SizedBox(height: 12), const Text('حساب محلي قابل للمراجعة، يحفظ خصوصية بياناتك ولا يتصل بأي خادم.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16)), const SizedBox(height: 24), _notice(), const SizedBox(height: 26), FilledButton.icon(onPressed: () => setState(() => _page = 1), icon: const Icon(Icons.arrow_forward_rounded), label: const Text('متابعة'), style: FilledButton.styleFrom(backgroundColor: _green, padding: const EdgeInsets.symmetric(horizontal: 38, vertical: 14)))])));
  Widget _menu() => ListView(padding: const EdgeInsets.all(20), children: [const Text('خدمة المواريث', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: _green)), const SizedBox(height: 16), _actionCard(Icons.calculate_outlined, 'حساب ميراث جديد', 'أدخل التركة والورثة', () => setState(() { _page = 2; _error = null; })), _actionCard(Icons.history, 'المسائل السابقة', '${_history.length} محفوظة على هذا الجهاز', () => setState(() => _page = 4)), _actionCard(Icons.menu_book_outlined, 'دليل أحكام الميراث', 'أصول عامة وتنبيهات مهمة', () => setState(() => _page = 5)), const SizedBox(height: 16), _notice()]);
  Widget _actionCard(IconData icon, String title, String subtitle, VoidCallback action) => Card(child: ListTile(leading: Icon(icon, color: _green, size: 30), title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(subtitle), trailing: const Icon(Icons.chevron_left), onTap: action));
  Widget _notice() => Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFFFFF4DF), borderRadius: BorderRadius.circular(14)), child: const Text('تنبيه: لا تُصدر هذه الأداة فتوى. الحمل والخنثى والمفقود، والإخوة وسائر العصبات والقرابات، والوصايا المختلف فيها، تحتاج إلى مختص. لا تعتمد القسمة قبل مراجعة عالم فرائض والجهة النظامية المختصة.', style: TextStyle(height: 1.5)));

  Widget _form() => ListView(padding: const EdgeInsets.all(18), children: [Row(children: [IconButton(onPressed: () => setState(() => _page = 1), icon: const Icon(Icons.arrow_back)), const Text('بيانات المسألة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))]), _field('قيمة التركة الإجمالية', _estate), _field('الديون المستحقة', _debt), _field('مصاريف التجهيز المعقولة', _funeral), _field('الوصية (بعد سداد الدين والتجهيز)', _will), const SizedBox(height: 8), const Text('جنس المتوفى'), SegmentedButton<bool>(segments: const [ButtonSegment(value: true, label: Text('ذكر')), ButtonSegment(value: false, label: Text('أنثى'))], selected: {_male}, onSelectionChanged: (s) => setState(() => _male = s.first)), const SizedBox(height: 16), const Text('الورثة الأصول والفروع', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)), for (final h in Heir.values) _countTile(h), SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('يوجد وارث آخر أو حالة خاصة'), subtitle: const Text('الإخوة، الأجداد، الجدات، الأحفاد، الحمل، الخنثى، المفقود أو غيرهم'), value: _special, onChanged: (v) => setState(() => _special = v)), if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)), const SizedBox(height: 12), _notice(), const SizedBox(height: 18), FilledButton(onPressed: _calculate, style: FilledButton.styleFrom(backgroundColor: _green, padding: const EdgeInsets.all(15)), child: const Text('احسب التوزيع'))]);
  Widget _field(String label, TextEditingController c) => Padding(padding: const EdgeInsets.only(top: 12), child: TextField(controller: c, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: InputDecoration(labelText: label, suffixText: 'مبلغ', border: const OutlineInputBorder())));
  Widget _countTile(Heir h) { final label = InheritanceEngine.label(h); final enabled = h != Heir.husband && h != Heir.wife || (_male ? h == Heir.wife : h == Heir.husband); return ListTile(contentPadding: EdgeInsets.zero, title: Text(label), subtitle: Text(switch(h) { Heir.sons || Heir.daughters => 'العدد', _ => '0 أو 1' }), trailing: SizedBox(width: 150, child: Row(children: [IconButton(onPressed: enabled && _counts[h]! > 0 ? () => setState(() => _counts[h] = _counts[h]! - 1) : null, icon: const Icon(Icons.remove_circle_outline)), Expanded(child: Text('${_counts[h]}', textAlign: TextAlign.center)), IconButton(onPressed: enabled ? () => setState(() => _counts[h] = _counts[h]! + 1) : null, icon: const Icon(Icons.add_circle_outline))]))); }

  Widget _resultPage() { final r = _result; if (r == null) return const SizedBox.shrink(); return ListView(padding: const EdgeInsets.all(18), children: [Row(children: [IconButton(onPressed: () => setState(() => _page = 2), icon: const Icon(Icons.arrow_back)), const Text('نتيجة الحساب', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))]), Card(color: _green, child: Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('صافي التركة بعد الدين والتجهيز والوصية', style: TextStyle(color: Colors.white70)), Text(_currency(r.netEstateCents), style: const TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.bold))]))), Text('أصل المسألة: ${r.base}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text(r.method), const SizedBox(height: 10), const Text('جدول التوزيع', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), const SizedBox(height: 8), for (final s in r.shares) Card(child: ListTile(title: Text(InheritanceEngine.label(s.heir)), subtitle: Text('العدد: ${s.count} • الكسر: ${s.fraction} • ${s.percent.toStringAsFixed(2)}%'), trailing: Text(_currency(s.amountCents), style: const TextStyle(fontWeight: FontWeight.bold)))), const Text('ملاحظات التدقيق', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)), for (final n in r.notes) Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Text('• $n')), _notice(), Wrap(spacing: 10, children: [FilledButton.icon(onPressed: _saveHistory, icon: const Icon(Icons.save), label: const Text('حفظ محلياً')), OutlinedButton.icon(onPressed: _share, icon: const Icon(Icons.share), label: const Text('مشاركة / طباعة'))])]); }
  Widget _historyPage() => ListView(padding: const EdgeInsets.all(18), children: [Row(children: [IconButton(onPressed: () => setState(() => _page = 1), icon: const Icon(Icons.arrow_back)), const Text('المسائل السابقة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))]), if (_history.isEmpty) const Padding(padding: EdgeInsets.all(30), child: Text('لا توجد مسائل محفوظة بعد.', textAlign: TextAlign.center)), for (final item in _history) Card(child: ListTile(leading: const Icon(Icons.receipt_long, color: _green), title: Text('صافي التركة: ${_currency(item['net'] as int)}'), subtitle: Text('${item['method']} • ${item['date'].toString().split('T').first}'), isThreeLine: true))]);
}
