import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:itqan/l10n/app_localizations.dart';
import 'dart:convert';

class WaqfScreen extends StatefulWidget {
  const WaqfScreen({super.key});

  @override
  State<WaqfScreen> createState() => _WaqfScreenState();
}

class _WaqfScreenState extends State<WaqfScreen> {
  bool _isLoading = true;
  int _ayahsRead = 0;
  int _khatmahsCompleted = 0;
  int _tasbihCount = 0;

  final String apiUrl = 'https://blueviolet-viper-439935.hostingersite.com/api.php';
  final String apiToken = 'MySecretToken123!';

  @override
  void initState() {
    super.initState();
    _fetchStats();
  }

  Future<void> _fetchStats() async {
    setState(() => _isLoading = true);
    try {
      var response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Authorization': 'Bearer $apiToken', 'Content-Type': 'application/json'},
        body: jsonEncode({'action': 'get_waqf_stats'}),
      );
      var data = jsonDecode(response.body);
      if (!mounted) return;
      if (data['status'] == 'success' && data['data'] != null) {
        setState(() {
          _ayahsRead = data['data']['ayahs_read'];
          _khatmahsCompleted = data['data']['khatmahs_completed'];
          _tasbihCount = data['data']['tasbih_count'];
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.waqfFetchError)));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _addActivity(String type) async {
    try {
      await http.post(
        Uri.parse(apiUrl),
        headers: {'Authorization': 'Bearer $apiToken', 'Content-Type': 'application/json'},
        body: jsonEncode({'action': 'add_waqf_activity', 'type': type}),
      );
      if (mounted) _fetchStats();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.waqfConnectionError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(l10n.waqfTitle, style: const TextStyle(color: Colors.white, fontSize: 18)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1B5E20),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF1B5E20)))
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B5E20),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.volunteer_activism, color: Colors.white, size: 60),
                        const SizedBox(height: 16),
                        Text(l10n.waqfYouMakeDiff, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                        const SizedBox(height: 8),
                        Text(l10n.waqfEveryPage, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, color: Colors.white70)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(l10n.waqfYourStats, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: theme.textTheme.bodyLarge?.color)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatCard('$_ayahsRead', l10n.waqfAyahRead, Icons.menu_book, theme),
                      _buildStatCard('$_khatmahsCompleted', l10n.waqfKhatmahCompleted, Icons.auto_stories, theme),
                      _buildStatCard('$_tasbihCount', l10n.waqfTasbihUnit, Icons.fingerprint, theme),
                    ],
                  ),
                  const SizedBox(height: 30),
                  const Divider(),
                  const SizedBox(height: 10),
                  Text('(للتجربة: اضغط لتسجيل نشاط جديد)', style: TextStyle(color: theme.textTheme.bodySmall?.color)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(onPressed: () => _addActivity('ayah'), child: Text(l10n.waqfReadAyahBtn)),
                      ElevatedButton(onPressed: () => _addActivity('tasbih'), child: Text(l10n.waqfTasbihBtn)),
                    ],
                  )
                ],
              ),
            ),
    );
  }

  Widget _buildStatCard(String count, String label, IconData icon, ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF1B5E20), size: 30),
          const SizedBox(height: 8),
          Text(count, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 12, color: theme.textTheme.bodySmall?.color)),
        ],
      ),
    );
  }
}
