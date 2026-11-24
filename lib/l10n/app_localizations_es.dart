// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Itqan';

  @override
  String get navHome => 'Inicio';

  @override
  String get navQuran => 'Corán';

  @override
  String get navProgress => 'Progreso';

  @override
  String get navSettings => 'Configuración';

  @override
  String get homeGreeting => 'Assalamu Alaikum';

  @override
  String get homeSubtitle => 'Bienvenido a Itqan';

  @override
  String get homeContinueReading => 'متابعة القراءة';

  @override
  String get homeStartReading => 'ابدأ بالفاتحة';

  @override
  String get homeContinueBtn => 'متابعة ←';

  @override
  String get homeStartFromBeginning => 'من البداية ١';

  @override
  String get homeLastRead => 'آخر قراءة';

  @override
  String get homePracticeMode => 'وضع الممارسة';

  @override
  String get homeReadMode => 'وضع القراءة';

  @override
  String get homeListenMode => 'وضع الاستماع';

  @override
  String get homeProgressMode => 'التقدم';

  @override
  String get quranTitle => 'القرآن الكريم';

  @override
  String get quranSurahsTab => 'السور';

  @override
  String get quranJuzTab => 'الأجزاء';

  @override
  String get quranSearchHint => 'ابحث عن سورة...';

  @override
  String quranAyahCount(int count) {
    return '$count آيات';
  }

  @override
  String get quranMakki => 'مكية';

  @override
  String get quranMadani => 'مدنية';

  @override
  String quranJuzLabel(int number) {
    return 'الجزء $number';
  }

  @override
  String get quranReadBtn => 'قراءة';

  @override
  String get quranPracticeBtn => 'ممارسة';

  @override
  String mushafPage(int page) {
    return 'صفحة $page';
  }

  @override
  String mushafJuz(int number) {
    return 'الجزء $number';
  }

  @override
  String get mushafBookmarkSaved => 'تم حفظ الإشارة ✓';

  @override
  String get mushafBookmarkRemoved => 'تمت إزالة الإشارة';

  @override
  String get mushafJumpToPage => 'انتقل إلى صفحة';

  @override
  String get mushafJumpConfirm => 'انتقال';

  @override
  String get mushafJumpCancel => 'إلغاء';

  @override
  String get mushafTranslationToggle => 'الترجمة';

  @override
  String get mushafTajweedToggle => 'التجويد';

  @override
  String get recitationTitle => 'التلاوة';

  @override
  String get recitationListenFirst => 'استمع أولاً';

  @override
  String get recitationRecord => 'سجّل';

  @override
  String get recitationStop => 'إيقاف';

  @override
  String get recitationRetry => 'إعادة المحاولة';

  @override
  String get expected_text_label => 'النص المتوقع';

  @override
  String get retry_button => 'إعادة المحاولة';

  @override
  String get save_progress_button => 'حفظ التقدم';

  @override
  String get progress_saved_message => 'تم حفظ التقدم';

  @override
  String get transcript_label => 'نص التفريغ';

  @override
  String get recitationNextAyah => 'الآية التالية ←';

  @override
  String get recitationRecording => 'جارٍ التسجيل';

  @override
  String get recitationProcessing => 'جارٍ التحليل...';

  @override
  String get recitationNextAyahLabel => 'الآية التالية';

  @override
  String get recitationLastAyah => 'هذه آخر آية';

  @override
  String get resultsTitle => 'النتائج';

  @override
  String get resultsOverallScore => 'النتيجة الإجمالية';

  @override
  String get resultsWordAccuracy => 'دقة الكلمات';

  @override
  String get resultsLetterAccuracy => 'دقة الحروف';

  @override
  String get resultsTajweed => 'التجويد';

  @override
  String get resultsFluency => 'الطلاقة';

  @override
  String get resultsExcellent => 'ممتاز! ما شاء الله';

  @override
  String get resultsGood => 'أداء جيد! استمر';

  @override
  String get resultsNeedsWork => 'هيا نتحسن معاً';

  @override
  String get resultsMistakeCards => 'الأخطاء';

  @override
  String get resultsHearCorrect => 'استمع للصحيح';

  @override
  String get resultsMyAudio => 'تسجيلي';

  @override
  String get progressTitle => 'التقدم';

  @override
  String get progressWeeklySummary => 'ملخص الأسبوع';

  @override
  String get progressSessions => 'جلسات';

  @override
  String get progressMinutes => 'دقيقة';

  @override
  String get progressAvgScore => 'متوسط النتيجة';

  @override
  String progressStreak(int days) {
    return 'سلسلة $days يوم';
  }

  @override
  String get progressActivity => 'نشاطي';

  @override
  String get progressSurahsMastery => 'إتقان السور';

  @override
  String get progressFocusAreas => 'مجالات التحسين';

  @override
  String get progressNoData => 'ابدأ التلاوة لرؤية تقدمك';

  @override
  String get progressTajweedMastery => 'إتقان التجويد';

  @override
  String get teacher_home_title => 'شاشة المعلم';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get settingsProfile => 'الملف الشخصي';

  @override
  String get settingsName => 'الاسم';

  @override
  String get settingsLevel => 'مستوى التلاوة';

  @override
  String get settingsLevelBeginner => 'مبتدئ';

  @override
  String get settingsLevelIntermediate => 'متوسط';

  @override
  String get settingsLevelAdvanced => 'متقدم';

  @override
  String get settingsDailyGoal => 'الهدف اليومي';

  @override
  String get settingsQuranDisplay => 'عرض القرآن';

  @override
  String get settingsScript => 'الرسم الإملائي';

  @override
  String get settingsFontSize => 'حجم الخط';

  @override
  String get settingsTajweedColors => 'ألوان التجويد';

  @override
  String get settingsTranslationLanguage => 'لغة الترجمة';

  @override
  String get settingsAudio => 'الصوت';

  @override
  String get settingsQari => 'القارئ';

  @override
  String get settingsPlaybackSpeed => 'سرعة التشغيل';

  @override
  String get settingsScoring => 'التقييم';

  @override
  String get settingsDifficulty => 'مستوى الصعوبة';

  @override
  String get settingsApp => 'التطبيق';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsNotifications => 'الإشعارات';

  @override
  String get settingsAbout => 'حول التطبيق';

  @override
  String get settingsVersion => 'الإصدار';

  @override
  String get settingsOpenSource => 'مفتوح المصدر — رخصة MIT';

  @override
  String get settingsCredits => 'مصادر البيانات: quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'الإشارات المرجعية';

  @override
  String get settingsSaveLanguageError => 'تعذّر حفظ اللغة';

  @override
  String get settingsLangArabic => 'العربية';

  @override
  String get settingsLangEnglish => 'الإنجليزية';

  @override
  String get settingsLangFrench => 'الفرنسية';

  @override
  String get settingsLangTurkish => 'التركية';

  @override
  String get settingsLangUrdu => 'الأردية';

  @override
  String get settingsLangBengali => 'البنغالية';

  @override
  String get settingsLangHindi => 'الهندية';

  @override
  String get settingsLangSpanish => 'الإسبانية';

  @override
  String get settingsLangIndonesian => 'الإندونيسية';

  @override
  String get settingsLangUzbek => 'الأوزبكية';

  @override
  String get bookmarksTitle => 'الإشارات المرجعية';

  @override
  String get bookmarksEmpty => 'لا توجد إشارات بعد';

  @override
  String get bookmarksEmptyHint => 'اضغط ⊕ أثناء القراءة لحفظ موضعك';

  @override
  String bookmarksPageLabel(int page) {
    return 'صفحة $page';
  }

  @override
  String get timeJustNow => 'الآن';

  @override
  String timeMinutesAgo(int minutes) {
    return 'منذ $minutes دقيقة';
  }

  @override
  String timeHoursAgo(int hours) {
    return 'منذ $hours ساعة';
  }

  @override
  String get timeYesterday => 'أمس';

  @override
  String timeDaysAgo(int days) {
    return 'منذ $days أيام';
  }

  @override
  String get errorLoadFailed => 'تعذّر التحميل';

  @override
  String get errorRetry => 'إعادة المحاولة';

  @override
  String get errorNoInternet => 'لا يوجد اتصال بالإنترنت';

  @override
  String get onboardingWelcomeTitle => 'أهلاً بك في إتقان';

  @override
  String get onboardingWelcomeSubtitle => 'أتقِن تلاوة القرآن الكريم';

  @override
  String get onboardingLevelTitle => 'ما مستواك؟';

  @override
  String get onboardingLevelBeginner => 'مبتدئ — أتعلم القراءة';

  @override
  String get onboardingLevelIntermediate => 'متوسط — أريد تحسين التجويد';

  @override
  String get onboardingLevelAdvanced => 'متقدم — أريد إتقان التلاوة';

  @override
  String get onboardingGoalTitle => 'كم دقيقة يومياً؟';

  @override
  String get onboardingStartBtn => 'ابدأ بالفاتحة';

  @override
  String get onboardingContinue => 'متابعة';

  @override
  String get wordDetailClose => 'إغلاق';

  @override
  String get wordDetailYouSaid => 'ما قلته';

  @override
  String get wordDetailCorrect => 'الصحيح';

  @override
  String get wordDetailTajweedRule => 'قاعدة التجويد';

  @override
  String get wordDetailPracticeAyah => 'تدرّب على هذه الآية';

  @override
  String get aboutTitle => 'حول التطبيق';

  @override
  String get aboutWhoWeAre => 'من نحن';

  @override
  String get aboutContact => 'تواصل معنا';

  @override
  String get aboutWhatsapp => 'واتساب';

  @override
  String get aboutEmail => 'البريد الإلكتروني';

  @override
  String get adhkarMorning => 'أذكار الصباح';

  @override
  String get adhkarEvening => 'أذكار المساء';

  @override
  String get adhkarSleep => 'أذكار النوم';

  @override
  String get adhkarRepeatCount => 'عدد مرات الترديد';

  @override
  String get duasTitle => 'الأدعية';

  @override
  String get duasCopied => 'تم نسخ الدعاء';

  @override
  String get smartAdhkarTitle => 'الأذكار الذكية';

  @override
  String get aiChatTitle => 'المساعد الذكي';

  @override
  String get aiChatHint => 'اكتب سؤالك هنا...';

  @override
  String get aiChatSend => 'إرسال';

  @override
  String get audioQuranTitle => 'القرآن الصوتي';

  @override
  String get audioQuranSearchHint => 'ابحث عن سورة...';

  @override
  String get audioQuranSearchTooltip => 'بحث';

  @override
  String get loginEmail => 'البريد الإلكتروني';

  @override
  String get loginPassword => 'كلمة المرور';

  @override
  String get loginSignIn => 'تسجيل الدخول';

  @override
  String get loginOr => 'أو';

  @override
  String get registerTitle => 'إنشاء حساب';

  @override
  String get registerFullName => 'الاسم الكامل';

  @override
  String get registerEmail => 'البريد الإلكتروني';

  @override
  String get registerPhone => 'رقم الهاتف';

  @override
  String get registerPassword => 'كلمة المرور';

  @override
  String get registerReferralCode => 'رمز الإحالة';

  @override
  String get registerValidation => 'يرجى ملء جميع الحقول';

  @override
  String get registerGoogleError => 'تعذّر تسجيل الدخول بجوجل';

  @override
  String get registerError => 'تعذّر إنشاء الحساب';

  @override
  String get registerNotifError => 'تعذّر تفعيل الإشعارات';

  @override
  String get prayerTimesTitle => 'مواقيت الصلاة';

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get prayerSunrise => 'الشروق';

  @override
  String get qiblaTitle => 'القبلة';

  @override
  String get qiblaDirection => 'اتجاه القبلة';

  @override
  String get qiblaLoading => 'جارٍ تحديد الاتجاه...';

  @override
  String get qiblaError => 'تعذّر تحديد اتجاه القبلة';

  @override
  String get nearbyMosquesTitle => 'المساجد القريبة';

  @override
  String get nearbyMosquesLoading => 'جارٍ البحث عن المساجد...';

  @override
  String get nearbyMosquesError => 'تعذّر تحميل المساجد';

  @override
  String get nearbyMosquesEmpty => 'لا توجد مساجد قريبة';

  @override
  String get hijriCalendarTitle => 'التقويم الهجري';

  @override
  String get tasbihTitle => 'السبحة';

  @override
  String get tasbihReset => 'إعادة الضبط';

  @override
  String get tasbihResetConfirm => 'هل تريد إعادة ضبط العداد؟';

  @override
  String get tasbihResetYes => 'نعم';

  @override
  String get tasbihResetCancel => 'إلغاء';

  @override
  String get tafsirTitle => 'التفسير';

  @override
  String get tafsirNoSurahs => 'لا توجد سور';

  @override
  String get tafsirNoAyahs => 'لا توجد آيات';

  @override
  String get tafsirRetry => 'إعادة المحاولة';

  @override
  String get zakatTitle => 'حاسبة الزكاة';

  @override
  String get zakatCurrency => 'العملة';

  @override
  String get zakatWaterMethod => 'طريقة حساب الماء';

  @override
  String get zakatRain => 'مطري';

  @override
  String get zakatCost => 'تكلفة';

  @override
  String get waqfTitle => 'الوقف';

  @override
  String get waqfSubtitle => 'تبرع بالوقف';

  @override
  String get waqfStats => 'إحصائيات الوقف';

  @override
  String get sacredPlacesTitle => 'الأماكن المقدسة';

  @override
  String get sacredPlacesComingSoon => 'قريباً...';

  @override
  String get tajweedLessonsTitle => 'دروس التجويد';

  @override
  String get tajweedMushafTooltip => 'فتح المصحف';

  @override
  String get hadithadTitle => 'الأحاديث النبوية';

  @override
  String get loginSessionExpired => 'انتهت جلستك. يرجى تسجيل الدخول مجدداً';

  @override
  String get loginRestoreCredentialsError =>
      'تعذر استعادة بيانات تسجيل الدخول المحفوظة';

  @override
  String get loginEnterEmailPassword =>
      'يرجى إدخال البريد الإلكتروني وكلمة المرور';

  @override
  String loginGoogleFailed(String message) {
    return 'تعذر تسجيل الدخول باستخدام Google: $message';
  }

  @override
  String get loginGoogleSuccess => 'تم تسجيل الدخول باستخدام Google بنجاح';

  @override
  String loginGoogleError(String error) {
    return 'حدث خطأ أثناء تسجيل الدخول باستخدام Google: $error';
  }

  @override
  String get loginNotifDisabled => 'تعذر تفعيل إشعارات الجهاز';

  @override
  String loginNotifError(String error) {
    return 'تعذر تسجيل الجهاز للإشعارات: $error';
  }

  @override
  String get loginSubtitle => 'أتقن تلاوة القرآن الكريم';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get loginRememberMe => 'تذكرني';

  @override
  String get loginCreateAccount => 'إنشاء حساب';

  @override
  String get loginContinueAsGuest => 'المتابعة كضيف';
}
