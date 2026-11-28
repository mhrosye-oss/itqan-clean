// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appName => 'اتقان';

  @override
  String get navHome => 'ہوم';

  @override
  String get navQuran => 'قرآن';

  @override
  String get navProgress => 'پیش رفت';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get homeGreeting => 'السلام علیکم';

  @override
  String get homeSubtitle => 'اتقان میں خوش آمدید';

  @override
  String get homeContinueReading => 'پڑھنا جاری رکھیں';

  @override
  String get homeStartReading => 'الفاتحہ سے شروع کریں';

  @override
  String get homeContinueBtn => 'جاری رکھیں →';

  @override
  String get homeStartFromBeginning => 'شروع سے ١';

  @override
  String get homeLastRead => 'آخری پڑھا ہوا';

  @override
  String get homePracticeMode => 'مشق';

  @override
  String get homeReadMode => 'پڑھائی';

  @override
  String get homeListenMode => 'سننا';

  @override
  String get homeProgressMode => 'پیش رفت';

  @override
  String get quranTitle => 'قرآن مجید';

  @override
  String get quranSurahsTab => 'سورتیں';

  @override
  String get quranJuzTab => 'پارے';

  @override
  String get quranSearchHint => 'سورت تلاش کریں...';

  @override
  String quranAyahCount(int count) {
    return '$count آیات';
  }

  @override
  String get quranMakki => 'مکی';

  @override
  String get quranMadani => 'مدنی';

  @override
  String quranJuzLabel(int number) {
    return 'پارہ $number';
  }

  @override
  String get quranReadBtn => 'پڑھیں';

  @override
  String get quranPracticeBtn => 'مشق';

  @override
  String mushafPage(int page) {
    return 'صفحہ $page';
  }

  @override
  String mushafJuz(int number) {
    return 'پارہ $number';
  }

  @override
  String get mushafBookmarkSaved => 'نشانی محفوظ ہوگئی ✓';

  @override
  String get mushafBookmarkRemoved => 'نشانی ہٹا دی گئی';

  @override
  String get mushafJumpToPage => 'صفحے پر جائیں';

  @override
  String get mushafJumpConfirm => 'جائیں';

  @override
  String get mushafJumpCancel => 'منسوخ';

  @override
  String get mushafTranslationToggle => 'ترجمہ';

  @override
  String get mushafTajweedToggle => 'تجوید';

  @override
  String get recitationTitle => 'تلاوت';

  @override
  String get recitationListenFirst => 'پہلے سنیں';

  @override
  String get recitationRecord => 'ریکارڈ';

  @override
  String get recitationStop => 'رکیں';

  @override
  String get recitationRetry => 'دوبارہ کوشش';

  @override
  String get expected_text_label => 'متوقع متن';

  @override
  String get retry_button => 'دوبارہ کوشش';

  @override
  String get save_progress_button => 'پیش رفت محفوظ کریں';

  @override
  String get progress_saved_message => 'پیش رفت محفوظ ہوگئی';

  @override
  String get transcript_label => 'نقل متن';

  @override
  String get recitationNextAyah => 'اگلی آیت →';

  @override
  String get recitationRecording => 'ریکارڈنگ جاری';

  @override
  String get recitationProcessing => 'تجزیہ ہو رہا ہے...';

  @override
  String get recitationNextAyahLabel => 'اگلی آیت';

  @override
  String get recitationLastAyah => 'یہ آخری آیت ہے';

  @override
  String get resultsTitle => 'نتائج';

  @override
  String get resultsOverallScore => 'مجموعی سکور';

  @override
  String get resultsWordAccuracy => 'الفاظ کی درستگی';

  @override
  String get resultsLetterAccuracy => 'حروف کی درستگی';

  @override
  String get resultsTajweed => 'تجوید';

  @override
  String get resultsFluency => 'روانی';

  @override
  String get resultsExcellent => 'بہترین! ما شاء اللہ';

  @override
  String get resultsGood => 'اچھی پیش رفت! جاری رکھیں';

  @override
  String get resultsNeedsWork => 'آئیے مل کر بہتری لائیں';

  @override
  String get resultsMistakeCards => 'غلطیاں';

  @override
  String get resultsHearCorrect => 'صحیح سنیں';

  @override
  String get resultsMyAudio => 'میری ریکارڈنگ';

  @override
  String get progressTitle => 'پیش رفت';

  @override
  String get progressWeeklySummary => 'اس ہفتے';

  @override
  String get progressSessions => 'سیشنز';

  @override
  String get progressMinutes => 'منٹ';

  @override
  String get progressAvgScore => 'اوسط سکور';

  @override
  String progressStreak(int days) {
    return '$days دن کا سلسلہ';
  }

  @override
  String get progressActivity => 'سرگرمی';

  @override
  String get progressSurahsMastery => 'سورتوں میں مہارت';

  @override
  String get progressFocusAreas => 'بہتری کے شعبے';

  @override
  String get progressNoData => 'اپنی پیش رفت دیکھنے کے لیے تلاوت شروع کریں';

  @override
  String get progressTajweedMastery => 'تجوید میں مہارت';

  @override
  String get teacher_home_title => 'سمارٹ قرآن معلم';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get settingsProfile => 'پروفائل';

  @override
  String get settingsName => 'نام';

  @override
  String get settingsLevel => 'تلاوت کی سطح';

  @override
  String get settingsLevelBeginner => 'ابتدائی';

  @override
  String get settingsLevelIntermediate => 'درمیانی';

  @override
  String get settingsLevelAdvanced => 'اعلیٰ';

  @override
  String get settingsDailyGoal => 'روزانہ ہدف';

  @override
  String get settingsQuranDisplay => 'قرآن ڈسپلے';

  @override
  String get settingsScript => 'خط';

  @override
  String get settingsFontSize => 'خط کا سائز';

  @override
  String get settingsTajweedColors => 'تجوید کے رنگ';

  @override
  String get settingsTranslationLanguage => 'ترجمے کی زبان';

  @override
  String get settingsAudio => 'آڈیو';

  @override
  String get settingsQari => 'قاری';

  @override
  String get settingsPlaybackSpeed => 'چلانے کی رفتار';

  @override
  String get settingsScoring => 'نمبردہی';

  @override
  String get settingsDifficulty => 'مشکل کی سطح';

  @override
  String get settingsApp => 'ایپ';

  @override
  String get settingsTheme => 'تھیم';

  @override
  String get settingsLanguage => 'زبان';

  @override
  String get settingsNotifications => 'اطلاعات';

  @override
  String get settingsAbout => 'ایپ کے بارے میں';

  @override
  String get settingsVersion => 'ورژن';

  @override
  String get settingsOpenSource => 'اوپن سورس — MIT لائسنس';

  @override
  String get settingsCredits => 'ڈیٹا: quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'نشانیاں';

  @override
  String get settingsSaveLanguageError => 'زبان محفوظ نہیں ہو سکی';

  @override
  String get settingsLangArabic => 'عربی';

  @override
  String get settingsLangEnglish => 'انگریزی';

  @override
  String get settingsLangFrench => 'فرانسیسی';

  @override
  String get settingsLangTurkish => 'ترکی';

  @override
  String get settingsLangUrdu => 'اردو';

  @override
  String get settingsLangBengali => 'بنگالی';

  @override
  String get settingsLangHindi => 'ہندی';

  @override
  String get settingsLangSpanish => 'ہسپانوی';

  @override
  String get settingsLangIndonesian => 'انڈونیشین';

  @override
  String get settingsLangUzbek => 'ازبک';

  @override
  String get bookmarksTitle => 'نشانیاں';

  @override
  String get bookmarksEmpty => 'ابھی تک کوئی نشانی نہیں';

  @override
  String get bookmarksEmptyHint =>
      'پڑھتے وقت ⊕ دبائیں اپنی جگہ محفوظ کرنے کے لیے';

  @override
  String bookmarksPageLabel(int page) {
    return 'صفحہ $page';
  }

  @override
  String get timeJustNow => 'ابھی';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes منٹ پہلے';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours گھنٹے پہلے';
  }

  @override
  String get timeYesterday => 'کل';

  @override
  String timeDaysAgo(int days) {
    return '$days دن پہلے';
  }

  @override
  String get errorLoadFailed => 'لوڈ نہیں ہو سکا';

  @override
  String get errorRetry => 'دوبارہ کوشش';

  @override
  String get errorNoInternet => 'انٹرنیٹ کنکشن نہیں ہے';

  @override
  String get onboardingWelcomeTitle => 'اتقان میں خوش آمدید';

  @override
  String get onboardingWelcomeSubtitle => 'اپنی تلاوت قرآن کو بہترین بنائیں';

  @override
  String get onboardingLevelTitle => 'آپ کی سطح کیا ہے؟';

  @override
  String get onboardingLevelBeginner => 'ابتدائی — پڑھنا سیکھ رہا ہوں';

  @override
  String get onboardingLevelIntermediate =>
      'درمیانی — تجوید بہتر کرنا چاہتا ہوں';

  @override
  String get onboardingLevelAdvanced => 'اعلیٰ — تلاوت کو مکمل بنانا چاہتا ہوں';

  @override
  String get onboardingGoalTitle => 'روزانہ کتنے منٹ؟';

  @override
  String get onboardingStartBtn => 'الفاتحہ سے شروع کریں';

  @override
  String get onboardingContinue => 'جاری رکھیں';

  @override
  String get wordDetailClose => 'بند کریں';

  @override
  String get wordDetailYouSaid => 'آپ نے کہا';

  @override
  String get wordDetailCorrect => 'صحیح';

  @override
  String get wordDetailTajweedRule => 'تجوید کا قاعدہ';

  @override
  String get wordDetailPracticeAyah => 'اس آیت کی مشق کریں';

  @override
  String get aboutTitle => 'ایپ کے بارے میں';

  @override
  String get aboutWhoWeAre => 'ہمارے بارے میں';

  @override
  String get aboutContact => 'رابطہ';

  @override
  String get aboutWhatsapp => 'واٹس ایپ';

  @override
  String get aboutEmail => 'ای میل';

  @override
  String get adhkarMorning => 'صبح کے اذکار';

  @override
  String get adhkarEvening => 'شام کے اذکار';

  @override
  String get adhkarSleep => 'سونے کے اذکار';

  @override
  String get adhkarRepeatCount => 'تکرار کی تعداد';

  @override
  String get duasTitle => 'دعائیں';

  @override
  String get duasCopied => 'دعا کاپی ہوگئی';

  @override
  String get smartAdhkarTitle => 'سمارٹ اذکار';

  @override
  String get aiChatTitle => 'AI معاون';

  @override
  String get aiChatHint => 'اپنا سوال لکھیں...';

  @override
  String get aiChatSend => 'بھیجیں';

  @override
  String get audioQuranTitle => 'صوتی قرآن';

  @override
  String get audioQuranSearchHint => 'سورت تلاش کریں...';

  @override
  String get audioQuranSearchTooltip => 'تلاش';

  @override
  String get loginEmail => 'ای میل';

  @override
  String get loginPassword => 'پاس ورڈ';

  @override
  String get loginSignIn => 'لاگ ان';

  @override
  String get loginOr => 'یا';

  @override
  String get registerTitle => 'اکاؤنٹ بنائیں';

  @override
  String get registerFullName => 'پورا نام';

  @override
  String get registerEmail => 'ای میل';

  @override
  String get registerPhone => 'فون نمبر';

  @override
  String get registerPassword => 'پاس ورڈ';

  @override
  String get registerReferralCode => 'ریفرل کوڈ';

  @override
  String get registerValidation => 'تمام خانے بھریں';

  @override
  String get registerGoogleError => 'گوگل سے لاگ ان نہیں ہو سکا';

  @override
  String get registerError => 'اکاؤنٹ نہیں بن سکا';

  @override
  String get registerNotifError => 'اطلاعات فعال نہیں ہو سکیں';

  @override
  String get prayerTimesTitle => 'نماز کے اوقات';

  @override
  String get prayerFajr => 'فجر';

  @override
  String get prayerDhuhr => 'ظہر';

  @override
  String get prayerAsr => 'عصر';

  @override
  String get prayerMaghrib => 'مغرب';

  @override
  String get prayerIsha => 'عشاء';

  @override
  String get prayerSunrise => 'طلوع آفتاب';

  @override
  String get qiblaTitle => 'قبلہ';

  @override
  String get qiblaDirection => 'قبلے کی سمت';

  @override
  String get qiblaLoading => 'سمت معلوم ہو رہی ہے...';

  @override
  String get qiblaError => 'قبلے کی سمت معلوم نہیں ہو سکی';

  @override
  String get nearbyMosquesTitle => 'قریبی مساجد';

  @override
  String get nearbyMosquesLoading => 'مساجد تلاش ہو رہی ہیں...';

  @override
  String get nearbyMosquesError => 'مساجد لوڈ نہیں ہو سکیں';

  @override
  String get nearbyMosquesEmpty => 'قریب کوئی مسجد نہیں ملی';

  @override
  String get hijriCalendarTitle => 'ہجری تقویم';

  @override
  String get tasbihTitle => 'تسبیح';

  @override
  String get tasbihReset => 'دوبارہ شروع';

  @override
  String get tasbihResetConfirm => 'کیا آپ شمار صفر کرنا چاہتے ہیں؟';

  @override
  String get tasbihResetYes => 'ہاں';

  @override
  String get tasbihResetCancel => 'منسوخ';

  @override
  String get tafsirTitle => 'تفسیر';

  @override
  String get tafsirNoSurahs => 'کوئی سورت نہیں ملی';

  @override
  String get tafsirNoAyahs => 'کوئی آیت نہیں ملی';

  @override
  String get tafsirRetry => 'دوبارہ کوشش';

  @override
  String get zakatTitle => 'زکوٰۃ کیلکولیٹر';

  @override
  String get zakatCurrency => 'کرنسی';

  @override
  String get zakatWaterMethod => 'آبپاشی کا طریقہ';

  @override
  String get zakatRain => 'بارشی پانی';

  @override
  String get zakatCost => 'خرچ سے';

  @override
  String get waqfTitle => 'وقف';

  @override
  String get waqfSubtitle => 'وقف عطیہ';

  @override
  String get waqfStats => 'وقف کے اعداد و شمار';

  @override
  String get sacredPlacesTitle => 'مقدس مقامات';

  @override
  String get sacredPlacesComingSoon => 'جلد آرہا ہے...';

  @override
  String get tajweedLessonsTitle => 'تجوید کے اسباق';

  @override
  String get tajweedMushafTooltip => 'مصحف کھولیں';

  @override
  String get hadithadTitle => 'احادیث نبوی';

  @override
  String get loginSessionExpired =>
      'آپ کا سیشن ختم ہو گیا۔ دوبارہ لاگ ان کریں۔';

  @override
  String get loginRestoreCredentialsError =>
      'محفوظ لاگ ان معلومات بحال نہیں ہو سکیں۔';

  @override
  String get loginEnterEmailPassword => 'اپنا ای میل اور پاس ورڈ درج کریں۔';

  @override
  String loginGoogleFailed(String message) {
    return 'گوگل سے لاگ ان ناکام: $message';
  }

  @override
  String get loginGoogleSuccess => 'گوگل سے کامیابی سے لاگ ان ہو گیا۔';

  @override
  String loginGoogleError(String error) {
    return 'گوگل سے لاگ ان میں خرابی: $error';
  }

  @override
  String get loginNotifDisabled => 'آلے کی اطلاعات فعال نہیں ہو سکیں۔';

  @override
  String loginNotifError(String error) {
    return 'اس آلے کو اطلاعات کے لیے رجسٹر نہیں کیا جا سکا: $error';
  }

  @override
  String get loginSubtitle => 'اپنی تلاوت قرآن کو بہترین بنائیں';

  @override
  String get loginTitle => 'لاگ ان';

  @override
  String get loginRememberMe => 'مجھے یاد رکھیں';

  @override
  String get loginCreateAccount => 'اکاؤنٹ بنائیں';

  @override
  String get loginContinueAsGuest => 'بطور مہمان جاری رکھیں';

  @override
  String get navPrayer => 'نماز';

  @override
  String get navTasbih => 'تسبیح';

  @override
  String get navMore => 'مزید';

  @override
  String get prayerBannerLive => 'لائیو';

  @override
  String prayerBannerRemaining(String time) {
    return 'اذان میں باقی وقت $time';
  }

  @override
  String get unitSecond => 'سیکنڈ';

  @override
  String get unitMinute => 'منٹ';

  @override
  String get unitHour => 'گھنٹے';

  @override
  String get prayerBannerTimetable => 'اوقات';

  @override
  String get prayerBannerListenAdhan => 'اذان سنیں';

  @override
  String get prayerBannerStopAdhan => 'اذان روکیں';

  @override
  String prayerBannerAdhanError(String error) {
    return 'اذان چلانے میں ناکامی: $error';
  }

  @override
  String get homeDailySpace => 'آپ کی روزانہ کی جگہ';

  @override
  String get homeViewAll => 'سب دیکھیں';

  @override
  String get homeAllServices => 'تمام اسلامی خدمات';

  @override
  String homeServicesCount(int count) {
    return '$count خدمات';
  }

  @override
  String get homeSearchServicesHint => 'خدمت، سورہ یا ذکر تلاش کریں...';

  @override
  String get homeNoMatchingServices => 'آپ کی تلاش سے کوئی خدمت میل نہیں کھاتی';

  @override
  String get homeFooterMotivation => 'ہر روز کا ایک چھوٹا قدم بڑا اثر ڈالتا ہے';

  @override
  String get homeDailyWirdTag => 'آج کا ورد';

  @override
  String get homeSampleSurah => 'سورۃ الکہف';

  @override
  String get homeSamplePageProgress => 'صفحہ 293 از 604 • حزب 30';

  @override
  String get homeContinueReadingShort => 'تلاوت جاری رکھیں';

  @override
  String get homeQuranTeacherTitle => 'معلمِ قرآن';

  @override
  String get homeQuranTeacherSub => 'حفظ کریں، سنائیں اور دہرائیں';

  @override
  String get homeTasbihSubSample => 'سبحان اللہ 33/100';

  @override
  String get homeAdhkarEveningSub => '5 میں سے 2 مکمل';

  @override
  String get homeDuaOfDay => 'آج کی دعا';

  @override
  String get homeDuaOfDaySub => 'آسانی اور کشادگی کی دعا';

  @override
  String get homeEveningAdhkarFortress => 'آپ کا روزانہ کا حصار و سکون';

  @override
  String get svcPrayerSub => 'اذان اور نماز کے اوقات';

  @override
  String get svcMushafTitle => 'مصحفِ شریف';

  @override
  String get svcMushafSub => 'آیات کی تلاوت اور تدبر';

  @override
  String get svcQiblaSub => 'درست قبلہ رخ معلوم کریں';

  @override
  String get svcTasbihSub => 'تسبیح و استغفار کاؤنٹر';

  @override
  String get svcAdhkarTitle => 'اذکار و دعائیں';

  @override
  String get svcAdhkarSub => 'صبح، شام اور دعائیں';

  @override
  String get svcHadithTitle => 'آج کی حدیث';

  @override
  String get svcHadithSub => 'احادیثِ نبوی ﷺ';

  @override
  String get svcZakatSub => 'مال کی زکوٰۃ کا حساب';

  @override
  String get svcCalendarSub => 'مواقع اور ایامِ بیض';

  @override
  String get svcPrayerScheduleTitle => 'نماز کا شیڈول';

  @override
  String get svcPrayerScheduleSub => 'ماہانہ اوقاتِ نماز';

  @override
  String get svcNearbyMosquesSub => 'قریب ترین مسجد تلاش کریں';

  @override
  String get svcFastingTitle => 'روزہ';

  @override
  String get svcFastingSub => 'سحری، افطار اور یاددہانی';

  @override
  String get svcHajjTitle => 'حج و عمرہ';

  @override
  String get svcHajjSub => 'مراحل اور مناسک';

  @override
  String get svcRuqyahTitle => 'حفاظت اور رقیہ';

  @override
  String get svcRuqyahSub => 'حفاظت کے اذکار و دعائیں';

  @override
  String get svcAsmaTitle => 'اسماء الحسنیٰ';

  @override
  String get svcAsmaSub => '99 اسماء اور ان کی شرح';

  @override
  String get svcSeerahTitle => 'سیرتِ نبوی ﷺ';

  @override
  String get svcSeerahSub => 'سیرت کے روشن مراحل';

  @override
  String get svcPrayerGuideTitle => 'نماز سیکھیں';

  @override
  String get svcPrayerGuideSub => 'سب کے لیے مرحلہ وار';

  @override
  String get svcWaqfTitle => 'صدقہ و وقف';

  @override
  String get svcWaqfSub => 'بھلائی اور عطا کے دروازے';

  @override
  String get svcAudioSub => 'قراء کی تلاوتیں';

  @override
  String get svcDuasTitle => 'منتخب دعائیں';

  @override
  String get svcDuasSub => 'ماثور و جامع دعائیں';

  @override
  String get svcSettingsSub => 'ایپ کی ترتیبات';

  @override
  String get svcScreenshotTitle => 'اسکرین شاٹ 📸';

  @override
  String get svcScreenshotSub => 'کارڈز اور آیات شیئر کریں';

  @override
  String get svcAiDocTitle => 'اسسٹنٹ گائیڈ 📄';

  @override
  String get svcAiDocSub => 'مصنوعی ذہانت کی خدمات';

  @override
  String get settingsThemeLight => 'روشن';

  @override
  String settingsPrayerNotifError(String error) {
    return 'نماز کی اطلاعات ترتیب نہیں دی جا سکیں: $error';
  }

  @override
  String get settingsViewSourceGithub => 'GitHub پر سورس کوڈ دیکھیں';

  @override
  String get drawerDefaultUser => 'عبداللہ';

  @override
  String get drawerDefaultSubtitle => 'لیول 7 • ساعی • 860 پوائنٹس';

  @override
  String get drawerMainNav => 'بنیادی نیویگیشن';

  @override
  String get drawerHomeSub => 'روزانہ کا ڈیش بورڈ';

  @override
  String get drawerScreenshotTitle => 'اسکرین شاٹ';

  @override
  String get drawerScreenshotSub => 'مکمل صفحہ کی تصویر 📸';

  @override
  String get drawerCirclesTitle => 'میرے حلقے';

  @override
  String get drawerCirclesSub => 'خاندان اور دوستوں کے حلقے';

  @override
  String get drawerTasksTitle => 'حلقوں میں میرے کام';

  @override
  String get drawerTasksSub => '9 میں سے 4 کام مکمل';

  @override
  String get drawerInvitationsTitle => 'میری دعوتیں';

  @override
  String get drawerInvitationsSub => 'اپنوں کو دعوت دیں اور اجر پائیں';

  @override
  String get drawerFazakkirTitle => 'فذکّر';

  @override
  String get drawerFazakkirSub => 'ذاتی ذہین یاددہانی';

  @override
  String get drawerNearbyMosquesSub => 'مساجد اور نماز کے اوقات دیکھیں';

  @override
  String get drawerPrayerNotifTitle => 'اوقاتِ نماز کی اطلاعات';

  @override
  String get drawerPrayerNotifSub => 'اذان اور پانچ نمازوں کے الرٹس';

  @override
  String get drawerSysNotifTitle => 'سسٹم اور پیغامات کی اطلاعات';

  @override
  String get drawerSysNotifSub => 'سسٹم پیغامات اور حلقوں کے کام';

  @override
  String get drawerItqanWorldTitle => 'عالمِ اتقان';

  @override
  String get drawerItqanWorldSub => '20 مشن • پوائنٹس جمع کریں';

  @override
  String get drawerProfileRefTitle => 'میرا پروفائل اور ریفرل کوڈ';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • کاپی اور شیئر کریں';

  @override
  String get drawerShareCardsTitle => 'شیئر کارڈز';

  @override
  String get drawerShareCardsSub => 'دعوتی تصاویر شیئر کریں';

  @override
  String get drawerTopTenTitle => 'ٹاپ 10 لیڈربورڈ';

  @override
  String get drawerTopTenSub => 'اس ہفتے کا لیڈربورڈ';

  @override
  String get drawerBadgesTitle => 'تمغے اور کامیابیاں';

  @override
  String get drawerBadgesSub => '12 تمغے آپ کے منتظر ہیں';

  @override
  String get drawerSettingsSub => 'اطلاعات، مقام اور تھیم';

  @override
  String get drawerLanguageSub => '10 زبانیں دستیاب ہیں';

  @override
  String get drawerAiSub => 'عبادات اور فقہ کے بارے میں پوچھیں';

  @override
  String get drawerHelpDocTitle => 'اسسٹنٹ دستاویز';

  @override
  String get drawerHelpDocSub => 'رہنمائی دستاویز 📄';

  @override
  String get drawerKidsTitle => 'بچوں کا موڈ';

  @override
  String get drawerKidsSub => 'آسان کہانیاں اور اذکار';

  @override
  String get drawerWaqfTitle => 'صدقہ جاریہ';

  @override
  String get drawerWaqfSub => 'پانی، کفالت اور وقف';

  @override
  String get drawerContributorsTitle => 'ہمارے معاونین کا شکریہ';

  @override
  String get drawerContributorsSub => 'ہمارے ساتھ خیر کے ساتھی';

  @override
  String get drawerAboutSub => 'ہمارا وژن اور ایپ ورژن';

  @override
  String get drawerAccountSection => 'اکاؤنٹ';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • مکہ مکرمہ';
  }

  @override
  String get drawerGuestSub => 'اتقان مہمان • سائن ان کے لیے دبائیں';

  @override
  String get drawerLogout => 'سائن آؤٹ';

  @override
  String get drawerLoginHint => 'اپنا ورد محفوظ کریں اور کام دیکھیں';

  @override
  String get drawerLogoutHint => 'جلد ملتے ہیں';

  @override
  String get drawerFooterVersion => 'اتقان • اسلامی زندگی کا ساتھی v2.5 🕌';

  @override
  String get svcUmrahTitle => 'عمرہ';

  @override
  String get svcUmrahSub => 'مناسک، کاؤنٹرز اور دعائیں';

  @override
  String get svcInheritanceTitle => 'میراث';

  @override
  String get svcInheritanceSub => 'ترکہ اور ورثاء کا حساب';

  @override
  String get smartAdhkarTraveler => 'مسافر';

  @override
  String get smartAdhkarTravelerDesc => 'سفر کے اذکار و دعائیں';

  @override
  String get smartAdhkarSick => 'بیمار';

  @override
  String get smartAdhkarSickDesc => 'شفاء اور بیماری کی دعائیں';

  @override
  String get smartAdhkarRain => 'بارش';

  @override
  String get smartAdhkarRainDesc => 'بارش اور گرج کے اذکار';

  @override
  String get smartAdhkarMosque => 'مسجد میں';

  @override
  String get smartAdhkarMosqueDesc => 'مسجد میں داخلے اور نکلنے کی دعائیں';

  @override
  String get smartAdhkarHome => 'گھر میں';

  @override
  String get smartAdhkarHomeDesc => 'گھر میں داخلے اور نکلنے کے اذکار';

  @override
  String get smartAdhkarSadness => 'غمگین یا پریشان';

  @override
  String get smartAdhkarSadnessDesc => 'غم اور پریشانی دور کرنے کی دعائیں';

  @override
  String get smartAdhkarHeaderDesc =>
      'اپنی موجودہ حالت یا جگہ منتخب کریں، ہم آپ کے لیے مناسب اذکار و دعائیں پیش کریں گے۔';

  @override
  String get zakatTabMoney => 'اموال';

  @override
  String get zakatTabCrops => 'فصلیں';

  @override
  String get zakatTabMinerals => 'معدنیات';

  @override
  String get zakatTabLivestock => 'مویشی';

  @override
  String get zakatSelectCurrency =>
      'کرنسی منتخب کریں (پہلے سے طے شدہ: یمنی ریال)';

  @override
  String get waqfYouMakeDiff => 'آپ فرق ڈال رہے ہیں';

  @override
  String get waqfEveryPage =>
      'ہر صفحہ جو آپ پڑھتے ہیں اور ہر تسبیح، آپ کے لیے جاری نیکی ہے۔';

  @override
  String get waqfYourStats => 'آپ کے حقیقی اعدادوشمار:';

  @override
  String get waqfAyahRead => 'تلاوت شدہ آیات';

  @override
  String get waqfKhatmahCompleted => 'مکمل ختمات';

  @override
  String get waqfTasbihUnit => 'تسبیحات';

  @override
  String get waqfReadAyahBtn => '+ آیت پڑھیں';

  @override
  String get waqfTasbihBtn => '+ تسبیح';

  @override
  String get waqfFetchError => 'ڈیٹا حاصل کرنے میں خرابی';

  @override
  String get waqfConnectionError => 'کنکشن کی خرابی';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'دریافت شدہ مساجد ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'قریب ترین پہلے';
}
