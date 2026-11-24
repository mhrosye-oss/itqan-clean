import 'package:itqan/features/quran/services/arabic_normalizer.dart';

/// حالة الكلمة القرآنية في نتيجة التسميع
enum QuranWordStatus {
  matched, // نُطقت بشكل صحيح
  missing, // لم تُنطق أو سقطت سهواً
  mismatched, // نُطقت بشكل مختلف
}

/// تمثيل تحليلي للكلمة القرآنية
class QuranWordAnalysis {
  final String originalText;
  final String normalizedText;
  final QuranWordStatus status;

  const QuranWordAnalysis({
    required this.originalText,
    required this.normalizedText,
    required this.status,
  });

  Map<String, dynamic> toMap() => {
        'originalText': originalText,
        'normalizedText': normalizedText,
        'status': status.name,
      };

  factory QuranWordAnalysis.fromMap(Map<String, dynamic> map) {
    return QuranWordAnalysis(
      originalText: map['originalText'] as String? ?? '',
      normalizedText: map['normalizedText'] as String? ?? '',
      status: QuranWordStatus.values.firstWhere(
        (e) => e.name == map['status'],
        orElse: () => QuranWordStatus.matched,
      ),
    );
  }
}

/// نتيجة تقييم التسميع القرآني
class QuranRecitationEvaluation {
  final double accuracyPercentage;
  final int totalExpectedWords;
  final int matchedWordsCount;
  final List<QuranWordAnalysis> wordAnalysis;
  final String transcript;
  final String expectedText;
  final bool hasLiveRecognition;

  const QuranRecitationEvaluation({
    required this.accuracyPercentage,
    required this.totalExpectedWords,
    required this.matchedWordsCount,
    required this.wordAnalysis,
    required this.transcript,
    required this.expectedText,
    required this.hasLiveRecognition,
  });
}

/// محرك مقارنة وتقييم التلاوة القرآنية بالرسم العثماني والنص المنطوق
class QuranRecitationEvaluator {
  /// تقييم النص المنطوق مقابل النص القرآني المتوقع
  static QuranRecitationEvaluation evaluate({
    required String transcript,
    required String expectedQuranText,
  }) {
    final cleanExpected = expectedQuranText.trim();
    final cleanTranscript = transcript.trim();

    if (cleanTranscript.isEmpty) {
      // لم يتم التقاط كلام صوتي
      final words = cleanExpected.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
      return QuranRecitationEvaluation(
        accuracyPercentage: 0.0,
        totalExpectedWords: words.length,
        matchedWordsCount: 0,
        wordAnalysis: words
            .map((w) => QuranWordAnalysis(
                  originalText: w,
                  normalizedText: ArabicNormalizer.normalize(w),
                  status: QuranWordStatus.missing,
                ))
            .toList(),
        transcript: '',
        expectedText: cleanExpected,
        hasLiveRecognition: false,
      );
    }

    // تقسيم الكلمات
    final expectedWords = cleanExpected
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();

    final transcriptWords = cleanTranscript
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .map((w) => ArabicNormalizer.normalize(w))
        .toList();

    int matchedCount = 0;
    final List<QuranWordAnalysis> analysis = [];

    // مقارنة الكلمات باستخدام خوارزمية تطابق مرنة تأخذ في الاعتبار ترتيب الكلمات
    int searchIndex = 0;

    for (final origWord in expectedWords) {
      final normWord = ArabicNormalizer.normalize(origWord);
      bool isFound = false;

      // البحث عن الكلمة في نافذة الكلمات المنطوقة حول الموضع الحالي
      final windowStart = (searchIndex - 2).clamp(0, transcriptWords.length);
      final windowEnd = (searchIndex + 5).clamp(0, transcriptWords.length);

      for (int i = windowStart; i < windowEnd; i++) {
        if (_wordsMatch(normWord, transcriptWords[i])) {
          isFound = true;
          searchIndex = i + 1;
          break;
        }
      }

      // إذا لم توجد في النافذة، نبحث في كامل النص المنطوق
      if (!isFound) {
        for (int i = 0; i < transcriptWords.length; i++) {
          if (_wordsMatch(normWord, transcriptWords[i])) {
            isFound = true;
            break;
          }
        }
      }

      if (isFound) {
        matchedCount++;
        analysis.add(QuranWordAnalysis(
          originalText: origWord,
          normalizedText: normWord,
          status: QuranWordStatus.matched,
        ));
      } else {
        analysis.add(QuranWordAnalysis(
          originalText: origWord,
          normalizedText: normWord,
          status: QuranWordStatus.missing,
        ));
      }
    }

    final double accuracy = expectedWords.isEmpty
        ? 0.0
        : ((matchedCount / expectedWords.length) * 100).clamp(0.0, 100.0);

    return QuranRecitationEvaluation(
      accuracyPercentage: accuracy,
      totalExpectedWords: expectedWords.length,
      matchedWordsCount: matchedCount,
      wordAnalysis: analysis,
      transcript: cleanTranscript,
      expectedText: cleanExpected,
      hasLiveRecognition: true,
    );
  }

  /// فحص تطابق كلمتين مع التسامح في بعض الفروقات الصوتية البسيطة
  static bool _wordsMatch(String expected, String spoken) {
    if (expected == spoken) return true;

    // تطابق مع حذف ال التعريف
    final expNoAl = expected.startsWith('ال') ? expected.substring(2) : expected;
    final spkNoAl = spoken.startsWith('ال') ? spoken.substring(2) : spoken;
    if (expNoAl == spkNoAl && expNoAl.isNotEmpty) return true;

    // تشابه عبر Levenshtein distance بنسبة 80% فأكثر للكلمات الطويلة
    if (expected.length >= 4 && spoken.length >= 4) {
      final dist = _levenshtein(expected, spoken);
      if (dist <= 1) return true;
      if (expected.length >= 6 && dist <= 2) return true;
    }

    return false;
  }

  static int _levenshtein(String a, String b) {
    if (a == b) return 0;
    if (a.isEmpty) return b.length;
    if (b.isEmpty) return a.length;

    final List<int> v0 = List<int>.generate(b.length + 1, (i) => i);
    final List<int> v1 = List<int>.filled(b.length + 1, 0);

    for (int i = 0; i < a.length; i++) {
      v1[0] = i + 1;
      for (int j = 0; j < b.length; j++) {
        final cost = (a[i] == b[j]) ? 0 : 1;
        v1[j + 1] = [
          v1[j] + 1,
          v0[j + 1] + 1,
          v0[j] + cost,
        ].reduce((curr, next) => curr < next ? curr : next);
      }
      for (int j = 0; j <= b.length; j++) {
        v0[j] = v1[j];
      }
    }
    return v1[b.length];
  }
}
