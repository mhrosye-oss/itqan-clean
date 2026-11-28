// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'इतक़ान';

  @override
  String get navHome => 'होम';

  @override
  String get navQuran => 'क़ुरआन';

  @override
  String get navProgress => 'प्रगति';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get homeGreeting => 'अस्सलामु अलैकुम';

  @override
  String get homeSubtitle => 'इतक़ान में आपका स्वागत है';

  @override
  String get homeContinueReading => 'पढ़ना जारी रखें';

  @override
  String get homeStartReading => 'अल-फ़ातिहा से शुरू करें';

  @override
  String get homeContinueBtn => 'जारी रखें →';

  @override
  String get homeStartFromBeginning => 'शुरू से ١';

  @override
  String get homeLastRead => 'आख़िरी पढ़ा';

  @override
  String get homePracticeMode => 'अभ्यास';

  @override
  String get homeReadMode => 'पढ़ना';

  @override
  String get homeListenMode => 'सुनना';

  @override
  String get homeProgressMode => 'प्रगति';

  @override
  String get quranTitle => 'पवित्र क़ुरआन';

  @override
  String get quranSurahsTab => 'सूरतें';

  @override
  String get quranJuzTab => 'पारे';

  @override
  String get quranSearchHint => 'सूरत खोजें...';

  @override
  String quranAyahCount(int count) {
    return '$count आयतें';
  }

  @override
  String get quranMakki => 'मक्की';

  @override
  String get quranMadani => 'मदनी';

  @override
  String quranJuzLabel(int number) {
    return 'पारा $number';
  }

  @override
  String get quranReadBtn => 'पढ़ें';

  @override
  String get quranPracticeBtn => 'अभ्यास';

  @override
  String mushafPage(int page) {
    return 'पृष्ठ $page';
  }

  @override
  String mushafJuz(int number) {
    return 'पारा $number';
  }

  @override
  String get mushafBookmarkSaved => 'बुकमार्क सहेजा गया ✓';

  @override
  String get mushafBookmarkRemoved => 'बुकमार्क हटाया गया';

  @override
  String get mushafJumpToPage => 'पृष्ठ पर जाएं';

  @override
  String get mushafJumpConfirm => 'जाएं';

  @override
  String get mushafJumpCancel => 'रद्द करें';

  @override
  String get mushafTranslationToggle => 'अनुवाद';

  @override
  String get mushafTajweedToggle => 'तजवीद';

  @override
  String get recitationTitle => 'तिलावत';

  @override
  String get recitationListenFirst => 'पहले सुनें';

  @override
  String get recitationRecord => 'रिकॉर्ड';

  @override
  String get recitationStop => 'रुकें';

  @override
  String get recitationRetry => 'पुनः प्रयास';

  @override
  String get expected_text_label => 'अपेक्षित पाठ';

  @override
  String get retry_button => 'पुनः प्रयास';

  @override
  String get save_progress_button => 'प्रगति सहेजें';

  @override
  String get progress_saved_message => 'प्रगति सहेजी गई';

  @override
  String get transcript_label => 'प्रतिलेखन';

  @override
  String get recitationNextAyah => 'अगली आयत →';

  @override
  String get recitationRecording => 'रिकॉर्डिंग जारी';

  @override
  String get recitationProcessing => 'विश्लेषण हो रहा है...';

  @override
  String get recitationNextAyahLabel => 'अगली आयत';

  @override
  String get recitationLastAyah => 'यह आख़िरी आयत है';

  @override
  String get resultsTitle => 'परिणाम';

  @override
  String get resultsOverallScore => 'कुल स्कोर';

  @override
  String get resultsWordAccuracy => 'शब्दों की सटीकता';

  @override
  String get resultsLetterAccuracy => 'अक्षरों की सटीकता';

  @override
  String get resultsTajweed => 'तजवीद';

  @override
  String get resultsFluency => 'प्रवाह';

  @override
  String get resultsExcellent => 'उत्कृष्ट! माशाअल्लाह';

  @override
  String get resultsGood => 'अच्छी प्रगति! जारी रखें';

  @override
  String get resultsNeedsWork => 'आइए साथ मिलकर सुधार करें';

  @override
  String get resultsMistakeCards => 'गलतियाँ';

  @override
  String get resultsHearCorrect => 'सही सुनें';

  @override
  String get resultsMyAudio => 'मेरी रिकॉर्डिंग';

  @override
  String get progressTitle => 'प्रगति';

  @override
  String get progressWeeklySummary => 'इस सप्ताह';

  @override
  String get progressSessions => 'सत्र';

  @override
  String get progressMinutes => 'मिनट';

  @override
  String get progressAvgScore => 'औसत स्कोर';

  @override
  String progressStreak(int days) {
    return '$days दिन की श्रृंखला';
  }

  @override
  String get progressActivity => 'गतिविधि';

  @override
  String get progressSurahsMastery => 'सूरतों में दक्षता';

  @override
  String get progressFocusAreas => 'सुधार के क्षेत्र';

  @override
  String get progressNoData => 'अपनी प्रगति देखने के लिए तिलावत शुरू करें';

  @override
  String get progressTajweedMastery => 'तजवीद में दक्षता';

  @override
  String get teacher_home_title => 'स्मार्ट क़ुरआन शिक्षक';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get settingsProfile => 'प्रोफ़ाइल';

  @override
  String get settingsName => 'नाम';

  @override
  String get settingsLevel => 'तिलावत स्तर';

  @override
  String get settingsLevelBeginner => 'शुरुआती';

  @override
  String get settingsLevelIntermediate => 'मध्यवर्ती';

  @override
  String get settingsLevelAdvanced => 'उन्नत';

  @override
  String get settingsDailyGoal => 'दैनिक लक्ष्य';

  @override
  String get settingsQuranDisplay => 'क़ुरआन प्रदर्शन';

  @override
  String get settingsScript => 'लिपि';

  @override
  String get settingsFontSize => 'फ़ॉन्ट आकार';

  @override
  String get settingsTajweedColors => 'तजवीद रंग';

  @override
  String get settingsTranslationLanguage => 'अनुवाद भाषा';

  @override
  String get settingsAudio => 'ऑडियो';

  @override
  String get settingsQari => 'क़ारी';

  @override
  String get settingsPlaybackSpeed => 'चलाने की गति';

  @override
  String get settingsScoring => 'अंकन';

  @override
  String get settingsDifficulty => 'कठिनाई';

  @override
  String get settingsApp => 'ऐप';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get settingsNotifications => 'सूचनाएं';

  @override
  String get settingsAbout => 'ऐप के बारे में';

  @override
  String get settingsVersion => 'संस्करण';

  @override
  String get settingsOpenSource => 'ओपन सोर्स — MIT लाइसेंस';

  @override
  String get settingsCredits => 'डेटा: quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'बुकमार्क';

  @override
  String get settingsSaveLanguageError => 'भाषा सहेजी नहीं जा सकी';

  @override
  String get settingsLangArabic => 'अरबी';

  @override
  String get settingsLangEnglish => 'अंग्रेज़ी';

  @override
  String get settingsLangFrench => 'फ़्रेंच';

  @override
  String get settingsLangTurkish => 'तुर्की';

  @override
  String get settingsLangUrdu => 'उर्दू';

  @override
  String get settingsLangBengali => 'बंगाली';

  @override
  String get settingsLangHindi => 'हिंदी';

  @override
  String get settingsLangSpanish => 'स्पैनिश';

  @override
  String get settingsLangIndonesian => 'इंडोनेशियाई';

  @override
  String get settingsLangUzbek => 'उज़्बेक';

  @override
  String get bookmarksTitle => 'बुकमार्क';

  @override
  String get bookmarksEmpty => 'अभी तक कोई बुकमार्क नहीं';

  @override
  String get bookmarksEmptyHint => 'पढ़ते समय ⊕ दबाकर अपनी जगह सहेजें';

  @override
  String bookmarksPageLabel(int page) {
    return 'पृष्ठ $page';
  }

  @override
  String get timeJustNow => 'अभी';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes मिनट पहले';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours घंटे पहले';
  }

  @override
  String get timeYesterday => 'कल';

  @override
  String timeDaysAgo(int days) {
    return '$days दिन पहले';
  }

  @override
  String get errorLoadFailed => 'लोड नहीं हो सका';

  @override
  String get errorRetry => 'पुनः प्रयास';

  @override
  String get errorNoInternet => 'इंटरनेट कनेक्शन नहीं है';

  @override
  String get onboardingWelcomeTitle => 'इतक़ान में आपका स्वागत है';

  @override
  String get onboardingWelcomeSubtitle => 'अपनी क़ुरआन तिलावत को परिपूर्ण करें';

  @override
  String get onboardingLevelTitle => 'आपका स्तर क्या है?';

  @override
  String get onboardingLevelBeginner => 'शुरुआती — पढ़ना सीख रहा हूं';

  @override
  String get onboardingLevelIntermediate =>
      'मध्यवर्ती — तजवीद सुधारना चाहता हूं';

  @override
  String get onboardingLevelAdvanced =>
      'उन्नत — तिलावत को परिपूर्ण करना चाहता हूं';

  @override
  String get onboardingGoalTitle => 'प्रतिदिन कितने मिनट?';

  @override
  String get onboardingStartBtn => 'अल-फ़ातिहा से शुरू करें';

  @override
  String get onboardingContinue => 'जारी रखें';

  @override
  String get wordDetailClose => 'बंद करें';

  @override
  String get wordDetailYouSaid => 'आपने कहा';

  @override
  String get wordDetailCorrect => 'सही';

  @override
  String get wordDetailTajweedRule => 'तजवीद का नियम';

  @override
  String get wordDetailPracticeAyah => 'इस आयत का अभ्यास करें';

  @override
  String get aboutTitle => 'ऐप के बारे में';

  @override
  String get aboutWhoWeAre => 'हमारे बारे में';

  @override
  String get aboutContact => 'संपर्क';

  @override
  String get aboutWhatsapp => 'व्हाट्सएप';

  @override
  String get aboutEmail => 'ईमेल';

  @override
  String get adhkarMorning => 'सुबह के अज़्कार';

  @override
  String get adhkarEvening => 'शाम के अज़्कार';

  @override
  String get adhkarSleep => 'सोने के अज़्कार';

  @override
  String get adhkarRepeatCount => 'दोहराने की संख्या';

  @override
  String get duasTitle => 'दुआएं';

  @override
  String get duasCopied => 'दुआ कॉपी हो गई';

  @override
  String get smartAdhkarTitle => 'स्मार्ट अज़्कार';

  @override
  String get aiChatTitle => 'AI सहायक';

  @override
  String get aiChatHint => 'अपना सवाल लिखें...';

  @override
  String get aiChatSend => 'भेजें';

  @override
  String get audioQuranTitle => 'ऑडियो क़ुरआन';

  @override
  String get audioQuranSearchHint => 'सूरत खोजें...';

  @override
  String get audioQuranSearchTooltip => 'खोजें';

  @override
  String get loginEmail => 'ईमेल';

  @override
  String get loginPassword => 'पासवर्ड';

  @override
  String get loginSignIn => 'लॉग इन';

  @override
  String get loginOr => 'या';

  @override
  String get registerTitle => 'खाता बनाएं';

  @override
  String get registerFullName => 'पूरा नाम';

  @override
  String get registerEmail => 'ईमेल';

  @override
  String get registerPhone => 'फ़ोन नंबर';

  @override
  String get registerPassword => 'पासवर्ड';

  @override
  String get registerReferralCode => 'रेफरल कोड';

  @override
  String get registerValidation => 'कृपया सभी फ़ील्ड भरें';

  @override
  String get registerGoogleError => 'Google से लॉग इन नहीं हो सका';

  @override
  String get registerError => 'खाता नहीं बन सका';

  @override
  String get registerNotifError => 'सूचनाएं सक्रिय नहीं हो सकीं';

  @override
  String get prayerTimesTitle => 'नमाज़ के समय';

  @override
  String get prayerFajr => 'फ़ज्र';

  @override
  String get prayerDhuhr => 'ज़ुहर';

  @override
  String get prayerAsr => 'अस्र';

  @override
  String get prayerMaghrib => 'मग़रिब';

  @override
  String get prayerIsha => 'इशा';

  @override
  String get prayerSunrise => 'सूर्योदय';

  @override
  String get qiblaTitle => 'क़िबला';

  @override
  String get qiblaDirection => 'क़िबला की दिशा';

  @override
  String get qiblaLoading => 'दिशा निर्धारित हो रही है...';

  @override
  String get qiblaError => 'क़िबला की दिशा निर्धारित नहीं हो सकी';

  @override
  String get nearbyMosquesTitle => 'नज़दीकी मस्जिदें';

  @override
  String get nearbyMosquesLoading => 'मस्जिदें खोजी जा रही हैं...';

  @override
  String get nearbyMosquesError => 'मस्जिदें लोड नहीं हो सकीं';

  @override
  String get nearbyMosquesEmpty => 'नज़दीक कोई मस्जिद नहीं मिली';

  @override
  String get hijriCalendarTitle => 'हिजरी कैलेंडर';

  @override
  String get tasbihTitle => 'तस्बीह';

  @override
  String get tasbihReset => 'रीसेट';

  @override
  String get tasbihResetConfirm => 'क्या आप काउंटर रीसेट करना चाहते हैं?';

  @override
  String get tasbihResetYes => 'हाँ';

  @override
  String get tasbihResetCancel => 'रद्द करें';

  @override
  String get tafsirTitle => 'तफ़सीर';

  @override
  String get tafsirNoSurahs => 'कोई सूरत उपलब्ध नहीं';

  @override
  String get tafsirNoAyahs => 'कोई आयत उपलब्ध नहीं';

  @override
  String get tafsirRetry => 'पुनः प्रयास';

  @override
  String get zakatTitle => 'ज़कात कैलकुलेटर';

  @override
  String get zakatCurrency => 'मुद्रा';

  @override
  String get zakatWaterMethod => 'सिंचाई का तरीक़ा';

  @override
  String get zakatRain => 'बारिश का पानी';

  @override
  String get zakatCost => 'ख़र्चीला';

  @override
  String get waqfTitle => 'वक्फ़';

  @override
  String get waqfSubtitle => 'वक्फ़ दान';

  @override
  String get waqfStats => 'वक्फ़ आंकड़े';

  @override
  String get sacredPlacesTitle => 'पवित्र स्थान';

  @override
  String get sacredPlacesComingSoon => 'जल्द आ रहा है...';

  @override
  String get tajweedLessonsTitle => 'तजवीद के पाठ';

  @override
  String get tajweedMushafTooltip => 'मुसहफ़ खोलें';

  @override
  String get hadithadTitle => 'हदीस';

  @override
  String get loginSessionExpired =>
      'आपका सत्र समाप्त हो गया। कृपया पुनः लॉग इन करें।';

  @override
  String get loginRestoreCredentialsError =>
      'सहेजी गई लॉग इन जानकारी पुनर्स्थापित नहीं हो सकी।';

  @override
  String get loginEnterEmailPassword => 'अपना ईमेल और पासवर्ड दर्ज करें।';

  @override
  String loginGoogleFailed(String message) {
    return 'Google से लॉग इन विफल: $message';
  }

  @override
  String get loginGoogleSuccess => 'Google से सफलतापूर्वक लॉग इन हुआ।';

  @override
  String loginGoogleError(String error) {
    return 'Google से लॉग इन में त्रुटि: $error';
  }

  @override
  String get loginNotifDisabled => 'डिवाइस सूचनाएं सक्रिय नहीं हो सकीं।';

  @override
  String loginNotifError(String error) {
    return 'इस डिवाइस को सूचनाओं के लिए पंजीकृत नहीं किया जा सका: $error';
  }

  @override
  String get loginSubtitle => 'अपनी क़ुरआन तिलावत को परिपूर्ण करें';

  @override
  String get loginTitle => 'लॉग इन';

  @override
  String get loginRememberMe => 'मुझे याद रखें';

  @override
  String get loginCreateAccount => 'खाता बनाएं';

  @override
  String get loginContinueAsGuest => 'अतिथि के रूप में जारी रखें';

  @override
  String get navPrayer => 'नमाज़';

  @override
  String get navTasbih => 'तस्बीह';

  @override
  String get navMore => 'अधिक';

  @override
  String get prayerBannerLive => 'लाइव';

  @override
  String prayerBannerRemaining(String time) {
    return 'अज़ान में शेष समय $time';
  }

  @override
  String get unitSecond => 'सेकंड';

  @override
  String get unitMinute => 'मिनट';

  @override
  String get unitHour => 'घंटे';

  @override
  String get prayerBannerTimetable => 'समय';

  @override
  String get prayerBannerListenAdhan => 'अज़ान सुनें';

  @override
  String get prayerBannerStopAdhan => 'अज़ान रोकें';

  @override
  String prayerBannerAdhanError(String error) {
    return 'अज़ान नहीं चल सकी: $error';
  }

  @override
  String get homeDailySpace => 'आपका दैनिक स्थान';

  @override
  String get homeViewAll => 'सभी देखें';

  @override
  String get homeAllServices => 'सभी इस्लामी सेवाएं';

  @override
  String homeServicesCount(int count) {
    return '$count सेवाएं';
  }

  @override
  String get homeSearchServicesHint => 'सेवा, सूरा या ज़िक्र खोजें...';

  @override
  String get homeNoMatchingServices =>
      'आपकी खोज से मेल खाने वाली कोई सेवा नहीं है';

  @override
  String get homeFooterMotivation => 'हर दिन एक छोटा कदम बड़ा असर डालता है';

  @override
  String get homeDailyWirdTag => 'आज का विर्द';

  @override
  String get homeSampleSurah => 'सूरा अल-कहफ़';

  @override
  String get homeSamplePageProgress => 'पृष्ठ 293 / 604 • हिज़्ब 30';

  @override
  String get homeContinueReadingShort => 'पढ़ना जारी रखें';

  @override
  String get homeQuranTeacherTitle => 'क़ुरआन शिक्षक';

  @override
  String get homeQuranTeacherSub => 'याद करें, सुनाएं और दोहराएं';

  @override
  String get homeTasbihSubSample => 'सुबहानल्लाह 33/100';

  @override
  String get homeAdhkarEveningSub => '5 में से 2 पूर्ण';

  @override
  String get homeDuaOfDay => 'आज की दुआ';

  @override
  String get homeDuaOfDaySub => 'आसानी और राहत की दुआ';

  @override
  String get homeEveningAdhkarFortress => 'आपका दैनिक कवच और शांति';

  @override
  String get svcPrayerSub => 'अज़ान और नमाज़ के समय';

  @override
  String get svcMushafTitle => 'मुसहफ़ शरीफ़';

  @override
  String get svcMushafSub => 'आयतें पढ़ें और चिंतन करें';

  @override
  String get svcQiblaSub => 'सटीक क़िबला दिशा';

  @override
  String get svcTasbihSub => 'तस्बीह और इस्तिग़फ़ार काउंटर';

  @override
  String get svcAdhkarTitle => 'अज़्कार और दुआएं';

  @override
  String get svcAdhkarSub => 'सुबह, शाम और दुआएं';

  @override
  String get svcHadithTitle => 'आज की हदीस';

  @override
  String get svcHadithSub => 'नबवी हदीसें';

  @override
  String get svcZakatSub => 'धन की ज़कात की गणना';

  @override
  String get svcCalendarSub => 'अवसर और अय्याम-ए-बीज़';

  @override
  String get svcPrayerScheduleTitle => 'नमाज़ सारणी';

  @override
  String get svcPrayerScheduleSub => 'मासिक नमाज़ समय';

  @override
  String get svcNearbyMosquesSub => 'निकटतम मस्जिद खोजें';

  @override
  String get svcFastingTitle => 'रोज़ा';

  @override
  String get svcFastingSub => 'सहरी, इफ़्तार और रिमाइंडर';

  @override
  String get svcHajjTitle => 'हज और उमरा';

  @override
  String get svcHajjSub => 'चरण और मनासिक';

  @override
  String get svcRuqyahTitle => 'सुरक्षा और रुक़या';

  @override
  String get svcRuqyahSub => 'हिफ़ाज़त के अज़्कार और दुआएं';

  @override
  String get svcAsmaTitle => 'अल्लाह के नाम';

  @override
  String get svcAsmaSub => '99 नाम और अर्थ';

  @override
  String get svcSeerahTitle => 'सीरत-ए-नबवी';

  @override
  String get svcSeerahSub => 'सीरत के प्रमुख पड़ाव';

  @override
  String get svcPrayerGuideTitle => 'नमाज़ सीखें';

  @override
  String get svcPrayerGuideSub => 'सभी के लिए चरण-दर-चरण';

  @override
  String get svcWaqfTitle => 'सदक़ा और वक़्फ़';

  @override
  String get svcWaqfSub => 'नेकी और दान के द्वार';

  @override
  String get svcAudioSub => 'प्रसिद्ध क़ारियों की तिलावत';

  @override
  String get svcDuasTitle => 'चुनिंदा दुआएं';

  @override
  String get svcDuasSub => 'प्रामाणिक और व्यापक दुआएं';

  @override
  String get svcSettingsSub => 'ऐप कस्टमाइज़ करें';

  @override
  String get svcScreenshotTitle => 'कार्ड साझा करें 📸';

  @override
  String get svcScreenshotSub => 'कार्ड और आयतें साझा करें';

  @override
  String get svcAiDocTitle => 'सहायक गाइड 📄';

  @override
  String get svcAiDocSub => 'एआई गाइड और सेवाएं';

  @override
  String get settingsThemeLight => 'लाइट';

  @override
  String settingsPrayerNotifError(String error) {
    return 'नमाज़ की सूचनाएं सेट नहीं हो सकीं: $error';
  }

  @override
  String get settingsViewSourceGithub => 'GitHub पर स्रोत कोड देखें';

  @override
  String get drawerDefaultUser => 'अब्दुल्लाह';

  @override
  String get drawerDefaultSubtitle => 'स्तर 7 • साधक • 860 अंक';

  @override
  String get drawerMainNav => 'मुख्य नेविगेशन';

  @override
  String get drawerHomeSub => 'दैनिक डैशबोर्ड';

  @override
  String get drawerScreenshotTitle => 'स्क्रीनशॉट';

  @override
  String get drawerScreenshotSub => 'पूरे पेज का स्नैपशॉट 📸';

  @override
  String get drawerCirclesTitle => 'मेरे सर्कल';

  @override
  String get drawerCirclesSub => 'परिवार और दोस्तों के सर्कल';

  @override
  String get drawerTasksTitle => 'सर्कल में मेरे कार्य';

  @override
  String get drawerTasksSub => '9 में से 4 कार्य पूर्ण';

  @override
  String get drawerInvitationsTitle => 'मेरे निमंत्रण';

  @override
  String get drawerInvitationsSub => 'अपनों को आमंत्रित करें';

  @override
  String get drawerFazakkirTitle => 'फ़ज़क्किर';

  @override
  String get drawerFazakkirSub => 'स्मार्ट व्यक्तिगत रिमाइंडर';

  @override
  String get drawerNearbyMosquesSub => 'मस्जिदें और नमाज़ का समय खोजें';

  @override
  String get drawerPrayerNotifTitle => 'नमाज़ समय सूचनाएं';

  @override
  String get drawerPrayerNotifSub => 'अज़ान और 5 नमाज़ अलर्ट';

  @override
  String get drawerSysNotifTitle => 'सिस्टम और संदेश सूचनाएं';

  @override
  String get drawerSysNotifSub => 'सिस्टम संदेश और सर्कल कार्य';

  @override
  String get drawerItqanWorldTitle => 'इतक़ान दुनिया';

  @override
  String get drawerItqanWorldSub => '20 मिशन • अंक एकत्र करें';

  @override
  String get drawerProfileRefTitle => 'मेरी प्रोफ़ाइल और रेफ़रल कोड';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • कॉपी और शेयर करें';

  @override
  String get drawerShareCardsTitle => 'शेयर कार्ड';

  @override
  String get drawerShareCardsSub => 'साझा करने के लिए इस्लामी चित्र';

  @override
  String get drawerTopTenTitle => 'शीर्ष 10 लीडरबोर्ड';

  @override
  String get drawerTopTenSub => 'इस सप्ताह का लीडरबोर्ड';

  @override
  String get drawerBadgesTitle => 'बैज और उपलब्धियां';

  @override
  String get drawerBadgesSub => '12 बैज आपकी प्रतीक्षा में';

  @override
  String get drawerSettingsSub => 'अलर्ट, स्थान और थीम';

  @override
  String get drawerLanguageSub => '10 भाषाएं समर्थित';

  @override
  String get drawerAiSub => 'इबादत और फ़िक़्ह के बारे में पूछें';

  @override
  String get drawerHelpDocTitle => 'सहायक दस्तावेज़';

  @override
  String get drawerHelpDocSub => 'गाइड और विवरण 📄';

  @override
  String get drawerKidsTitle => 'किड्स मोड';

  @override
  String get drawerKidsSub => 'सरल कहानियाँ और अज़्कार';

  @override
  String get drawerWaqfTitle => 'सदक़ा-ए-जारिया';

  @override
  String get drawerWaqfSub => 'जल, संरक्षण और वक़्फ़';

  @override
  String get drawerContributorsTitle => 'योगदानकर्ताओं का धन्यवाद';

  @override
  String get drawerContributorsSub => 'हमारे साथ नेकी करने वाले';

  @override
  String get drawerAboutSub => 'हमारी दृष्टि और संस्करण';

  @override
  String get drawerAccountSection => 'खाता';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • मक्का';
  }

  @override
  String get drawerGuestSub => 'इतक़ान अतिथि • साइन इन करने के लिए टैप करें';

  @override
  String get drawerLogout => 'साइन आउट';

  @override
  String get drawerLoginHint => 'अपना विर्द सहेजें और कार्य ट्रैक करें';

  @override
  String get drawerLogoutHint => 'फिर मिलेंगे';

  @override
  String get drawerFooterVersion => 'इतक़ान • इस्लामी जीवन साथी v2.5 🕌';

  @override
  String get svcUmrahTitle => 'उमरा';

  @override
  String get svcUmrahSub => 'मनासिक, काउंटर और दुआएं';

  @override
  String get svcInheritanceTitle => 'विरासत';

  @override
  String get svcInheritanceSub => 'संपत्ति और उत्तराधिकारी गणना';

  @override
  String get smartAdhkarTraveler => 'मुसाफ़िर';

  @override
  String get smartAdhkarTravelerDesc => 'सफ़र की दुआएं और अज़्कार';

  @override
  String get smartAdhkarSick => 'बीमार';

  @override
  String get smartAdhkarSickDesc => 'शिफ़ा और बीमारी की दुआएं';

  @override
  String get smartAdhkarRain => 'बारिश';

  @override
  String get smartAdhkarRainDesc => 'बारिश और गरज के अज़्कार';

  @override
  String get smartAdhkarMosque => 'मस्जिद में';

  @override
  String get smartAdhkarMosqueDesc => 'मस्जिद में प्रवेश और निकलने की दुआएं';

  @override
  String get smartAdhkarHome => 'घर पर';

  @override
  String get smartAdhkarHomeDesc => 'घर में प्रवेश और निकलने के अज़्कार';

  @override
  String get smartAdhkarSadness => 'उदास या चिंतित';

  @override
  String get smartAdhkarSadnessDesc => 'चिंता और दुःख निवारण की दुआएं';

  @override
  String get smartAdhkarHeaderDesc =>
      'अपनी वर्तमान स्थिति या स्थान चुनें, हम आपके लिए उपयुक्त अज़्कार और दुआएं दिखाएंगे।';

  @override
  String get zakatTabMoney => 'धन';

  @override
  String get zakatTabCrops => 'फसलें';

  @override
  String get zakatTabMinerals => 'खनिज';

  @override
  String get zakatTabLivestock => 'पशुधन';

  @override
  String get zakatSelectCurrency => 'मुद्रा चुनें (डिफ़ॉल्ट: यमनी रियाल)';

  @override
  String get waqfYouMakeDiff => 'आप बदलाव ला रहे हैं';

  @override
  String get waqfEveryPage =>
      'आपका पढ़ा हर पन्ना और हर तस्बीह नेकी के रूप में गिना जाता है।';

  @override
  String get waqfYourStats => 'आपके वास्तविक आंकड़े:';

  @override
  String get waqfAyahRead => 'पढ़ी गई आयतें';

  @override
  String get waqfKhatmahCompleted => 'पूर्ण ख़त्म';

  @override
  String get waqfTasbihUnit => 'तस्बीह';

  @override
  String get waqfReadAyahBtn => '+ आयत पढ़ें';

  @override
  String get waqfTasbihBtn => '+ तस्बीह';

  @override
  String get waqfFetchError => 'डेटा लाने में त्रुटि';

  @override
  String get waqfConnectionError => 'कनेक्शन त्रुटि';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'खोजे गए मस्जिदें ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'निकटतम पहले';
}
