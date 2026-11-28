// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appName => 'ইতকান';

  @override
  String get navHome => 'হোম';

  @override
  String get navQuran => 'কুরআন';

  @override
  String get navProgress => 'অগ্রগতি';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get homeGreeting => 'আসসালামু আলাইকুম';

  @override
  String get homeSubtitle => 'ইতকানে স্বাগতম';

  @override
  String get homeContinueReading => 'পড়া চালিয়ে যান';

  @override
  String get homeStartReading => 'আল-ফাতিহা দিয়ে শুরু করুন';

  @override
  String get homeContinueBtn => 'চালিয়ে যান →';

  @override
  String get homeStartFromBeginning => 'শুরু থেকে ١';

  @override
  String get homeLastRead => 'শেষ পড়া';

  @override
  String get homePracticeMode => 'অনুশীলন';

  @override
  String get homeReadMode => 'পড়া';

  @override
  String get homeListenMode => 'শোনা';

  @override
  String get homeProgressMode => 'অগ্রগতি';

  @override
  String get quranTitle => 'পবিত্র কুরআন';

  @override
  String get quranSurahsTab => 'সূরাসমূহ';

  @override
  String get quranJuzTab => 'পারাসমূহ';

  @override
  String get quranSearchHint => 'সূরা খুঁজুন...';

  @override
  String quranAyahCount(int count) {
    return '$count আয়াত';
  }

  @override
  String get quranMakki => 'মক্কী';

  @override
  String get quranMadani => 'মাদানী';

  @override
  String quranJuzLabel(int number) {
    return 'পারা $number';
  }

  @override
  String get quranReadBtn => 'পড়ুন';

  @override
  String get quranPracticeBtn => 'অনুশীলন';

  @override
  String mushafPage(int page) {
    return 'পৃষ্ঠা $page';
  }

  @override
  String mushafJuz(int number) {
    return 'পারা $number';
  }

  @override
  String get mushafBookmarkSaved => 'বুকমার্ক সংরক্ষিত ✓';

  @override
  String get mushafBookmarkRemoved => 'বুকমার্ক মুছে ফেলা হয়েছে';

  @override
  String get mushafJumpToPage => 'পৃষ্ঠায় যান';

  @override
  String get mushafJumpConfirm => 'যান';

  @override
  String get mushafJumpCancel => 'বাতিল';

  @override
  String get mushafTranslationToggle => 'অনুবাদ';

  @override
  String get mushafTajweedToggle => 'তাজবীদ';

  @override
  String get recitationTitle => 'তিলাওয়াত';

  @override
  String get recitationListenFirst => 'আগে শুনুন';

  @override
  String get recitationRecord => 'রেকর্ড';

  @override
  String get recitationStop => 'থামুন';

  @override
  String get recitationRetry => 'পুনরায় চেষ্টা';

  @override
  String get expected_text_label => 'প্রত্যাশিত পাঠ';

  @override
  String get retry_button => 'পুনরায় চেষ্টা';

  @override
  String get save_progress_button => 'অগ্রগতি সংরক্ষণ';

  @override
  String get progress_saved_message => 'অগ্রগতি সংরক্ষিত';

  @override
  String get transcript_label => 'প্রতিলিপি';

  @override
  String get recitationNextAyah => 'পরবর্তী আয়াত →';

  @override
  String get recitationRecording => 'রেকর্ডিং চলছে';

  @override
  String get recitationProcessing => 'বিশ্লেষণ হচ্ছে...';

  @override
  String get recitationNextAyahLabel => 'পরবর্তী আয়াত';

  @override
  String get recitationLastAyah => 'এটি শেষ আয়াত';

  @override
  String get resultsTitle => 'ফলাফল';

  @override
  String get resultsOverallScore => 'সামগ্রিক স্কোর';

  @override
  String get resultsWordAccuracy => 'শব্দের যথার্থতা';

  @override
  String get resultsLetterAccuracy => 'অক্ষরের যথার্থতা';

  @override
  String get resultsTajweed => 'তাজবীদ';

  @override
  String get resultsFluency => 'সাবলীলতা';

  @override
  String get resultsExcellent => 'চমৎকার! মাশাআল্লাহ';

  @override
  String get resultsGood => 'ভালো অগ্রগতি! চালিয়ে যান';

  @override
  String get resultsNeedsWork => 'আসুন একসাথে উন্নতি করি';

  @override
  String get resultsMistakeCards => 'ভুলসমূহ';

  @override
  String get resultsHearCorrect => 'সঠিক শুনুন';

  @override
  String get resultsMyAudio => 'আমার রেকর্ডিং';

  @override
  String get progressTitle => 'অগ্রগতি';

  @override
  String get progressWeeklySummary => 'এই সপ্তাহ';

  @override
  String get progressSessions => 'সেশন';

  @override
  String get progressMinutes => 'মিনিট';

  @override
  String get progressAvgScore => 'গড় স্কোর';

  @override
  String progressStreak(int days) {
    return '$days দিনের ধারা';
  }

  @override
  String get progressActivity => 'কার্যকলাপ';

  @override
  String get progressSurahsMastery => 'সূরায় দক্ষতা';

  @override
  String get progressFocusAreas => 'উন্নতির ক্ষেত্র';

  @override
  String get progressNoData => 'আপনার অগ্রগতি দেখতে তিলাওয়াত শুরু করুন';

  @override
  String get progressTajweedMastery => 'তাজবীদে দক্ষতা';

  @override
  String get teacher_home_title => 'স্মার্ট কুরআন শিক্ষক';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsProfile => 'প্রোফাইল';

  @override
  String get settingsName => 'নাম';

  @override
  String get settingsLevel => 'তিলাওয়াত স্তর';

  @override
  String get settingsLevelBeginner => 'শিক্ষানবিশ';

  @override
  String get settingsLevelIntermediate => 'মাঝারি';

  @override
  String get settingsLevelAdvanced => 'উন্নত';

  @override
  String get settingsDailyGoal => 'দৈনিক লক্ষ্য';

  @override
  String get settingsQuranDisplay => 'কুরআন প্রদর্শন';

  @override
  String get settingsScript => 'লিপি';

  @override
  String get settingsFontSize => 'ফন্ট আকার';

  @override
  String get settingsTajweedColors => 'তাজবীদ রং';

  @override
  String get settingsTranslationLanguage => 'অনুবাদ ভাষা';

  @override
  String get settingsAudio => 'অডিও';

  @override
  String get settingsQari => 'ক্বারী';

  @override
  String get settingsPlaybackSpeed => 'চালানোর গতি';

  @override
  String get settingsScoring => 'স্কোরিং';

  @override
  String get settingsDifficulty => 'কঠিনতা';

  @override
  String get settingsApp => 'অ্যাপ';

  @override
  String get settingsTheme => 'থিম';

  @override
  String get settingsLanguage => 'ভাষা';

  @override
  String get settingsNotifications => 'বিজ্ঞপ্তি';

  @override
  String get settingsAbout => 'অ্যাপ সম্পর্কে';

  @override
  String get settingsVersion => 'সংস্করণ';

  @override
  String get settingsOpenSource => 'ওপেন সোর্স — MIT লাইসেন্স';

  @override
  String get settingsCredits => 'ডেটা: quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'বুকমার্ক';

  @override
  String get settingsSaveLanguageError => 'ভাষা সংরক্ষণ করা যায়নি';

  @override
  String get settingsLangArabic => 'আরবি';

  @override
  String get settingsLangEnglish => 'ইংরেজি';

  @override
  String get settingsLangFrench => 'ফরাসি';

  @override
  String get settingsLangTurkish => 'তুর্কি';

  @override
  String get settingsLangUrdu => 'উর্দু';

  @override
  String get settingsLangBengali => 'বাংলা';

  @override
  String get settingsLangHindi => 'হিন্দি';

  @override
  String get settingsLangSpanish => 'স্প্যানিশ';

  @override
  String get settingsLangIndonesian => 'ইন্দোনেশীয়';

  @override
  String get settingsLangUzbek => 'উজবেক';

  @override
  String get bookmarksTitle => 'বুকমার্ক';

  @override
  String get bookmarksEmpty => 'এখনও কোনো বুকমার্ক নেই';

  @override
  String get bookmarksEmptyHint =>
      'পড়ার সময় ⊕ ট্যাপ করে আপনার জায়গা সংরক্ষণ করুন';

  @override
  String bookmarksPageLabel(int page) {
    return 'পৃষ্ঠা $page';
  }

  @override
  String get timeJustNow => 'এইমাত্র';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes মিনিট আগে';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours ঘণ্টা আগে';
  }

  @override
  String get timeYesterday => 'গতকাল';

  @override
  String timeDaysAgo(int days) {
    return '$days দিন আগে';
  }

  @override
  String get errorLoadFailed => 'লোড করা যায়নি';

  @override
  String get errorRetry => 'পুনরায় চেষ্টা';

  @override
  String get errorNoInternet => 'ইন্টারনেট সংযোগ নেই';

  @override
  String get onboardingWelcomeTitle => 'ইতকানে স্বাগতম';

  @override
  String get onboardingWelcomeSubtitle => 'আপনার কুরআন তিলাওয়াত নিখুঁত করুন';

  @override
  String get onboardingLevelTitle => 'আপনার স্তর কী?';

  @override
  String get onboardingLevelBeginner => 'শিক্ষানবিশ — পড়া শিখছি';

  @override
  String get onboardingLevelIntermediate => 'মাঝারি — তাজবীদ উন্নত করতে চাই';

  @override
  String get onboardingLevelAdvanced => 'উন্নত — তিলাওয়াত নিখুঁত করতে চাই';

  @override
  String get onboardingGoalTitle => 'প্রতিদিন কত মিনিট?';

  @override
  String get onboardingStartBtn => 'আল-ফাতিহা দিয়ে শুরু করুন';

  @override
  String get onboardingContinue => 'চালিয়ে যান';

  @override
  String get wordDetailClose => 'বন্ধ করুন';

  @override
  String get wordDetailYouSaid => 'আপনি যা বলেছেন';

  @override
  String get wordDetailCorrect => 'সঠিক';

  @override
  String get wordDetailTajweedRule => 'তাজবীদ নিয়ম';

  @override
  String get wordDetailPracticeAyah => 'এই আয়াত অনুশীলন করুন';

  @override
  String get aboutTitle => 'অ্যাপ সম্পর্কে';

  @override
  String get aboutWhoWeAre => 'আমাদের সম্পর্কে';

  @override
  String get aboutContact => 'যোগাযোগ';

  @override
  String get aboutWhatsapp => 'হোয়াটসঅ্যাপ';

  @override
  String get aboutEmail => 'ইমেইল';

  @override
  String get adhkarMorning => 'সকালের আযকার';

  @override
  String get adhkarEvening => 'সন্ধ্যার আযকার';

  @override
  String get adhkarSleep => 'ঘুমানোর আযকার';

  @override
  String get adhkarRepeatCount => 'পুনরাবৃত্তি সংখ্যা';

  @override
  String get duasTitle => 'দোয়াসমূহ';

  @override
  String get duasCopied => 'দোয়া কপি হয়েছে';

  @override
  String get smartAdhkarTitle => 'স্মার্ট আযকার';

  @override
  String get aiChatTitle => 'AI সহায়ক';

  @override
  String get aiChatHint => 'আপনার প্রশ্ন লিখুন...';

  @override
  String get aiChatSend => 'পাঠান';

  @override
  String get audioQuranTitle => 'অডিও কুরআন';

  @override
  String get audioQuranSearchHint => 'সূরা খুঁজুন...';

  @override
  String get audioQuranSearchTooltip => 'খুঁজুন';

  @override
  String get loginEmail => 'ইমেইল';

  @override
  String get loginPassword => 'পাসওয়ার্ড';

  @override
  String get loginSignIn => 'লগ ইন';

  @override
  String get loginOr => 'অথবা';

  @override
  String get registerTitle => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get registerFullName => 'পুরো নাম';

  @override
  String get registerEmail => 'ইমেইল';

  @override
  String get registerPhone => 'ফোন নম্বর';

  @override
  String get registerPassword => 'পাসওয়ার্ড';

  @override
  String get registerReferralCode => 'রেফারেল কোড';

  @override
  String get registerValidation => 'দয়া করে সব ক্ষেত্র পূরণ করুন';

  @override
  String get registerGoogleError => 'Google দিয়ে লগ ইন করা যায়নি';

  @override
  String get registerError => 'অ্যাকাউন্ট তৈরি করা যায়নি';

  @override
  String get registerNotifError => 'বিজ্ঞপ্তি সক্রিয় করা যায়নি';

  @override
  String get prayerTimesTitle => 'নামাজের সময়';

  @override
  String get prayerFajr => 'ফজর';

  @override
  String get prayerDhuhr => 'যোহর';

  @override
  String get prayerAsr => 'আসর';

  @override
  String get prayerMaghrib => 'মাগরিব';

  @override
  String get prayerIsha => 'ইশা';

  @override
  String get prayerSunrise => 'সূর্যোদয়';

  @override
  String get qiblaTitle => 'কিবলা';

  @override
  String get qiblaDirection => 'কিবলার দিক';

  @override
  String get qiblaLoading => 'দিক নির্ধারণ হচ্ছে...';

  @override
  String get qiblaError => 'কিবলার দিক নির্ধারণ করা যায়নি';

  @override
  String get nearbyMosquesTitle => 'কাছের মসজিদ';

  @override
  String get nearbyMosquesLoading => 'মসজিদ খোঁজা হচ্ছে...';

  @override
  String get nearbyMosquesError => 'মসজিদ লোড করা যায়নি';

  @override
  String get nearbyMosquesEmpty => 'কাছে কোনো মসজিদ পাওয়া যায়নি';

  @override
  String get hijriCalendarTitle => 'হিজরি ক্যালেন্ডার';

  @override
  String get tasbihTitle => 'তাসবিহ';

  @override
  String get tasbihReset => 'রিসেট';

  @override
  String get tasbihResetConfirm => 'আপনি কি কাউন্টার রিসেট করতে চান?';

  @override
  String get tasbihResetYes => 'হ্যাঁ';

  @override
  String get tasbihResetCancel => 'বাতিল';

  @override
  String get tafsirTitle => 'তাফসীর';

  @override
  String get tafsirNoSurahs => 'কোনো সূরা পাওয়া যায়নি';

  @override
  String get tafsirNoAyahs => 'কোনো আয়াত পাওয়া যায়নি';

  @override
  String get tafsirRetry => 'পুনরায় চেষ্টা';

  @override
  String get zakatTitle => 'যাকাত ক্যালকুলেটর';

  @override
  String get zakatCurrency => 'মুদ্রা';

  @override
  String get zakatWaterMethod => 'সেচ পদ্ধতি';

  @override
  String get zakatRain => 'বৃষ্টির পানি';

  @override
  String get zakatCost => 'ব্যয়বহুল';

  @override
  String get waqfTitle => 'ওয়াকফ';

  @override
  String get waqfSubtitle => 'ওয়াকফ দান';

  @override
  String get waqfStats => 'ওয়াকফ পরিসংখ্যান';

  @override
  String get sacredPlacesTitle => 'পবিত্র স্থান';

  @override
  String get sacredPlacesComingSoon => 'শীঘ্রই আসছে...';

  @override
  String get tajweedLessonsTitle => 'তাজবীদ পাঠ';

  @override
  String get tajweedMushafTooltip => 'মুসহাফ খুলুন';

  @override
  String get hadithadTitle => 'হাদিস';

  @override
  String get loginSessionExpired =>
      'আপনার সেশন শেষ হয়ে গেছে। দয়া করে পুনরায় লগ ইন করুন।';

  @override
  String get loginRestoreCredentialsError =>
      'সংরক্ষিত লগ ইন তথ্য পুনরুদ্ধার করা যায়নি।';

  @override
  String get loginEnterEmailPassword => 'আপনার ইমেইল এবং পাসওয়ার্ড দিন।';

  @override
  String loginGoogleFailed(String message) {
    return 'Google দিয়ে লগ ইন ব্যর্থ: $message';
  }

  @override
  String get loginGoogleSuccess => 'Google দিয়ে সফলভাবে লগ ইন হয়েছে।';

  @override
  String loginGoogleError(String error) {
    return 'Google দিয়ে লগ ইনে ত্রুটি: $error';
  }

  @override
  String get loginNotifDisabled => 'ডিভাইস বিজ্ঞপ্তি সক্রিয় করা যায়নি।';

  @override
  String loginNotifError(String error) {
    return 'এই ডিভাইসটি বিজ্ঞপ্তির জন্য নিবন্ধন করা যায়নি: $error';
  }

  @override
  String get loginSubtitle => 'আপনার কুরআন তিলাওয়াত নিখুঁত করুন';

  @override
  String get loginTitle => 'লগ ইন';

  @override
  String get loginRememberMe => 'আমাকে মনে রাখুন';

  @override
  String get loginCreateAccount => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get loginContinueAsGuest => 'অতিথি হিসেবে চালিয়ে যান';

  @override
  String get navPrayer => 'নামাজ';

  @override
  String get navTasbih => 'তাসবিহ';

  @override
  String get navMore => 'আরও';

  @override
  String get prayerBannerLive => 'লাইভ';

  @override
  String prayerBannerRemaining(String time) {
    return 'আজানের বাকি সময় $time';
  }

  @override
  String get unitSecond => 'সেকেন্ড';

  @override
  String get unitMinute => 'মিনিট';

  @override
  String get unitHour => 'ঘণ্টা';

  @override
  String get prayerBannerTimetable => 'সময়সূচি';

  @override
  String get prayerBannerListenAdhan => 'আজান শুনুন';

  @override
  String get prayerBannerStopAdhan => 'আজান থামান';

  @override
  String prayerBannerAdhanError(String error) {
    return 'আজান চালানো যায়নি: $error';
  }

  @override
  String get homeDailySpace => 'আপনার দৈনিক স্থান';

  @override
  String get homeViewAll => 'সব দেখুন';

  @override
  String get homeAllServices => 'সকল ইসলামিক সেবা';

  @override
  String homeServicesCount(int count) {
    return '$countটি সেবা';
  }

  @override
  String get homeSearchServicesHint => 'সেবা, সূরা বা জিকির খুঁজুন...';

  @override
  String get homeNoMatchingServices =>
      'আপনার অনুসন্ধানের সাথে মিলে এমন কোনো সেবা নেই';

  @override
  String get homeFooterMotivation => 'প্রতিদিনের ছোট পদক্ষেপ বড় প্রভাব ফেলে';

  @override
  String get homeDailyWirdTag => 'আজকের ওজিফা';

  @override
  String get homeSampleSurah => 'সূরা আল-কাহফ';

  @override
  String get homeSamplePageProgress => 'পৃষ্ঠা ২৯৩ / ৬০৪ • হিজব ৩০';

  @override
  String get homeContinueReadingShort => 'পড়া চালিয়ে যান';

  @override
  String get homeQuranTeacherTitle => 'কোরআন শিক্ষক';

  @override
  String get homeQuranTeacherSub => 'মুখস্থ, তিলাওয়াত ও পুনরাবৃত্তি';

  @override
  String get homeTasbihSubSample => 'সুবহানাল্লাহ ৩৩/১০০';

  @override
  String get homeAdhkarEveningSub => '৫টির মধ্যে ২টি সম্পন্ন';

  @override
  String get homeDuaOfDay => 'আজকের দোয়া';

  @override
  String get homeDuaOfDaySub => 'সহজতা ও মুক্তির দোয়া';

  @override
  String get homeEveningAdhkarFortress => 'আপনার দৈনিক সুরক্ষা ও প্রশান্তি';

  @override
  String get svcPrayerSub => 'আজান ও নামাজের সময়সূচি';

  @override
  String get svcMushafTitle => 'পবিত্র মুসহাফ';

  @override
  String get svcMushafSub => 'আয়াত পাঠ ও চিন্তা';

  @override
  String get svcQiblaSub => 'সঠিক কিবলা নির্ণয়';

  @override
  String get svcTasbihSub => 'তাসবিহ ও ইস্তিগফার গণনা';

  @override
  String get svcAdhkarTitle => 'জিকির ও দোয়া';

  @override
  String get svcAdhkarSub => 'সকাল, সন্ধ্যা ও দোয়া';

  @override
  String get svcHadithTitle => 'আজকের হাদিস';

  @override
  String get svcHadithSub => 'নববী হাদিসসমূহ';

  @override
  String get svcZakatSub => 'সম্পদের যাকাত হিসাব';

  @override
  String get svcCalendarSub => 'ইসলামী দিবস ও আইয়ামে বীজ';

  @override
  String get svcPrayerScheduleTitle => 'নামাজের তালিকা';

  @override
  String get svcPrayerScheduleSub => 'মাসিক নামাজের সময়সূচি';

  @override
  String get svcNearbyMosquesSub => 'নিকটস্থ মসজিদ খুঁজুন';

  @override
  String get svcFastingTitle => 'রোজা';

  @override
  String get svcFastingSub => 'সেহরি, ইফতার ও রিমাইন্ডার';

  @override
  String get svcHajjTitle => 'হজ ও উমরাহ';

  @override
  String get svcHajjSub => 'ধাপ ও নিয়মাবলি';

  @override
  String get svcRuqyahTitle => 'সুরক্ষা ও রুকইয়াহ';

  @override
  String get svcRuqyahSub => 'সুরক্ষার জিকির ও দোয়া';

  @override
  String get svcAsmaTitle => 'আল্লাহর নামসমূহ';

  @override
  String get svcAsmaSub => '৯৯টি নাম ও ব্যাখ্যা';

  @override
  String get svcSeerahTitle => 'সীরাতুন্নবী (সা.)';

  @override
  String get svcSeerahSub => 'সীরাতের গুরুত্বপূর্ণ অধ্যায়';

  @override
  String get svcPrayerGuideTitle => 'নামাজ শিক্ষা';

  @override
  String get svcPrayerGuideSub => 'সবার জন্য ধাপে ধাপে';

  @override
  String get svcWaqfTitle => 'সদকা ও ওয়াকফ';

  @override
  String get svcWaqfSub => 'কল্যাণ ও দানের দ্বার';

  @override
  String get svcAudioSub => 'বিখ্যাত কারীদের তিলাওয়াত';

  @override
  String get svcDuasTitle => 'নির্বাচিত দোয়া';

  @override
  String get svcDuasSub => 'সহিহ ও পূর্ণাঙ্গ দোয়া';

  @override
  String get svcSettingsSub => 'অ্যাপ কাস্টমাইজ করুন';

  @override
  String get svcScreenshotTitle => 'কার্ড শেয়ার 📸';

  @override
  String get svcScreenshotSub => 'কার্ড ও আয়াত শেয়ার করুন';

  @override
  String get svcAiDocTitle => 'সহায়ক গাইড 📄';

  @override
  String get svcAiDocSub => 'এআই গাইড ও সেবা';

  @override
  String get settingsThemeLight => 'হালকা';

  @override
  String settingsPrayerNotifError(String error) {
    return 'নামাজের বিজ্ঞপ্তি সেট করা যায়নি: $error';
  }

  @override
  String get settingsViewSourceGithub => 'GitHub-এ সোর্স কোড দেখুন';

  @override
  String get drawerDefaultUser => 'আবদুল্লাহ';

  @override
  String get drawerDefaultSubtitle => 'লেভেল ৭ • অন্বেষী • ৮৬০ পয়েন্ট';

  @override
  String get drawerMainNav => 'প্রধান নেভিগেশন';

  @override
  String get drawerHomeSub => 'দৈনিক ড্যাশবোর্ড';

  @override
  String get drawerScreenshotTitle => 'স্ক্রিনশট';

  @override
  String get drawerScreenshotSub => 'পূর্ণ পৃষ্ঠার স্ন্যাপশট 📸';

  @override
  String get drawerCirclesTitle => 'আমার সার্কেল';

  @override
  String get drawerCirclesSub => 'পরিবার ও বন্ধুদের সার্কেল';

  @override
  String get drawerTasksTitle => 'সার্কেলে আমার কাজ';

  @override
  String get drawerTasksSub => '৯টির মধ্যে ৪টি কাজ সম্পন্ন';

  @override
  String get drawerInvitationsTitle => 'আমার আমন্ত্রণসমূহ';

  @override
  String get drawerInvitationsSub => 'প্রিয়জনদের আমন্ত্রণ জানান';

  @override
  String get drawerFazakkirTitle => 'ফাজাক্কির';

  @override
  String get drawerFazakkirSub => 'স্মার্ট ব্যক্তিগত রিমাইন্ডার';

  @override
  String get drawerNearbyMosquesSub => 'মসজিদ ও নামাজের সময় খুঁজুন';

  @override
  String get drawerPrayerNotifTitle => 'নামাজের সময় বিজ্ঞপ্তি';

  @override
  String get drawerPrayerNotifSub => 'আজান ও ৫ ওয়াক্ত নামাজের অ্যালার্ট';

  @override
  String get drawerSysNotifTitle => 'সিস্টেম ও বার্তা বিজ্ঞপ্তি';

  @override
  String get drawerSysNotifSub => 'সিস্টেম বার্তা ও সার্কেল কাজ';

  @override
  String get drawerItqanWorldTitle => 'ইতকান বিশ্ব';

  @override
  String get drawerItqanWorldSub => '২০টি মিশন • পয়েন্ট সংগ্রহ করুন';

  @override
  String get drawerProfileRefTitle => 'আমার প্রোফাইল ও রেফারেল কোড';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • কপি ও শেয়ার করুন';

  @override
  String get drawerShareCardsTitle => 'শেয়ার কার্ড';

  @override
  String get drawerShareCardsSub => 'শেয়ার করার জন্য দাওয়াহ ছবি';

  @override
  String get drawerTopTenTitle => 'শীর্ষ ১০ লিডারবোর্ড';

  @override
  String get drawerTopTenSub => 'এই সপ্তাহের লিডারবোর্ড';

  @override
  String get drawerBadgesTitle => 'ব্যাজ ও অর্জনসমূহ';

  @override
  String get drawerBadgesSub => '১২টি ব্যাজ আপনার অপেক্ষায়';

  @override
  String get drawerSettingsSub => 'বিজ্ঞপ্তি, অবস্থান ও থিম';

  @override
  String get drawerLanguageSub => '১০টি ভাষা সমর্থিত';

  @override
  String get drawerAiSub => 'ইবাদত ও ফিকহ সম্পর্কে জিজ্ঞাসা করুন';

  @override
  String get drawerHelpDocTitle => 'সহায়ক নথি';

  @override
  String get drawerHelpDocSub => 'পরিবর্তন নির্দেশিকা 📄';

  @override
  String get drawerKidsTitle => 'শিশু মোড';

  @override
  String get drawerKidsSub => 'সহজ গল্প ও জিকির';

  @override
  String get drawerWaqfTitle => 'সদকায়ে জারিয়া';

  @override
  String get drawerWaqfSub => 'পানি, কাফালাহ ও ওয়াকফ';

  @override
  String get drawerContributorsTitle => 'অবদানকারীদের ধন্যবাদ';

  @override
  String get drawerContributorsSub => 'আমাদের সাথে কল্যাণের নির্মাতা';

  @override
  String get drawerAboutSub => 'আমাদের লক্ষ্য ও সংস্করণ';

  @override
  String get drawerAccountSection => 'অ্যাকাউন্ট';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • মক্কা';
  }

  @override
  String get drawerGuestSub => 'ইতকান অতিথি • সাইন ইন করতে ট্যাপ করুন';

  @override
  String get drawerLogout => 'সাইন আউট';

  @override
  String get drawerLoginHint => 'আপনার ওজিফা সংরক্ষণ করুন';

  @override
  String get drawerLogoutHint => 'শীঘ্রই দেখা হবে';

  @override
  String get drawerFooterVersion => 'ইতকান • ইসলামিক জীবনসঙ্গী v2.5 🕌';

  @override
  String get svcUmrahTitle => 'উমরাহ';

  @override
  String get svcUmrahSub => 'নিয়ম, কাউন্টার ও দোয়া';

  @override
  String get svcInheritanceTitle => 'উত্তরাধিকার';

  @override
  String get svcInheritanceSub => 'সম্পত্তি ও উত্তরাধিকারী গণনা';

  @override
  String get smartAdhkarTraveler => 'মুসাফির';

  @override
  String get smartAdhkarTravelerDesc => 'সফরের দোয়া ও জিকির';

  @override
  String get smartAdhkarSick => 'অসুস্থ';

  @override
  String get smartAdhkarSickDesc => 'আরোগ্য ও অসুস্থতার দোয়া';

  @override
  String get smartAdhkarRain => 'বৃষ্টি';

  @override
  String get smartAdhkarRainDesc => 'বৃষ্টি ও বজ্রপাতের জিকির';

  @override
  String get smartAdhkarMosque => 'মসজিদে';

  @override
  String get smartAdhkarMosqueDesc => 'মসজিদে প্রবেশ ও বের হওয়ার দোয়া';

  @override
  String get smartAdhkarHome => 'বাড়িতে';

  @override
  String get smartAdhkarHomeDesc => 'ঘরে প্রবেশ ও বের হওয়ার জিকির';

  @override
  String get smartAdhkarSadness => 'দুঃখিত বা চিন্তিত';

  @override
  String get smartAdhkarSadnessDesc => 'দুশ্চিন্তা ও দুঃখ দূর করার দোয়া';

  @override
  String get smartAdhkarHeaderDesc =>
      'আপনার বর্তমান অবস্থা বা অবস্থান নির্বাচন করুন, আমরা প্রাসঙ্গিক জিকির ও দোয়া প্রদর্শন করব।';

  @override
  String get zakatTabMoney => 'অর্থসম্পদ';

  @override
  String get zakatTabCrops => 'শস্য';

  @override
  String get zakatTabMinerals => 'খনিজ';

  @override
  String get zakatTabLivestock => 'গবাদি পশু';

  @override
  String get zakatSelectCurrency =>
      'মুদ্রা নির্বাচন করুন (ডিফল্ট: ইয়েমেনি রিয়াল)';

  @override
  String get waqfYouMakeDiff => 'আপনি পার্থক্য তৈরি করছেন';

  @override
  String get waqfEveryPage =>
      'আপনার পড়া প্রতিটি পৃষ্ঠা ও তাসবিহ উত্তম প্রতিদান হিসেবে গণ্য।';

  @override
  String get waqfYourStats => 'আপনার প্রকৃত পরিসংখ্যান:';

  @override
  String get waqfAyahRead => 'পঠিত আয়াত';

  @override
  String get waqfKhatmahCompleted => 'সম্পূর্ণ খতম';

  @override
  String get waqfTasbihUnit => 'তাসবিহ';

  @override
  String get waqfReadAyahBtn => '+ আয়াত পড়ুন';

  @override
  String get waqfTasbihBtn => '+ তাসবিহ';

  @override
  String get waqfFetchError => 'তথ্য আনতে ত্রুটি';

  @override
  String get waqfConnectionError => 'সংযোগ ত্রুটি';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'চিহ্নিত মসজিদ ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'কাছেরটি আগে';
}
