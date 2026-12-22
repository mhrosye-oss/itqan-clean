// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'المصحف المتكامل';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navQuran => 'القرآن';

  @override
  String get navProgress => 'التقدم';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get homeGreeting => 'السلام عليكم';

  @override
  String get homeSubtitle => 'أهلاً بك في إتقان';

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
  String get settingsTitle => 'الإعدادات';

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
  String get settingsLanguage => 'اللغة';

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

  @override
  String get navPrayer => 'الصلاة';

  @override
  String get navTasbih => 'التسبيح';

  @override
  String get navMore => 'المزيد';

  @override
  String get prayerBannerLive => 'مباشر';

  @override
  String prayerBannerRemaining(String time) {
    return 'متبقي حتى الأذان $time';
  }

  @override
  String get unitSecond => 'ثانية';

  @override
  String get unitMinute => 'دقيقة';

  @override
  String get unitHour => 'ساعات';

  @override
  String get prayerBannerTimetable => 'المواقيت';

  @override
  String get prayerBannerListenAdhan => 'استمع للأذان';

  @override
  String get prayerBannerStopAdhan => 'إيقاف الأذان';

  @override
  String prayerBannerAdhanError(String error) {
    return 'تعذر تشغيل الأذان: $error';
  }

  @override
  String get homeDailySpace => 'مساحتك اليومية';

  @override
  String get homeViewAll => 'عرض الكل';

  @override
  String get homeAllServices => 'جميع الخدمات الإسلامية';

  @override
  String homeServicesCount(int count) {
    return '$count خدمة';
  }

  @override
  String get homeSearchServicesHint => 'ابحث عن خدمة، سورة، أو ذكر...';

  @override
  String get homeNoMatchingServices => 'لا توجد خدمات مطابقة لبحثك';

  @override
  String get homeFooterMotivation => 'خطوة صغيرة كل يوم تصنع أثرًا كبيرًا';

  @override
  String get homeDailyWirdTag => 'ورد اليوم';

  @override
  String get homeSampleSurah => 'سورة الكهف';

  @override
  String get homeSamplePageProgress => 'الصفحة 293 من 604 • الحزب 30';

  @override
  String get homeContinueReadingShort => 'أكمل القراءة';

  @override
  String get homeQuranTeacherTitle => 'معلّم القرآن';

  @override
  String get homeQuranTeacherSub => 'احفظ وسمّع وراجع';

  @override
  String get homeTasbihSubSample => 'سبحان الله 33/100';

  @override
  String get homeAdhkarEveningSub => 'تم إتمام 2 من 5';

  @override
  String get homeDuaOfDay => 'دعاء اليوم';

  @override
  String get homeDuaOfDaySub => 'دعاء تيسير الأمور والفرج';

  @override
  String get homeEveningAdhkarFortress => 'حصنك اليومي والسكينة';

  @override
  String get svcPrayerSub => 'مواقيت الأذان والصلوات';

  @override
  String get svcMushafTitle => 'المصحف الشريف';

  @override
  String get svcMushafSub => 'قراءة وتدبر الآيات';

  @override
  String get svcQiblaSub => 'تحديد القبلة بدقة';

  @override
  String get svcTasbihSub => 'عداد استغفار وتسبيح';

  @override
  String get svcAdhkarTitle => 'الأذكار والأدعية';

  @override
  String get svcAdhkarSub => 'صباح، مساء، وأدعية';

  @override
  String get svcHadithTitle => 'حديث اليوم';

  @override
  String get svcHadithSub => 'أحاديث نبوية شريفة';

  @override
  String get svcZakatSub => 'حساب زكاة المال';

  @override
  String get svcCalendarSub => 'مناسبات وأيام بيض';

  @override
  String get svcPrayerScheduleTitle => 'جدول الصلوات';

  @override
  String get svcPrayerScheduleSub => 'جدول شهري للمواقيت';

  @override
  String get svcNearbyMosquesSub => 'العثور على أقرب مسجد';

  @override
  String get svcFastingTitle => 'الصيام';

  @override
  String get svcFastingSub => 'إمساك وإفطار وتذكير';

  @override
  String get svcHajjTitle => 'الحج والعمرة';

  @override
  String get svcHajjSub => 'خطوات ومناسك';

  @override
  String get svcRuqyahTitle => 'الحصانة والرقية';

  @override
  String get svcRuqyahSub => 'أذكار وأدعية التحصين';

  @override
  String get svcAsmaTitle => 'أسماء الله';

  @override
  String get svcAsmaSub => '99 اسماً وشرحها';

  @override
  String get svcSeerahTitle => 'السيرة النبوية';

  @override
  String get svcSeerahSub => 'محطات السيرة العطرة';

  @override
  String get svcPrayerGuideTitle => 'تعليم الصلاة';

  @override
  String get svcPrayerGuideSub => 'خطوة بخطوة للجميع';

  @override
  String get svcWaqfTitle => 'الصدقة والوقف';

  @override
  String get svcWaqfSub => 'أبواب الخير والعطاء';

  @override
  String get svcAudioSub => 'تلاوات بأصوات القراء';

  @override
  String get svcDuasTitle => 'أدعية مختارة';

  @override
  String get svcDuasSub => 'أدعية مأثورة وشاملة';

  @override
  String get svcSettingsSub => 'تخصيص التطبيق';

  @override
  String get svcScreenshotTitle => 'تصوير الشاشة 📸';

  @override
  String get svcScreenshotSub => 'مشاركة البطاقات والآيات';

  @override
  String get svcAiDocTitle => 'وثيقة المساعد 📄';

  @override
  String get svcAiDocSub => 'دليل وخدمات الذكاء';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String settingsPrayerNotifError(String error) {
    return 'تعذر إعداد تنبيهات الصلاة: $error';
  }

  @override
  String get settingsViewSourceGithub => 'عرض الكود المصدري على GitHub';

  @override
  String get drawerDefaultUser => 'عبد الله';

  @override
  String get drawerDefaultSubtitle => 'المستوى 7 • الساعي • 860 نقطة';

  @override
  String get drawerMainNav => 'الملاحة الرئيسية';

  @override
  String get drawerHomeSub => 'لوحة المتابعة اليومية';

  @override
  String get drawerScreenshotTitle => 'تصوير الشاشة';

  @override
  String get drawerScreenshotSub => 'لقطة كاملة للصفحة 📸';

  @override
  String get drawerCirclesTitle => 'الرفقة الصالحة';

  @override
  String get drawerCirclesSub => 'حلقات العائلة والأصدقاء';

  @override
  String get drawerTasksTitle => 'مهام الرفيق الصالح';

  @override
  String get drawerTasksSub => '4 من 9 مهام منجزة';

  @override
  String get drawerInvitationsTitle => 'دعواتي';

  @override
  String get drawerInvitationsSub => 'ادعُ أحبابك واكسب الأجر';

  @override
  String get drawerFazakkirTitle => 'فَذَكِّر';

  @override
  String get drawerFazakkirSub => 'تذكير شخصي ذكي';

  @override
  String get drawerNearbyMosquesSub => 'تحديد موقع المساجد وأوقات الصلاة';

  @override
  String get drawerPrayerNotifTitle => 'إشعارات مواقيت الصلاة';

  @override
  String get drawerPrayerNotifSub => 'الأذان وتنبيهات الصلوات الخمس';

  @override
  String get drawerSysNotifTitle => 'إشعارات النظام والرسائل';

  @override
  String get drawerSysNotifSub => 'رسائل النظام ومهام الحلقات';

  @override
  String get drawerItqanWorldTitle => 'عالم إتقان';

  @override
  String get drawerItqanWorldSub => 'المهام العشرون • اجمع النقاط';

  @override
  String get drawerProfileRefTitle => 'ملفي وكود الإحالة';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • انسخ وشارك';

  @override
  String get drawerShareCardsTitle => 'بطاقات المشاركة';

  @override
  String get drawerShareCardsSub => 'صور دعوية للمشاركة';

  @override
  String get drawerTopTenTitle => 'العشرة الأوائل';

  @override
  String get drawerTopTenSub => 'لوحة المتصدرين هذا الأسبوع';

  @override
  String get drawerBadgesTitle => 'الأوسمة والإنجازات';

  @override
  String get drawerBadgesSub => '12 وساماً بانتظارك';

  @override
  String get drawerSettingsSub => 'تنبيهات وموقع وثيم';

  @override
  String get drawerLanguageSub => 'العربية • English • 10 لغات';

  @override
  String get drawerAiSub => 'اسأل عن العبادات والفقه';

  @override
  String get drawerHelpDocTitle => 'وثيقة المساعد';

  @override
  String get drawerHelpDocSub => 'دليل التغييرات 📄';

  @override
  String get drawerKidsTitle => 'وضع الأطفال';

  @override
  String get drawerKidsSub => 'قصص وأذكار مبسطة';

  @override
  String get drawerWaqfTitle => 'الصدقة الجارية';

  @override
  String get drawerWaqfSub => 'سقيا وكفالة ووقف';

  @override
  String get drawerContributorsTitle => 'شكراً لمساهمينا';

  @override
  String get drawerContributorsSub => 'صنّاع الخير معنا';

  @override
  String get drawerAboutSub => 'رؤيتنا وإصدار التطبيق';

  @override
  String get drawerAccountSection => 'الحساب';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • مكة المكرمة';
  }

  @override
  String get drawerGuestSub => 'زائر إتقان • انقر للتسجيل';

  @override
  String get drawerLogout => 'تسجيل الخروج';

  @override
  String get drawerLoginHint => 'احفظ وردك وتابع مهامك';

  @override
  String get drawerLogoutHint => 'نراكم على خير';

  @override
  String get drawerFooterVersion => 'إتقان • رفيق الحياة الإسلامية v2.5 🕌';

  @override
  String get svcUmrahTitle => 'العمرة';

  @override
  String get svcUmrahSub => 'مناسك وعدادات وأدعية';

  @override
  String get svcInheritanceTitle => 'المواريث';

  @override
  String get svcInheritanceSub => 'حساب محلي للتركة والورثة';

  @override
  String get smartAdhkarTraveler => 'مسافر';

  @override
  String get smartAdhkarTravelerDesc => 'أدعية وأذكار السفر';

  @override
  String get smartAdhkarSick => 'مريض';

  @override
  String get smartAdhkarSickDesc => 'أدعية الشفاء والمرض';

  @override
  String get smartAdhkarRain => 'ممطر';

  @override
  String get smartAdhkarRainDesc => 'أذكار المطر والرعد';

  @override
  String get smartAdhkarMosque => 'في المسجد';

  @override
  String get smartAdhkarMosqueDesc => 'أدعية دخول وخروج المسجد';

  @override
  String get smartAdhkarHome => 'في المنزل';

  @override
  String get smartAdhkarHomeDesc => 'أذكار الدخول والخروج';

  @override
  String get smartAdhkarSadness => 'حزين أو مهموم';

  @override
  String get smartAdhkarSadnessDesc => 'أدعية تفريج الهم والحزن';

  @override
  String get smartAdhkarHeaderDesc =>
      'اختر حالتك أو مكانك الحالي، وسنعرض لك الأذكار والأدعية المناسبة لك الآن.';

  @override
  String get zakatTabMoney => 'الأموال';

  @override
  String get zakatTabCrops => 'الزروع';

  @override
  String get zakatTabMinerals => 'المعادن';

  @override
  String get zakatTabLivestock => 'الأنعام';

  @override
  String get zakatSelectCurrency => 'اختر العملة (الافتراضي: ريال يمني)';

  @override
  String get waqfYouMakeDiff => 'أنت تصنع فرقاً';

  @override
  String get waqfEveryPage => 'كل صفحة تقرأها، وكل تسبيحة، تُحسب لك كأثر طيب.';

  @override
  String get waqfYourStats => 'إحصائياتك الحقيقية:';

  @override
  String get waqfAyahRead => 'آية مقروءة';

  @override
  String get waqfKhatmahCompleted => 'ختمات تامة';

  @override
  String get waqfTasbihUnit => 'تسبيحة';

  @override
  String get waqfReadAyahBtn => '+ قراءة آية';

  @override
  String get waqfTasbihBtn => '+ تسبيحة';

  @override
  String get waqfFetchError => 'خطأ في جلب البيانات';

  @override
  String get waqfConnectionError => 'خطأ في الاتصال';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'المساجد المكتشفة ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'الأقرب أولاً';
}
