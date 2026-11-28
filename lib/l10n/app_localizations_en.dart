// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Itqan';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Quran';

  @override
  String get navProgress => 'Progress';

  @override
  String get navSettings => 'Settings';

  @override
  String get homeGreeting => 'Assalamu Alaikum';

  @override
  String get homeSubtitle => 'Welcome to Itqan';

  @override
  String get homeContinueReading => 'Continue Reading';

  @override
  String get homeStartReading => 'Start with Al-Fatihah';

  @override
  String get homeContinueBtn => 'Continue →';

  @override
  String get homeStartFromBeginning => 'Start from 1';

  @override
  String get homeLastRead => 'Last Read';

  @override
  String get homePracticeMode => 'Practice';

  @override
  String get homeReadMode => 'Read';

  @override
  String get homeListenMode => 'Listen';

  @override
  String get homeProgressMode => 'Progress';

  @override
  String get quranTitle => 'The Holy Quran';

  @override
  String get quranSurahsTab => 'Surahs';

  @override
  String get quranJuzTab => 'Juz';

  @override
  String get quranSearchHint => 'Search surah...';

  @override
  String quranAyahCount(int count) {
    return '$count ayahs';
  }

  @override
  String get quranMakki => 'Makki';

  @override
  String get quranMadani => 'Madani';

  @override
  String quranJuzLabel(int number) {
    return 'Juz $number';
  }

  @override
  String get quranReadBtn => 'Read';

  @override
  String get quranPracticeBtn => 'Practice';

  @override
  String mushafPage(int page) {
    return 'Page $page';
  }

  @override
  String mushafJuz(int number) {
    return 'Juz $number';
  }

  @override
  String get mushafBookmarkSaved => 'Bookmark saved ✓';

  @override
  String get mushafBookmarkRemoved => 'Bookmark removed';

  @override
  String get mushafJumpToPage => 'Jump to page';

  @override
  String get mushafJumpConfirm => 'Go';

  @override
  String get mushafJumpCancel => 'Cancel';

  @override
  String get mushafTranslationToggle => 'Translation';

  @override
  String get mushafTajweedToggle => 'Tajweed';

  @override
  String get recitationTitle => 'Recitation';

  @override
  String get recitationListenFirst => 'Listen First';

  @override
  String get recitationRecord => 'Record';

  @override
  String get recitationStop => 'Stop';

  @override
  String get recitationRetry => 'Retry';

  @override
  String get expected_text_label => 'Expected Text';

  @override
  String get retry_button => 'Retry';

  @override
  String get save_progress_button => 'Save Progress';

  @override
  String get progress_saved_message => 'Progress saved';

  @override
  String get transcript_label => 'Transcript';

  @override
  String get recitationNextAyah => 'Next Ayah →';

  @override
  String get recitationRecording => 'Recording';

  @override
  String get recitationProcessing => 'Analysing...';

  @override
  String get recitationNextAyahLabel => 'Next Ayah';

  @override
  String get recitationLastAyah => 'This is the last ayah';

  @override
  String get resultsTitle => 'Results';

  @override
  String get resultsOverallScore => 'Overall Score';

  @override
  String get resultsWordAccuracy => 'Word Accuracy';

  @override
  String get resultsLetterAccuracy => 'Letter Accuracy';

  @override
  String get resultsTajweed => 'Tajweed';

  @override
  String get resultsFluency => 'Fluency';

  @override
  String get resultsExcellent => 'Excellent! Ma sha Allah';

  @override
  String get resultsGood => 'Good progress! Keep going';

  @override
  String get resultsNeedsWork => 'Let\'s work on this together';

  @override
  String get resultsMistakeCards => 'Mistakes';

  @override
  String get resultsHearCorrect => 'Hear correct';

  @override
  String get resultsMyAudio => 'My audio';

  @override
  String get progressTitle => 'Progress';

  @override
  String get progressWeeklySummary => 'This Week';

  @override
  String get progressSessions => 'sessions';

  @override
  String get progressMinutes => 'minutes';

  @override
  String get progressAvgScore => 'Avg score';

  @override
  String progressStreak(int days) {
    return '$days day streak';
  }

  @override
  String get progressActivity => 'Activity';

  @override
  String get progressSurahsMastery => 'Surah Mastery';

  @override
  String get progressFocusAreas => 'Focus Areas';

  @override
  String get progressNoData => 'Start reciting to see your progress';

  @override
  String get progressTajweedMastery => 'Tajweed Mastery';

  @override
  String get teacher_home_title => 'Teacher Dashboard';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsProfile => 'Profile';

  @override
  String get settingsName => 'Name';

  @override
  String get settingsLevel => 'Recitation Level';

  @override
  String get settingsLevelBeginner => 'Beginner';

  @override
  String get settingsLevelIntermediate => 'Intermediate';

  @override
  String get settingsLevelAdvanced => 'Advanced';

  @override
  String get settingsDailyGoal => 'Daily Goal';

  @override
  String get settingsQuranDisplay => 'Quran Display';

  @override
  String get settingsScript => 'Script';

  @override
  String get settingsFontSize => 'Font Size';

  @override
  String get settingsTajweedColors => 'Tajweed Colors';

  @override
  String get settingsTranslationLanguage => 'Translation Language';

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsQari => 'Qari';

  @override
  String get settingsPlaybackSpeed => 'Playback Speed';

  @override
  String get settingsScoring => 'Scoring';

  @override
  String get settingsDifficulty => 'Difficulty';

  @override
  String get settingsApp => 'App';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsAbout => 'About';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsOpenSource => 'Open Source — MIT License';

  @override
  String get settingsCredits => 'Data: quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'Bookmarks';

  @override
  String get settingsSaveLanguageError => 'Could not save language';

  @override
  String get settingsLangArabic => 'Arabic';

  @override
  String get settingsLangEnglish => 'English';

  @override
  String get settingsLangFrench => 'French';

  @override
  String get settingsLangTurkish => 'Turkish';

  @override
  String get settingsLangUrdu => 'Urdu';

  @override
  String get settingsLangBengali => 'Bengali';

  @override
  String get settingsLangHindi => 'Hindi';

  @override
  String get settingsLangSpanish => 'Spanish';

  @override
  String get settingsLangIndonesian => 'Indonesian';

  @override
  String get settingsLangUzbek => 'Uzbek';

  @override
  String get bookmarksTitle => 'Bookmarks';

  @override
  String get bookmarksEmpty => 'No bookmarks yet';

  @override
  String get bookmarksEmptyHint => 'Tap ⊕ while reading to save your place';

  @override
  String bookmarksPageLabel(int page) {
    return 'Page $page';
  }

  @override
  String get timeJustNow => 'just now';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes minutes ago';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours hours ago';
  }

  @override
  String get timeYesterday => 'yesterday';

  @override
  String timeDaysAgo(int days) {
    return '$days days ago';
  }

  @override
  String get errorLoadFailed => 'Failed to load';

  @override
  String get errorRetry => 'Retry';

  @override
  String get errorNoInternet => 'No internet connection';

  @override
  String get onboardingWelcomeTitle => 'Welcome to Itqan';

  @override
  String get onboardingWelcomeSubtitle => 'Perfect your Quran recitation';

  @override
  String get onboardingLevelTitle => 'What\'s your level?';

  @override
  String get onboardingLevelBeginner => 'Beginner — Learning to read';

  @override
  String get onboardingLevelIntermediate =>
      'Intermediate — Want better tajweed';

  @override
  String get onboardingLevelAdvanced => 'Advanced — Want to perfect recitation';

  @override
  String get onboardingGoalTitle => 'How many minutes per day?';

  @override
  String get onboardingStartBtn => 'Start with Al-Fatihah';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get wordDetailClose => 'Close';

  @override
  String get wordDetailYouSaid => 'What you said';

  @override
  String get wordDetailCorrect => 'Correct';

  @override
  String get wordDetailTajweedRule => 'Tajweed Rule';

  @override
  String get wordDetailPracticeAyah => 'Practice this Ayah';

  @override
  String get aboutTitle => 'About';

  @override
  String get aboutWhoWeAre => 'Who We Are';

  @override
  String get aboutContact => 'Contact Us';

  @override
  String get aboutWhatsapp => 'WhatsApp';

  @override
  String get aboutEmail => 'Email';

  @override
  String get adhkarMorning => 'Morning Adhkar';

  @override
  String get adhkarEvening => 'Evening Adhkar';

  @override
  String get adhkarSleep => 'Sleep Adhkar';

  @override
  String get adhkarRepeatCount => 'Repeat count';

  @override
  String get duasTitle => 'Duas Library';

  @override
  String get duasCopied => 'Dua copied';

  @override
  String get smartAdhkarTitle => 'Smart Adhkar';

  @override
  String get aiChatTitle => 'AI Assistant';

  @override
  String get aiChatHint => 'Type your question here...';

  @override
  String get aiChatSend => 'Send';

  @override
  String get audioQuranTitle => 'Audio Quran';

  @override
  String get audioQuranSearchHint => 'Search surah...';

  @override
  String get audioQuranSearchTooltip => 'Search';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginSignIn => 'Sign in';

  @override
  String get loginOr => 'or';

  @override
  String get registerTitle => 'Create Account';

  @override
  String get registerFullName => 'Full Name';

  @override
  String get registerEmail => 'Email';

  @override
  String get registerPhone => 'Phone Number';

  @override
  String get registerPassword => 'Password';

  @override
  String get registerReferralCode => 'Referral Code';

  @override
  String get registerValidation => 'Please fill in all fields';

  @override
  String get registerGoogleError => 'Could not sign in with Google';

  @override
  String get registerError => 'Could not create account';

  @override
  String get registerNotifError => 'Could not enable notifications';

  @override
  String get prayerTimesTitle => 'Prayer Times';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get prayerSunrise => 'Sunrise';

  @override
  String get qiblaTitle => 'Qibla';

  @override
  String get qiblaDirection => 'Qibla Direction';

  @override
  String get qiblaLoading => 'Determining direction...';

  @override
  String get qiblaError => 'Could not determine Qibla direction';

  @override
  String get nearbyMosquesTitle => 'Nearby Mosques';

  @override
  String get nearbyMosquesLoading => 'Searching for mosques...';

  @override
  String get nearbyMosquesError => 'Could not load mosques';

  @override
  String get nearbyMosquesEmpty => 'No nearby mosques found';

  @override
  String get hijriCalendarTitle => 'Hijri Calendar';

  @override
  String get tasbihTitle => 'Tasbih';

  @override
  String get tasbihReset => 'Reset';

  @override
  String get tasbihResetConfirm => 'Do you want to reset the counter?';

  @override
  String get tasbihResetYes => 'Yes';

  @override
  String get tasbihResetCancel => 'Cancel';

  @override
  String get tafsirTitle => 'Tafsir';

  @override
  String get tafsirNoSurahs => 'No surahs available';

  @override
  String get tafsirNoAyahs => 'No ayahs available';

  @override
  String get tafsirRetry => 'Retry';

  @override
  String get zakatTitle => 'Zakat Calculator';

  @override
  String get zakatCurrency => 'Currency';

  @override
  String get zakatWaterMethod => 'Irrigation Method';

  @override
  String get zakatRain => 'Rain-fed';

  @override
  String get zakatCost => 'Irrigated (with cost)';

  @override
  String get waqfTitle => 'Waqf';

  @override
  String get waqfSubtitle => 'Donate to Waqf';

  @override
  String get waqfStats => 'Waqf Statistics';

  @override
  String get sacredPlacesTitle => 'Sacred Places';

  @override
  String get sacredPlacesComingSoon => 'Coming soon...';

  @override
  String get tajweedLessonsTitle => 'Tajweed Lessons';

  @override
  String get tajweedMushafTooltip => 'Open Mushaf';

  @override
  String get hadithadTitle => 'Prophetic Hadiths';

  @override
  String get loginSessionExpired =>
      'Your session expired. Please sign in again.';

  @override
  String get loginRestoreCredentialsError =>
      'Could not restore saved sign-in details.';

  @override
  String get loginEnterEmailPassword => 'Enter your email and password.';

  @override
  String loginGoogleFailed(String message) {
    return 'Google sign-in failed: $message';
  }

  @override
  String get loginGoogleSuccess => 'Signed in with Google successfully.';

  @override
  String loginGoogleError(String error) {
    return 'An error occurred signing in with Google: $error';
  }

  @override
  String get loginNotifDisabled => 'Could not enable device notifications.';

  @override
  String loginNotifError(String error) {
    return 'Could not register this device for notifications: $error';
  }

  @override
  String get loginSubtitle => 'Perfect your Quran recitation';

  @override
  String get loginTitle => 'Sign in';

  @override
  String get loginRememberMe => 'Remember me';

  @override
  String get loginCreateAccount => 'Create an account';

  @override
  String get loginContinueAsGuest => 'Continue as guest';

  @override
  String get navPrayer => 'Prayer';

  @override
  String get navTasbih => 'Tasbih';

  @override
  String get navMore => 'More';

  @override
  String get prayerBannerLive => 'Live';

  @override
  String prayerBannerRemaining(String time) {
    return 'Remaining until Adhan $time';
  }

  @override
  String get unitSecond => 'Sec';

  @override
  String get unitMinute => 'Min';

  @override
  String get unitHour => 'Hrs';

  @override
  String get prayerBannerTimetable => 'Times';

  @override
  String get prayerBannerListenAdhan => 'Listen to Adhan';

  @override
  String get prayerBannerStopAdhan => 'Stop Adhan';

  @override
  String prayerBannerAdhanError(String error) {
    return 'Could not play Adhan: $error';
  }

  @override
  String get homeDailySpace => 'Your Daily Space';

  @override
  String get homeViewAll => 'View all';

  @override
  String get homeAllServices => 'All Islamic Services';

  @override
  String homeServicesCount(int count) {
    return '$count services';
  }

  @override
  String get homeSearchServicesHint =>
      'Search for a service, surah, or dhikr...';

  @override
  String get homeNoMatchingServices => 'No services match your search';

  @override
  String get homeFooterMotivation =>
      'A small step every day makes a big impact';

  @override
  String get homeDailyWirdTag => 'Daily Wird';

  @override
  String get homeSampleSurah => 'Surah Al-Kahf';

  @override
  String get homeSamplePageProgress => 'Page 293 of 604 • Hizb 30';

  @override
  String get homeContinueReadingShort => 'Continue reading';

  @override
  String get homeQuranTeacherTitle => 'Quran Teacher';

  @override
  String get homeQuranTeacherSub => 'Memorize, recite & review';

  @override
  String get homeTasbihSubSample => 'SubhanAllah 33/100';

  @override
  String get homeAdhkarEveningSub => '2 of 5 completed';

  @override
  String get homeDuaOfDay => 'Dua of the Day';

  @override
  String get homeDuaOfDaySub => 'Dua for ease and relief';

  @override
  String get homeEveningAdhkarFortress => 'Your daily fortress & peace';

  @override
  String get svcPrayerSub => 'Adhan & prayer schedule';

  @override
  String get svcMushafTitle => 'Noble Mushaf';

  @override
  String get svcMushafSub => 'Read & reflect on ayahs';

  @override
  String get svcQiblaSub => 'Accurate Qibla finder';

  @override
  String get svcTasbihSub => 'Dhikr & istighfar counter';

  @override
  String get svcAdhkarTitle => 'Adhkar & Duas';

  @override
  String get svcAdhkarSub => 'Morning, evening & duas';

  @override
  String get svcHadithTitle => 'Hadith of the Day';

  @override
  String get svcHadithSub => 'Prophetic traditions';

  @override
  String get svcZakatSub => 'Calculate wealth zakat';

  @override
  String get svcCalendarSub => 'Events & white days';

  @override
  String get svcPrayerScheduleTitle => 'Prayer Schedule';

  @override
  String get svcPrayerScheduleSub => 'Monthly prayer timetable';

  @override
  String get svcNearbyMosquesSub => 'Find the nearest mosque';

  @override
  String get svcFastingTitle => 'Fasting';

  @override
  String get svcFastingSub => 'Suhoor, Iftar & reminders';

  @override
  String get svcHajjTitle => 'Hajj & Umrah';

  @override
  String get svcHajjSub => 'Steps & rituals';

  @override
  String get svcRuqyahTitle => 'Protection & Ruqyah';

  @override
  String get svcRuqyahSub => 'Adhkar for protection';

  @override
  String get svcAsmaTitle => 'Names of Allah';

  @override
  String get svcAsmaSub => '99 Names & meanings';

  @override
  String get svcSeerahTitle => 'Prophetic Seerah';

  @override
  String get svcSeerahSub => 'Milestones of the Seerah';

  @override
  String get svcPrayerGuideTitle => 'Learn Prayer';

  @override
  String get svcPrayerGuideSub => 'Step by step for all';

  @override
  String get svcWaqfTitle => 'Charity & Waqf';

  @override
  String get svcWaqfSub => 'Doors of goodness & giving';

  @override
  String get svcAudioSub => 'Recitations by renowned Qaris';

  @override
  String get svcDuasTitle => 'Selected Duas';

  @override
  String get svcDuasSub => 'Authentic comprehensive duas';

  @override
  String get svcSettingsSub => 'Customize the app';

  @override
  String get svcScreenshotTitle => 'Share Cards 📸';

  @override
  String get svcScreenshotSub => 'Share cards & ayahs';

  @override
  String get svcAiDocTitle => 'Assistant Guide 📄';

  @override
  String get svcAiDocSub => 'AI guide & services';

  @override
  String get settingsThemeLight => 'Light';

  @override
  String settingsPrayerNotifError(String error) {
    return 'Could not set up prayer notifications: $error';
  }

  @override
  String get settingsViewSourceGithub => 'View source on GitHub';

  @override
  String get drawerDefaultUser => 'Abdullah';

  @override
  String get drawerDefaultSubtitle => 'Level 7 • Seeker • 860 pts';

  @override
  String get drawerMainNav => 'Main Navigation';

  @override
  String get drawerHomeSub => 'Daily tracking dashboard';

  @override
  String get drawerScreenshotTitle => 'Screenshot';

  @override
  String get drawerScreenshotSub => 'Full page snapshot 📸';

  @override
  String get drawerCirclesTitle => 'My Circles';

  @override
  String get drawerCirclesSub => 'Family & friends circles';

  @override
  String get drawerTasksTitle => 'My Circle Tasks';

  @override
  String get drawerTasksSub => '4 of 9 tasks completed';

  @override
  String get drawerInvitationsTitle => 'My Invitations';

  @override
  String get drawerInvitationsSub => 'Invite loved ones & earn reward';

  @override
  String get drawerFazakkirTitle => 'Fazakkir';

  @override
  String get drawerFazakkirSub => 'Smart personal reminder';

  @override
  String get drawerNearbyMosquesSub => 'Locate mosques & prayer times';

  @override
  String get drawerPrayerNotifTitle => 'Prayer Time Notifications';

  @override
  String get drawerPrayerNotifSub => 'Adhan & 5 daily prayer alerts';

  @override
  String get drawerSysNotifTitle => 'System & Message Notifications';

  @override
  String get drawerSysNotifSub => 'System messages & circle tasks';

  @override
  String get drawerItqanWorldTitle => 'Itqan World';

  @override
  String get drawerItqanWorldSub => '20 Missions • Collect points';

  @override
  String get drawerProfileRefTitle => 'My Profile & Referral Code';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • Copy & share';

  @override
  String get drawerShareCardsTitle => 'Share Cards';

  @override
  String get drawerShareCardsSub => 'Dawah images to share';

  @override
  String get drawerTopTenTitle => 'Top 10 Leaderboard';

  @override
  String get drawerTopTenSub => 'This week\'s leaderboard';

  @override
  String get drawerBadgesTitle => 'Badges & Achievements';

  @override
  String get drawerBadgesSub => '12 badges awaiting you';

  @override
  String get drawerSettingsSub => 'Alerts, location & theme';

  @override
  String get drawerLanguageSub => '10 languages supported';

  @override
  String get drawerAiSub => 'Ask about worship & fiqh';

  @override
  String get drawerHelpDocTitle => 'Assistant Guide';

  @override
  String get drawerHelpDocSub => 'Changelog & guide 📄';

  @override
  String get drawerKidsTitle => 'Kids Mode';

  @override
  String get drawerKidsSub => 'Simple stories & adhkar';

  @override
  String get drawerWaqfTitle => 'Ongoing Charity (Waqf)';

  @override
  String get drawerWaqfSub => 'Water, sponsorship & waqf';

  @override
  String get drawerContributorsTitle => 'Thanks to Contributors';

  @override
  String get drawerContributorsSub => 'Makers of good with us';

  @override
  String get drawerAboutSub => 'Our vision & app version';

  @override
  String get drawerAccountSection => 'Account';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • Makkah';
  }

  @override
  String get drawerGuestSub => 'Itqan Guest • Tap to sign in';

  @override
  String get drawerLogout => 'Sign out';

  @override
  String get drawerLoginHint => 'Save your wird & track tasks';

  @override
  String get drawerLogoutHint => 'See you soon';

  @override
  String get drawerFooterVersion => 'Itqan • Islamic Life Companion v2.5 🕌';

  @override
  String get svcUmrahTitle => 'Umrah';

  @override
  String get svcUmrahSub => 'Rituals, counters & duas';

  @override
  String get svcInheritanceTitle => 'Inheritance';

  @override
  String get svcInheritanceSub => 'Calculate estate & heirs';

  @override
  String get smartAdhkarTraveler => 'Traveler';

  @override
  String get smartAdhkarTravelerDesc => 'Duas & adhkar for travel';

  @override
  String get smartAdhkarSick => 'Sick';

  @override
  String get smartAdhkarSickDesc => 'Duas for healing & sickness';

  @override
  String get smartAdhkarRain => 'Rain';

  @override
  String get smartAdhkarRainDesc => 'Adhkar for rain & thunder';

  @override
  String get smartAdhkarMosque => 'In the Mosque';

  @override
  String get smartAdhkarMosqueDesc => 'Entering & leaving the mosque';

  @override
  String get smartAdhkarHome => 'At Home';

  @override
  String get smartAdhkarHomeDesc => 'Entering & leaving home';

  @override
  String get smartAdhkarSadness => 'Sad or Anxious';

  @override
  String get smartAdhkarSadnessDesc => 'Duas for relief from anxiety & grief';

  @override
  String get smartAdhkarHeaderDesc =>
      'Choose your current state or location, and we\'ll show relevant adhkar and duas.';

  @override
  String get zakatTabMoney => 'Wealth';

  @override
  String get zakatTabCrops => 'Crops';

  @override
  String get zakatTabMinerals => 'Minerals';

  @override
  String get zakatTabLivestock => 'Livestock';

  @override
  String get zakatSelectCurrency => 'Select currency (Default: YER)';

  @override
  String get waqfYouMakeDiff => 'You make a difference';

  @override
  String get waqfEveryPage =>
      'Every page you read and every tasbih counts as a lasting good deed.';

  @override
  String get waqfYourStats => 'Your Real Statistics:';

  @override
  String get waqfAyahRead => 'Ayahs Read';

  @override
  String get waqfKhatmahCompleted => 'Completed Khatmahs';

  @override
  String get waqfTasbihUnit => 'Tasbihs';

  @override
  String get waqfReadAyahBtn => '+ Read Ayah';

  @override
  String get waqfTasbihBtn => '+ Tasbih';

  @override
  String get waqfFetchError => 'Error fetching data';

  @override
  String get waqfConnectionError => 'Connection error';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'Discovered Mosques ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'Closest first';
}
