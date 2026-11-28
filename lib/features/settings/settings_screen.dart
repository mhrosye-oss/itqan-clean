import 'package:flutter/material.dart';
import 'package:itqan/l10n/app_localizations.dart';
import '../../core/extensions/context_extensions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/spacing.dart';
import '../../core/theme/typography.dart';
import '../../core/settings/app_settings_provider.dart';
import 'settings_service.dart';
import '../mushaf/bookmarks_screen.dart';
import '../prayer/services/prayer_notification_service.dart';
import '../prayer/services/prayer_times_service.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    final s = ref.read(settingsProvider);
    _nameController = TextEditingController(text: s.userName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _update(AppSettings s) => ref.read(settingsProvider.notifier).update(s);

  Future<void> _changeLanguage(String language) async {
    const localeCodes = {
      'arabic': 'ar',
      'english': 'en',
      'french': 'fr',
      'turkish': 'tr',
      'urdu': 'ur',
      'bengali': 'bn',
      'hindi': 'hi',
      'spanish': 'es',
      'indonesian': 'id',
      'uzbek': 'uz',
    };
    final code = localeCodes[language];
    if (code == null) return;

    try {
      await ref.read(settingsProvider.notifier).update(
            ref.read(settingsProvider).copyWith(language: language),
          );
      if (!mounted) return;
      await AppSettingsScope.of(context).setLocale(Locale(code));
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${context.l10n.settingsSaveLanguageError}: $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(settingsProvider);

    return Scaffold(
      backgroundColor: ItqanColors.void_,
      appBar: AppBar(
        backgroundColor: ItqanColors.void_,
        title: Text(AppLocalizations.of(context)!.settingsTitle,
            style: ItqanTypography.heading2),
      ),
      body: ListView(
        padding: const EdgeInsets.all(ItqanSpacing.lg),
        children: [
          _sectionTitle(s, context.l10n.settingsProfile),
          _card([
            TextField(
              controller: _nameController,
              style: ItqanTypography.body,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.settingsName,
                labelStyle: TextStyle(color: ItqanColors.mist),
                enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: ItqanColors.charcoal)),
                focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: ItqanColors.gold)),
              ),
              onChanged: (v) => _update(s.copyWith(userName: v)),
            ),
            const SizedBox(height: ItqanSpacing.md),
            Text(AppLocalizations.of(context)!.settingsLevel,
                style: ItqanTypography.caption),
            const SizedBox(height: ItqanSpacing.sm),
            _SegmentedPicker(
              options: const ['Beginner', 'Intermediate', 'Advanced'],
              labels: {
                'Beginner': context.l10n.settingsLevelBeginner,
                'Intermediate': context.l10n.settingsLevelIntermediate,
                'Advanced': context.l10n.settingsLevelAdvanced,
              },
              selected: _capitalize(s.level),
              onSelect: (v) => _update(s.copyWith(level: v.toLowerCase())),
            ),
            const SizedBox(height: ItqanSpacing.md),
            Text(AppLocalizations.of(context)!.settingsDailyGoal,
                style: ItqanTypography.caption),
            const SizedBox(height: ItqanSpacing.sm),
            _ChipPicker(
              options: const ['10 min', '20 min', '30 min'],
              labels: {
                '10 min': '10 ${context.l10n.progressMinutes}',
                '20 min': '20 ${context.l10n.progressMinutes}',
                '30 min': '30 ${context.l10n.progressMinutes}',
              },
              selected: '${s.dailyGoalMinutes} min',
              onSelect: (v) => _update(
                  s.copyWith(dailyGoalMinutes: int.parse(v.split(' ')[0]))),
            ),
          ]),
          _sectionTitle(s, context.l10n.settingsQuranDisplay),
          _card([
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.of(context)!.settingsScript,
                    style: ItqanTypography.body),
                _SegmentedPicker(
                  options: const ['Uthmani', 'Indo-Pak'],
                  selected:
                      s.quranicScript == 'uthmani' ? 'Uthmani' : 'Indo-Pak',
                  onSelect: (v) => _update(s.copyWith(
                      quranicScript: v == 'Uthmani' ? 'uthmani' : 'indopak')),
                  compact: true,
                ),
              ],
            ),
            const SizedBox(height: ItqanSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(AppLocalizations.of(context)!.settingsFontSize,
                    style: ItqanTypography.caption),
                Text('${s.fontSize.round()}px',
                    style: ItqanTypography.caption
                        .copyWith(color: ItqanColors.gold)),
              ],
            ),
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: ItqanColors.gold,
                inactiveTrackColor: ItqanColors.charcoal,
                thumbColor: ItqanColors.gold,
                overlayColor: ItqanColors.goldGlow,
                trackHeight: 3,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
              ),
              child: Slider(
                value: s.fontSize,
                min: 20,
                max: 48,
                onChanged: (v) => _update(s.copyWith(fontSize: v)),
              ),
            ),
            Center(
              child: Text(
                'بِسْمِ اللَّهِ',
                style: TextStyle(
                    fontFamily: 'NotoNaskhArabic',
                    fontSize: s.fontSize,
                    color: ItqanColors.snow,
                    height: 2),
                textDirection: TextDirection.rtl,
              ),
            ),
            const SizedBox(height: ItqanSpacing.md),
            _TileRow(
              label: AppLocalizations.of(context)!.settingsBookmarks,
              icon: Icons.bookmark_rounded,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const BookmarksScreen())),
            ),
            const SizedBox(height: ItqanSpacing.sm),
            _SwitchRow(
              label: AppLocalizations.of(context)!.settingsTajweedColors,
              value: s.tajweedOverlay,
              onChanged: (v) => _update(s.copyWith(tajweedOverlay: v)),
            ),
            const SizedBox(height: ItqanSpacing.sm),
            _DropdownRow(
              label: AppLocalizations.of(context)!.settingsTranslationLanguage,
              value: s.translationLanguage,
              options: const {
                'english': 'English',
                'french': 'French',
                'arabic': 'Arabic Tafsir'
              },
              onChanged: (v) => _update(s.copyWith(translationLanguage: v)),
            ),
          ]),
          _sectionTitle(s, context.l10n.settingsAudio),
          _card([
            _DropdownRow(
              label: AppLocalizations.of(context)!.settingsQari,
              value: s.defaultQari,
              options: const {
                'alafasy': 'Alafasy',
                'abdulbasit': 'Abdul Basit',
                'alhusary': 'Al-Husary'
              },
              onChanged: (v) => _update(s.copyWith(defaultQari: v)),
            ),
            const SizedBox(height: ItqanSpacing.md),
            Text(AppLocalizations.of(context)!.settingsPlaybackSpeed,
                style: ItqanTypography.caption),
            const SizedBox(height: ItqanSpacing.sm),
            _ChipPicker(
              options: const ['0.75×', '1.0×', '1.25×'],
              selected: '${s.playbackSpeed}×',
              onSelect: (v) => _update(s.copyWith(
                  playbackSpeed: double.parse(v.replaceAll('×', '')))),
            ),
          ]),
          _sectionTitle(s, context.l10n.settingsScoring),
          _card([
            Text(AppLocalizations.of(context)!.settingsDifficulty,
                style: ItqanTypography.caption),
            const SizedBox(height: ItqanSpacing.sm),
            _SegmentedPicker(
              options: const ['Beginner', 'Intermediate', 'Advanced'],
              labels: {
                'Beginner': context.l10n.settingsLevelBeginner,
                'Intermediate': context.l10n.settingsLevelIntermediate,
                'Advanced': context.l10n.settingsLevelAdvanced,
              },
              selected: _capitalize(s.scoringDifficulty),
              onSelect: (v) =>
                  _update(s.copyWith(scoringDifficulty: v.toLowerCase())),
            ),
            const SizedBox(height: ItqanSpacing.md),
            _ScoringWeightsTable(level: s.scoringDifficulty),
          ]),
          _sectionTitle(s, context.l10n.settingsApp),
          _card([
            Row(
              children: [
                const Icon(Icons.light_mode_rounded,
                    color: ItqanColors.roseGold, size: 20),
                const SizedBox(width: ItqanSpacing.sm),
                Expanded(
                  child: Text(
                    AppLocalizations.of(context)!.settingsTheme,
                    style: ItqanTypography.body,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: ItqanColors.roseGold.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(ItqanRadius.full),
                  ),
                  child: Text(
                    context.l10n.settingsThemeLight,
                    style: const TextStyle(
                      color: ItqanColors.roseGold,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: ItqanSpacing.sm),
            _DropdownRow(
              label: AppLocalizations.of(context)!.settingsLanguage,
              value: s.language,
              options: {
                'arabic': context.l10n.settingsLangArabic,
                'english': context.l10n.settingsLangEnglish,
                'french': context.l10n.settingsLangFrench,
                'turkish': context.l10n.settingsLangTurkish,
                'urdu': context.l10n.settingsLangUrdu,
                'bengali': context.l10n.settingsLangBengali,
                'hindi': context.l10n.settingsLangHindi,
                'spanish': context.l10n.settingsLangSpanish,
                'indonesian': context.l10n.settingsLangIndonesian,
                'uzbek': context.l10n.settingsLangUzbek,
              },
              onChanged: _changeLanguage,
            ),
            const SizedBox(height: ItqanSpacing.sm),
            _SwitchRow(
              label: AppLocalizations.of(context)!.settingsNotifications,
              value: s.notifications,
              onChanged: (enabled) async {
                _update(s.copyWith(notifications: enabled));
                final messenger = ScaffoldMessenger.of(context);
                final l10n = context.l10n;
                try {
                  if (enabled) {
                    await PrayerTimesService.scheduleUpcomingNotifications();
                  } else {
                    await PrayerNotificationService.instance
                        .cancelPrayerNotifications();
                  }
                } catch (error) {
                  if (!mounted) return;
                  _update(s.copyWith(notifications: false));
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(
                        l10n.settingsPrayerNotifError('$error'),
                      ),
                    ),
                  );
                }
              },
            ),
          ]),
          _sectionTitle(s, context.l10n.settingsAbout),
          _card([
            _AboutRow(
                label: AppLocalizations.of(context)!.settingsVersion,
                value: '1.0.0'),
            const SizedBox(height: ItqanSpacing.sm),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.code, color: ItqanColors.gold, size: 16),
              label: Text(context.l10n.settingsViewSourceGithub,
                  style: const TextStyle(color: ItqanColors.gold)),
              style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: ItqanColors.goldGlow)),
            ),
            const SizedBox(height: ItqanSpacing.sm),
            Text(AppLocalizations.of(context)!.settingsOpenSource,
                style: ItqanTypography.caption),
            const SizedBox(height: ItqanSpacing.xs),
            Text(
              AppLocalizations.of(context)!.settingsCredits,
              style: ItqanTypography.caption,
            ),
          ]),
          const SizedBox(height: ItqanSpacing.xl),
        ],
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';

  Widget _sectionTitle(AppSettings s, String title) => Padding(
        padding: const EdgeInsets.only(
            top: ItqanSpacing.lg, bottom: ItqanSpacing.sm),
        child: Text(title.toUpperCase(),
            style: ItqanTypography.label
                .copyWith(color: ItqanColors.mist, fontSize: 11)),
      );

  Widget _card(List<Widget> children) => Container(
        padding: const EdgeInsets.all(ItqanSpacing.md),
        decoration: BoxDecoration(
          color: ItqanColors.onyx,
          borderRadius: BorderRadius.circular(ItqanRadius.lg),
        ),
        child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, children: children),
      );
}

class _SegmentedPicker extends StatelessWidget {
  final List<String> options;
  final Map<String, String>? labels;
  final String selected;
  final ValueChanged<String> onSelect;
  final bool compact;

  const _SegmentedPicker({
    required this.options,
    this.labels,
    required this.selected,
    required this.onSelect,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
      children: options.map((o) {
        final active = o == selected;
        return Flexible(
          flex: compact ? 0 : 1,
          child: GestureDetector(
            onTap: () => onSelect(o),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              margin: const EdgeInsets.only(right: 4),
              decoration: BoxDecoration(
                color: active ? ItqanColors.gold : ItqanColors.charcoal,
                borderRadius: BorderRadius.circular(ItqanRadius.sm),
                border: Border.all(
                    color: active ? ItqanColors.goldLight : Colors.transparent),
              ),
              child: Text(labels?[o] ?? o,
                  style: TextStyle(
                    color: active ? ItqanColors.void_ : ItqanColors.silver,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  )),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ChipPicker extends StatelessWidget {
  final List<String> options;
  final Map<String, String>? labels;
  final String selected;
  final ValueChanged<String> onSelect;
  const _ChipPicker(
      {required this.options,
      this.labels,
      required this.selected,
      required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: options.map((o) {
        final active = o == selected;
        return ChoiceChip(
          label: Text(labels?[o] ?? o),
          selected: active,
          selectedColor: ItqanColors.goldShimmer,
          backgroundColor: ItqanColors.charcoal,
          labelStyle: TextStyle(
              color: active ? ItqanColors.gold : ItqanColors.mist,
              fontSize: 12),
          side:
              BorderSide(color: active ? ItqanColors.gold : Colors.transparent),
          onSelected: (_) => onSelect(o),
        );
      }).toList(),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;
  const _SwitchRow(
      {required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: ItqanTypography.body),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: ItqanColors.gold,
            activeThumbColor: ItqanColors.void_,
            inactiveTrackColor: ItqanColors.charcoal,
            inactiveThumbColor: ItqanColors.silver,
          ),
        ],
      );
}

class _DropdownRow extends StatelessWidget {
  final String label;
  final String value;
  final Map<String, String> options;
  final ValueChanged<String> onChanged;
  const _DropdownRow(
      {required this.label,
      required this.value,
      required this.options,
      required this.onChanged});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: ItqanTypography.body),
          DropdownButton<String>(
            value: options.containsKey(value) ? value : options.keys.first,
            dropdownColor: ItqanColors.onyx,
            style: ItqanTypography.body.copyWith(color: ItqanColors.gold),
            underline: const SizedBox(),
            items: options.entries
                .map(
                    (e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
                .toList(),
            onChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ],
      );
}

class _AboutRow extends StatelessWidget {
  final String label;
  final String value;
  const _AboutRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: ItqanTypography.body),
          Text(value,
              style: ItqanTypography.body.copyWith(color: ItqanColors.mist)),
        ],
      );
}

class _ScoringWeightsTable extends StatelessWidget {
  final String level;
  const _ScoringWeightsTable({required this.level});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final weights = switch (level) {
      'intermediate' => {
          l10n.resultsWordAccuracy: '30%',
          l10n.resultsLetterAccuracy: '30%',
          l10n.resultsTajweed: '30%',
          l10n.resultsFluency: '10%'
        },
      'advanced' => {
          l10n.resultsWordAccuracy: '20%',
          l10n.resultsLetterAccuracy: '30%',
          l10n.resultsTajweed: '40%',
          l10n.resultsFluency: '10%'
        },
      _ => {
          l10n.resultsWordAccuracy: '40%',
          l10n.resultsLetterAccuracy: '30%',
          l10n.resultsTajweed: '20%',
          l10n.resultsFluency: '10%'
        },
    };
    return Column(
      children: weights.entries
          .map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(e.key, style: ItqanTypography.caption),
                    Text(e.value,
                        style: ItqanTypography.caption
                            .copyWith(color: ItqanColors.gold)),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

class _TileRow extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _TileRow(
      {required this.label, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Icon(icon, color: ItqanColors.gold, size: 18),
              const SizedBox(width: 10),
              Expanded(child: Text(label, style: ItqanTypography.body)),
              const Icon(Icons.arrow_forward_ios_rounded,
                  color: ItqanColors.mist, size: 14),
            ],
          ),
        ),
      );
}
