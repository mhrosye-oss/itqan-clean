import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/typography.dart';
import '../../../../core/ui/base_widgets.dart';
import '../../data/audio/audio_player_service.dart';

/// شاشة عرض نتيجة التسميع القرآني التفاعلية
class RecitationResultScreen extends ConsumerStatefulWidget {
  const RecitationResultScreen({super.key});

  @override
  ConsumerState<RecitationResultScreen> createState() =>
      _RecitationResultScreenState();
}

class _RecitationResultScreenState extends ConsumerState<RecitationResultScreen> {
  final AudioPlayerService _userAudioPlayer = AudioPlayerService();
  final AudioPlayerService _sheikhAudioPlayer = AudioPlayerService();

  bool _isPlayingUser = false;
  bool _isPlayingSheikh = false;
  Map<String, dynamic>? _resultData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadResult();

    _userAudioPlayer.playerStateStream.listen((state) {
      if (mounted) setState(() => _isPlayingUser = state.playing);
    });

    _sheikhAudioPlayer.playerStateStream.listen((state) {
      if (mounted) setState(() => _isPlayingSheikh = state.playing);
    });
  }

  @override
  void dispose() {
    _userAudioPlayer.dispose();
    _sheikhAudioPlayer.dispose();
    super.dispose();
  }

  Future<void> _loadResult() async {
    try {
      final box = await Hive.openBox('quran_teacher_recitation');
      final last = box.get('lastResult');
      if (last != null && last is Map) {
        setState(() {
          _resultData = Map<String, dynamic>.from(last);
          _isLoading = false;
        });
      } else {
        setState(() => _isLoading = false);
      }
    } catch (_) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _toggleUserAudio() async {
    final path = _resultData?['audioPath'] as String?;
    if (path == null) return;

    if (_isPlayingSheikh) {
      await _sheikhAudioPlayer.stop();
    }

    if (_isPlayingUser) {
      await _userAudioPlayer.pause();
    } else {
      try {
        await _userAudioPlayer.playFilePath(path);
      } catch (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تعذر تشغيل التسجيل الصوتي.'),
              backgroundColor: ItqanColors.roseGold,
            ),
          );
        }
      }
    }
  }

  Future<void> _toggleSheikhAudio() async {
    final url = _resultData?['reciterAudioUrl'] as String?;
    if (url == null || url.isEmpty) return;

    if (_isPlayingUser) {
      await _userAudioPlayer.stop();
    }

    if (_isPlayingSheikh) {
      await _sheikhAudioPlayer.pause();
    } else {
      try {
        await _sheikhAudioPlayer.playUrl(url);
      } catch (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('تعذر تشغيل تلاوة الشيخ المعتمدة، تحقق من اتصال الإنترنت.'),
              backgroundColor: ItqanColors.roseGold,
            ),
          );
        }
      }
    }
  }

  Future<void> _saveToRevisionSchedule() async {
    if (_resultData == null) return;
    try {
      final progressBox = await Hive.openBox('quran_teacher_progress');
      final sessionData = {
        'surah': _resultData!['surah'],
        'surahName': _resultData!['surahName'],
        'startAyah': _resultData!['startAyah'],
        'endAyah': _resultData!['endAyah'],
        'verseCount': ((_resultData!['endAyah'] as int? ?? 1) -
                (_resultData!['startAyah'] as int? ?? 1) +
                1),
        'masteryLevel': 'تسميع صوتي',
        'isRevision': true,
        'accuracy': _resultData!['accuracy'],
        'timestamp': DateTime.now().toIso8601String(),
        'nextReviewDate':
            DateTime.now().add(const Duration(days: 2)).toIso8601String(),
      };
      await progressBox.add(sessionData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('تمت إضافة هذا المقطع إلى جدول مراجعتك بنجاح!'),
            backgroundColor: ItqanColors.emeraldDark,
          ),
        );
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final bool hasLiveRecognition =
        _resultData?['hasLiveRecognition'] == true;
    final double accuracy = (_resultData?['accuracy'] as num?)?.toDouble() ?? 0.0;
    final List<dynamic> rawWordAnalysis =
        _resultData?['wordAnalysis'] as List<dynamic>? ?? [];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: const TeacherAppBar(title: 'نتيجة التسميع'),
        body: SafeArea(
          child: _isLoading
              ? const TeacherLoadingWidget(message: 'جاري تحميل تفاصيل التسميع...')
              : _resultData == null
                  ? const TeacherEmptyState(
                      title: 'لا توجد نتائج سابقة',
                      subtitle: 'قم بتسجيل تلاوتك في شاشة "سمّع لي" أولاً',
                      icon: Icons.mic_none_rounded,
                    )
                  : ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        // بطاقة السورة والمقطع المستهدف
                        _buildSurahHeaderCard(),

                        const SizedBox(height: 16),

                        // بطاقة الدرجة والتقييم الذكي
                        _buildAccuracyScoreCard(
                          hasLiveRecognition: hasLiveRecognition,
                          accuracy: accuracy,
                        ),

                        const SizedBox(height: 18),

                        // تدقيق الكلمات والآيات القرآنية كلمة بكلمة
                        if (rawWordAnalysis.isNotEmpty)
                          _buildWordByWordCard(rawWordAnalysis),

                        const SizedBox(height: 18),

                        // مشغلات الصوت (تلاوة المستخدم + تلاوة الشيخ المعتمدة)
                        _buildAudioPlayersSection(),

                        const SizedBox(height: 24),

                        // أزرار الإجراءات
                        FilledButton.icon(
                          onPressed: () {
                            Navigator.of(context)
                                .pushReplacementNamed('/teacher_recitation');
                          },
                          style: FilledButton.styleFrom(
                            backgroundColor: ItqanColors.emerald,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          icon: const Icon(Icons.replay_rounded, size: 18),
                          label: const Text(
                            'تسميع مقطع آخر أو إعادة المحاولة',
                            style: TextStyle(
                              fontFamily: ItqanTypography.uiFont,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        OutlinedButton.icon(
                          onPressed: _saveToRevisionSchedule,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: ItqanColors.emerald,
                            side: const BorderSide(color: ItqanColors.emerald),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          icon: const Icon(Icons.schedule_rounded, size: 18),
                          label: const Text(
                            'إضافة المقطع لجدول المراجعة التراكمية',
                            style: TextStyle(
                              fontFamily: ItqanTypography.uiFont,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text(
                            'العودة إلى رئيسية المعلّم',
                            style: TextStyle(
                              fontFamily: ItqanTypography.uiFont,
                              color: ItqanColors.muted,
                            ),
                          ),
                        ),
                      ],
                    ),
        ),
      ),
    );
  }

  Widget _buildSurahHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: ItqanColors.emerald.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: ItqanColors.emerald,
              size: 26,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'سورة ${_resultData!["surahName"] ?? ""}',
                  style: const TextStyle(
                    fontFamily: ItqanTypography.arabicFont,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: ItqanColors.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'الآيات من ${_resultData!["startAyah"]} إلى ${_resultData!["endAyah"]}',
                  style: const TextStyle(
                    fontFamily: ItqanTypography.uiFont,
                    fontSize: 13,
                    color: ItqanColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccuracyScoreCard({
    required bool hasLiveRecognition,
    required double accuracy,
  }) {
    if (!hasLiveRecognition) {
      return Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.amber.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.amber.withValues(alpha: 0.35)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_rounded, color: Colors.amber, size: 26),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'وضع المراجعة الذاتية والاستماع المزدوج',
                    style: TextStyle(
                      fontFamily: ItqanTypography.uiFont,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'تم تسجيل تلاوتك بنجاح. يمكنك الاستماع لصوتك ومقارنته مباشرة بتلاوة الشيخ المقرئ المعتمدة كلمة بكلمة لتدقيق وتثبيت حفظك.',
                    style: TextStyle(
                      fontFamily: ItqanTypography.uiFont,
                      fontSize: 12.5,
                      height: 1.5,
                      color: Colors.brown,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final isMastered = accuracy >= 90;
    final isGood = accuracy >= 75 && accuracy < 90;

    final badgeColor = isMastered
        ? ItqanColors.emerald
        : isGood
            ? const Color(0xFF0284C7)
            : ItqanColors.roseGold;

    final badgeTitle = isMastered
        ? 'ممتاز! تلاوة متقنة ومثبتة'
        : isGood
            ? 'جيد جداً! بحاجة لتثبيت بسيط'
            : 'بحاجة لتكرار ومراجعة الحفظ';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: badgeColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: badgeColor.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${accuracy.round()}%',
                  style: TextStyle(
                    fontFamily: ItqanTypography.uiFont,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: badgeColor,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      badgeTitle,
                      style: TextStyle(
                        fontFamily: ItqanTypography.uiFont,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: badgeColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'تم نطق ${_resultData!['matchedCount']} من إجمالي ${_resultData!['totalWords']} كلمة بدقة',
                      style: const TextStyle(
                        fontFamily: ItqanTypography.uiFont,
                        fontSize: 13,
                        color: ItqanColors.inkSoft,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (accuracy / 100).clamp(0.0, 1.0),
              backgroundColor: Colors.grey.shade200,
              color: badgeColor,
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWordByWordCard(List<dynamic> rawWordAnalysis) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'تدقيق الكلمات القرآنية المسموعة:',
                style: TextStyle(
                  fontFamily: ItqanTypography.uiFont,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: ItqanColors.ink,
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: ItqanColors.emerald,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text('صحيحة',
                      style: TextStyle(fontSize: 11, fontFamily: 'Tajawal')),
                  const SizedBox(width: 10),
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: ItqanColors.roseGold,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Text('بحاجة مراجعة',
                      style: TextStyle(fontSize: 11, fontFamily: 'Tajawal')),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 6,
            runSpacing: 8,
            children: rawWordAnalysis.map((item) {
              if (item is! Map) return const SizedBox();
              final origText = item['originalText'] as String? ?? '';
              final status = item['status'] as String? ?? 'matched';
              final isMatched = status == 'matched';

              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: isMatched
                      ? ItqanColors.emerald.withValues(alpha: 0.12)
                      : ItqanColors.roseGold.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isMatched
                        ? ItqanColors.emerald.withValues(alpha: 0.35)
                        : ItqanColors.roseGold.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      origText,
                      style: TextStyle(
                        fontFamily: ItqanTypography.arabicFont,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: isMatched
                            ? ItqanColors.emeraldDark
                            : ItqanColors.roseGold,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      isMatched
                          ? Icons.check_circle_rounded
                          : Icons.error_outline_rounded,
                      size: 13,
                      color: isMatched
                          ? ItqanColors.emerald
                          : ItqanColors.roseGold,
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildAudioPlayersSection() {
    final reciterAudioUrl = _resultData?['reciterAudioUrl'] as String?;

    return Column(
      children: [
        // مشغل تسجيل صوت المستخدم
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: ItqanColors.emerald.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ItqanColors.emerald.withValues(alpha: 0.2)),
          ),
          child: Row(
            children: [
              IconButton.filled(
                style: IconButton.styleFrom(
                  backgroundColor: ItqanColors.emerald,
                  foregroundColor: Colors.white,
                ),
                icon: Icon(_isPlayingUser
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded),
                onPressed: _toggleUserAudio,
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'استمع لتسجيلك الصوتي',
                      style: TextStyle(
                        fontFamily: ItqanTypography.uiFont,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: ItqanColors.emeraldDark,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'اضغط للتحقق من وضوح نطقك ومخارج الحروف',
                      style: TextStyle(
                        fontFamily: ItqanTypography.uiFont,
                        fontSize: 11.5,
                        color: ItqanColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        if (reciterAudioUrl != null && reciterAudioUrl.isNotEmpty) ...[
          const SizedBox(height: 12),
          // مشغل تلاوة الشيخ المقرئ المعتمدة للمقارنة
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF064E3B).withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: const Color(0xFF064E3B).withValues(alpha: 0.2)),
            ),
            child: Row(
              children: [
                IconButton.filled(
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF064E3B),
                    foregroundColor: Colors.white,
                  ),
                  icon: Icon(_isPlayingSheikh
                      ? Icons.pause_rounded
                      : Icons.play_arrow_rounded),
                  onPressed: _toggleSheikhAudio,
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'استمع لتلاوة الشيخ المقرئ المعتمدة',
                        style: TextStyle(
                          fontFamily: ItqanTypography.uiFont,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF064E3B),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'قارن تلاوتك بأداء الشيخ المتقن للمقطع ذاته',
                        style: TextStyle(
                          fontFamily: ItqanTypography.uiFont,
                          fontSize: 11.5,
                          color: ItqanColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
