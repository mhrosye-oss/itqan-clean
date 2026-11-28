// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appName => 'Itqan';

  @override
  String get navHome => 'Bosh sahifa';

  @override
  String get navQuran => 'Qur\'on';

  @override
  String get navProgress => 'Rivojlanish';

  @override
  String get navSettings => 'Sozlamalar';

  @override
  String get homeGreeting => 'Assalomu alaykum';

  @override
  String get homeSubtitle => 'Itqan ga xush kelibsiz';

  @override
  String get homeContinueReading => 'O\'qishni davom ettirish';

  @override
  String get homeStartReading => 'Fotiha surasidan boshlang';

  @override
  String get homeContinueBtn => 'Davom etish →';

  @override
  String get homeStartFromBeginning => '1-dan boshlash';

  @override
  String get homeLastRead => 'Oxirgi o\'qilgan';

  @override
  String get homePracticeMode => 'Mashq rejimi';

  @override
  String get homeReadMode => 'O\'qish rejimi';

  @override
  String get homeListenMode => 'Tinglash rejimi';

  @override
  String get homeProgressMode => 'Rivojlanish';

  @override
  String get quranTitle => 'Qur\'oni Karim';

  @override
  String get quranSurahsTab => 'Suralar';

  @override
  String get quranJuzTab => 'Juzlar';

  @override
  String get quranSearchHint => 'Surani qidirish...';

  @override
  String quranAyahCount(int count) {
    return '$count oyat';
  }

  @override
  String get quranMakki => 'Makkiy';

  @override
  String get quranMadani => 'Madaniy';

  @override
  String quranJuzLabel(int number) {
    return '$number-juz';
  }

  @override
  String get quranReadBtn => 'O\'qish';

  @override
  String get quranPracticeBtn => 'Mashq qilish';

  @override
  String mushafPage(int page) {
    return '$page-sahifa';
  }

  @override
  String mushafJuz(int number) {
    return '$number-juz';
  }

  @override
  String get mushafBookmarkSaved => 'Xatcho\'p saqlandi ✓';

  @override
  String get mushafBookmarkRemoved => 'Xatcho\'p o\'chirildi';

  @override
  String get mushafJumpToPage => 'Sahifaga o\'tish';

  @override
  String get mushafJumpConfirm => 'O\'tish';

  @override
  String get mushafJumpCancel => 'Bekor qilish';

  @override
  String get mushafTranslationToggle => 'Tarjima';

  @override
  String get mushafTajweedToggle => 'Tajvid';

  @override
  String get recitationTitle => 'Tilovat';

  @override
  String get recitationListenFirst => 'Avval tinglang';

  @override
  String get recitationRecord => 'Yozib olish';

  @override
  String get recitationStop => 'To\'xtatish';

  @override
  String get recitationRetry => 'Qayta urinish';

  @override
  String get expected_text_label => 'Kutilgan matn';

  @override
  String get retry_button => 'Qayta urinish';

  @override
  String get save_progress_button => 'Natijani saqlash';

  @override
  String get progress_saved_message => 'Natija saqlandi';

  @override
  String get transcript_label => 'Transkripsiya';

  @override
  String get recitationNextAyah => 'Keyingi oyat →';

  @override
  String get recitationRecording => 'Yozib olinmoqda';

  @override
  String get recitationProcessing => 'Tahlil qilinmoqda...';

  @override
  String get recitationNextAyahLabel => 'Keyingi oyat';

  @override
  String get recitationLastAyah => 'Bu oxirgi oyat';

  @override
  String get resultsTitle => 'Natijalar';

  @override
  String get resultsOverallScore => 'Umumiy ball';

  @override
  String get resultsWordAccuracy => 'So\'z aniqligi';

  @override
  String get resultsLetterAccuracy => 'Harf aniqligi';

  @override
  String get resultsTajweed => 'Tajvid';

  @override
  String get resultsFluency => 'Ravonlik';

  @override
  String get resultsExcellent => 'A\'lo! Mashaalloh';

  @override
  String get resultsGood => 'Yaxshi natija! Davom eting';

  @override
  String get resultsNeedsWork => 'Birga yaxshilaymiz';

  @override
  String get resultsMistakeCards => 'Xatolar';

  @override
  String get resultsHearCorrect => 'To\'g\'risini tinglash';

  @override
  String get resultsMyAudio => 'Mening yozuvim';

  @override
  String get progressTitle => 'Rivojlanish';

  @override
  String get progressWeeklySummary => 'Shu hafta';

  @override
  String get progressSessions => 'mashg\'ulot';

  @override
  String get progressMinutes => 'daqiqa';

  @override
  String get progressAvgScore => 'O\'rtacha ball';

  @override
  String progressStreak(int days) {
    return '$days kunlik seriya';
  }

  @override
  String get progressActivity => 'Faoliyat';

  @override
  String get progressSurahsMastery => 'Suralarni o\'zlashtirish';

  @override
  String get progressFocusAreas => 'Yaxshilash sohalari';

  @override
  String get progressNoData =>
      'Rivojlanishni ko\'rish uchun tilovatni boshlang';

  @override
  String get progressTajweedMastery => 'Tajvidni o\'zlashtirish';

  @override
  String get teacher_home_title => 'O\'qituvchi paneli';

  @override
  String get settingsTitle => 'Sozlamalar';

  @override
  String get settingsProfile => 'Profil';

  @override
  String get settingsName => 'Ism';

  @override
  String get settingsLevel => 'Tilovat darajasi';

  @override
  String get settingsLevelBeginner => 'Boshlang\'ich';

  @override
  String get settingsLevelIntermediate => 'O\'rta';

  @override
  String get settingsLevelAdvanced => 'Yuqori';

  @override
  String get settingsDailyGoal => 'Kunlik maqsad';

  @override
  String get settingsQuranDisplay => 'Qur\'on ko\'rinishi';

  @override
  String get settingsScript => 'Yozuv turi';

  @override
  String get settingsFontSize => 'Shrift o\'lchami';

  @override
  String get settingsTajweedColors => 'Tajvid ranglari';

  @override
  String get settingsTranslationLanguage => 'Tarjima tili';

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsQari => 'Qori';

  @override
  String get settingsPlaybackSpeed => 'Ijro tezligi';

  @override
  String get settingsScoring => 'Baholash';

  @override
  String get settingsDifficulty => 'Qiyinlik darajasi';

  @override
  String get settingsApp => 'Ilova';

  @override
  String get settingsTheme => 'Mavzu';

  @override
  String get settingsLanguage => 'Til';

  @override
  String get settingsNotifications => 'Bildirishnomalar';

  @override
  String get settingsAbout => 'Ilova haqida';

  @override
  String get settingsVersion => 'Versiya';

  @override
  String get settingsOpenSource => 'Ochiq kodli — MIT litsenziyasi';

  @override
  String get settingsCredits => 'Ma\'lumotlar: quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'Xatcho\'plar';

  @override
  String get settingsSaveLanguageError => 'Tilni saqlab bo\'lmadi';

  @override
  String get settingsLangArabic => 'Arabcha';

  @override
  String get settingsLangEnglish => 'Inglizcha';

  @override
  String get settingsLangFrench => 'Fransuzcha';

  @override
  String get settingsLangTurkish => 'Turkcha';

  @override
  String get settingsLangUrdu => 'Urducha';

  @override
  String get settingsLangBengali => 'Bengalcha';

  @override
  String get settingsLangHindi => 'Hindcha';

  @override
  String get settingsLangSpanish => 'Ispancha';

  @override
  String get settingsLangIndonesian => 'Indonezcha';

  @override
  String get settingsLangUzbek => 'O\'zbekcha';

  @override
  String get bookmarksTitle => 'Xatcho\'plar';

  @override
  String get bookmarksEmpty => 'Hozircha xatcho\'plar yo\'q';

  @override
  String get bookmarksEmptyHint =>
      'O\'qiyotganda joyingizni saqlash uchun ⊕ tugmasini bosing';

  @override
  String bookmarksPageLabel(int page) {
    return '$page-sahifa';
  }

  @override
  String get timeJustNow => 'hozirgina';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes daqiqa oldin';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours soat oldin';
  }

  @override
  String get timeYesterday => 'kecha';

  @override
  String timeDaysAgo(int days) {
    return '$days kun oldin';
  }

  @override
  String get errorLoadFailed => 'Yuklab bo\'lmadi';

  @override
  String get errorRetry => 'Qayta urinish';

  @override
  String get errorNoInternet => 'Internet aloqasi yo\'q';

  @override
  String get onboardingWelcomeTitle => 'Itqan ga xush kelibsiz';

  @override
  String get onboardingWelcomeSubtitle =>
      'Qur\'on tilovatingizni mukammallashtiring';

  @override
  String get onboardingLevelTitle => 'Darajangiz qanday?';

  @override
  String get onboardingLevelBeginner =>
      'Boshlang\'ich — O\'qishni o\'rganmoqdaman';

  @override
  String get onboardingLevelIntermediate =>
      'O\'rta — Tajvidni yaxshilashni xohlayman';

  @override
  String get onboardingLevelAdvanced =>
      'Yuqori — Tilovatni mukammallashtirmoqchiman';

  @override
  String get onboardingGoalTitle => 'Kuniga necha daqiqa?';

  @override
  String get onboardingStartBtn => 'Fotiha surasidan boshlash';

  @override
  String get onboardingContinue => 'Davom etish';

  @override
  String get wordDetailClose => 'Yopish';

  @override
  String get wordDetailYouSaid => 'Siz aytganingiz';

  @override
  String get wordDetailCorrect => 'To\'g\'ri';

  @override
  String get wordDetailTajweedRule => 'Tajvid qoidasi';

  @override
  String get wordDetailPracticeAyah => 'Shu oyatni mashq qilish';

  @override
  String get aboutTitle => 'Ilova haqida';

  @override
  String get aboutWhoWeAre => 'Biz kimmiz';

  @override
  String get aboutContact => 'Biz bilan bog\'lanish';

  @override
  String get aboutWhatsapp => 'WhatsApp';

  @override
  String get aboutEmail => 'Elektron pochta';

  @override
  String get adhkarMorning => 'Tonggi zikrlar';

  @override
  String get adhkarEvening => 'Kechki zikrlar';

  @override
  String get adhkarSleep => 'Uyqudan oldingi zikrlar';

  @override
  String get adhkarRepeatCount => 'Takrorlash soni';

  @override
  String get duasTitle => 'Duolar kutubxonasi';

  @override
  String get duasCopied => 'Duo nusxalandi';

  @override
  String get smartAdhkarTitle => 'Aqlli zikrlar';

  @override
  String get aiChatTitle => 'AI Yordamchi';

  @override
  String get aiChatHint => 'Savolingizni shu yerga yozing...';

  @override
  String get aiChatSend => 'Yuborish';

  @override
  String get audioQuranTitle => 'Audio Qur\'on';

  @override
  String get audioQuranSearchHint => 'Surani qidirish...';

  @override
  String get audioQuranSearchTooltip => 'Qidirish';

  @override
  String get loginEmail => 'Elektron pochta';

  @override
  String get loginPassword => 'Parol';

  @override
  String get loginSignIn => 'Kirish';

  @override
  String get loginOr => 'yoki';

  @override
  String get registerTitle => 'Hisob yaratish';

  @override
  String get registerFullName => 'To\'liq ism';

  @override
  String get registerEmail => 'Elektron pochta';

  @override
  String get registerPhone => 'Telefon raqami';

  @override
  String get registerPassword => 'Parol';

  @override
  String get registerReferralCode => 'Taklif kodi';

  @override
  String get registerValidation => 'Iltimos, barcha maydonlarni to\'ldiring';

  @override
  String get registerGoogleError => 'Google orqali kirib bo\'lmadi';

  @override
  String get registerError => 'Hisob yaratib bo\'lmadi';

  @override
  String get registerNotifError => 'Bildirishnomalarni yoqib bo\'lmadi';

  @override
  String get prayerTimesTitle => 'Namoz vaqtlari';

  @override
  String get prayerFajr => 'Bomdod';

  @override
  String get prayerDhuhr => 'Peshin';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Shom';

  @override
  String get prayerIsha => 'Xufton';

  @override
  String get prayerSunrise => 'Quyosh chiqishi';

  @override
  String get qiblaTitle => 'Qibla';

  @override
  String get qiblaDirection => 'Qibla yo\'nalishi';

  @override
  String get qiblaLoading => 'Yo\'nalish aniqlanmoqda...';

  @override
  String get qiblaError => 'Qibla yo\'nalishini aniqlab bo\'lmadi';

  @override
  String get nearbyMosquesTitle => 'Yaqin masjidlar';

  @override
  String get nearbyMosquesLoading => 'Masjidlar qidirilmoqda...';

  @override
  String get nearbyMosquesError => 'Masjidlarni yuklab bo\'lmadi';

  @override
  String get nearbyMosquesEmpty => 'Yaqin atrofda masjidlar topilmadi';

  @override
  String get hijriCalendarTitle => 'Hijriy taqvim';

  @override
  String get tasbihTitle => 'Tasbeh';

  @override
  String get tasbihReset => 'Nollash';

  @override
  String get tasbihResetConfirm => 'Hisoblagichni nollamoqchimisiz?';

  @override
  String get tasbihResetYes => 'Ha';

  @override
  String get tasbihResetCancel => 'Bekor qilish';

  @override
  String get tafsirTitle => 'Tafsir';

  @override
  String get tafsirNoSurahs => 'Suralar mavjud emas';

  @override
  String get tafsirNoAyahs => 'Oyatlar mavjud emas';

  @override
  String get tafsirRetry => 'Qayta urinish';

  @override
  String get zakatTitle => 'Zakot kalkulyatori';

  @override
  String get zakatCurrency => 'Valyuta';

  @override
  String get zakatWaterMethod => 'Sug\'orish usuli';

  @override
  String get zakatRain => 'Yomg\'ir suvi bilan';

  @override
  String get zakatCost => 'Xarajat bilan sug\'oriladigan';

  @override
  String get waqfTitle => 'Vaqf';

  @override
  String get waqfSubtitle => 'Vaqfga ehson qilish';

  @override
  String get waqfStats => 'Vaqf statistikasi';

  @override
  String get sacredPlacesTitle => 'Muqaddas joylar';

  @override
  String get sacredPlacesComingSoon => 'Tez kunda...';

  @override
  String get tajweedLessonsTitle => 'Tajvid darslari';

  @override
  String get tajweedMushafTooltip => 'Mushafni ochish';

  @override
  String get hadithadTitle => 'Hadisi shariflar';

  @override
  String get loginSessionExpired =>
      'Sessiya muddati tugadi. Iltimos, qayta kiring.';

  @override
  String get loginRestoreCredentialsError =>
      'Saqlangan kirish ma\'lumotlarini tiklab bo\'lmadi.';

  @override
  String get loginEnterEmailPassword =>
      'Elektron pochta va parolingizni kiriting.';

  @override
  String loginGoogleFailed(String message) {
    return 'Google orqali kirishda xatolik: $message';
  }

  @override
  String get loginGoogleSuccess => 'Google orqali muvaffaqiyatli kirdingiz.';

  @override
  String loginGoogleError(String error) {
    return 'Google orqali kirishda xatolik yuz berdi: $error';
  }

  @override
  String get loginNotifDisabled =>
      'Qurilma bildirishnomalarini yoqib bo\'lmadi.';

  @override
  String loginNotifError(String error) {
    return 'Qurilmani bildirishnomalar uchun ro\'yxatdan o\'tkazib bo\'lmadi: $error';
  }

  @override
  String get loginSubtitle => 'Qur\'on tilovatingizni mukammallashtiring';

  @override
  String get loginTitle => 'Kirish';

  @override
  String get loginRememberMe => 'Meni eslab qol';

  @override
  String get loginCreateAccount => 'Hisob yaratish';

  @override
  String get loginContinueAsGuest => 'Mehmon sifatida davom etish';

  @override
  String get navPrayer => 'Namoz';

  @override
  String get navTasbih => 'Tasbeh';

  @override
  String get navMore => 'Ko\'proq';

  @override
  String get prayerBannerLive => 'Jonli';

  @override
  String prayerBannerRemaining(String time) {
    return 'Azongacha qolgan vaqt $time';
  }

  @override
  String get unitSecond => 'Soniya';

  @override
  String get unitMinute => 'Daqiqa';

  @override
  String get unitHour => 'Soat';

  @override
  String get prayerBannerTimetable => 'Vaqtlar';

  @override
  String get prayerBannerListenAdhan => 'Azonni tinglash';

  @override
  String get prayerBannerStopAdhan => 'Azonni to\'xtatish';

  @override
  String prayerBannerAdhanError(String error) {
    return 'Azonni ijro etib bo\'lmadi: $error';
  }

  @override
  String get homeDailySpace => 'Kunlik bo\'limingiz';

  @override
  String get homeViewAll => 'Barchasini ko\'rish';

  @override
  String get homeAllServices => 'Barcha islomiy xizmatlar';

  @override
  String homeServicesCount(int count) {
    return '$count xizmat';
  }

  @override
  String get homeSearchServicesHint => 'Xizmat, sura yoki zikr qidiring...';

  @override
  String get homeNoMatchingServices => 'Qidiruvingizga mos xizmat topilmadi';

  @override
  String get homeFooterMotivation =>
      'Har kunlik kichik qadam katta ta\'sir yaratadi';

  @override
  String get homeDailyWirdTag => 'Kunlik vird';

  @override
  String get homeSampleSurah => 'Kahf surasi';

  @override
  String get homeSamplePageProgress => '293 / 604-sahifa • 30-hizb';

  @override
  String get homeContinueReadingShort => 'O\'qishni davom ettirish';

  @override
  String get homeQuranTeacherTitle => 'Qur\'on o\'qituvchisi';

  @override
  String get homeQuranTeacherSub => 'Yodlang, topshiring va takrorlang';

  @override
  String get homeTasbihSubSample => 'Subhanalloh 33/100';

  @override
  String get homeAdhkarEveningSub => '5 tadan 2 tasi bajarildi';

  @override
  String get homeDuaOfDay => 'Kun duosi';

  @override
  String get homeDuaOfDaySub => 'Ishlar osonlashishi duosi';

  @override
  String get homeEveningAdhkarFortress =>
      'Kundalik qo\'rg\'oningiz va xotirjamlik';

  @override
  String get svcPrayerSub => 'Azon va namoz vaqtlari';

  @override
  String get svcMushafTitle => 'Mushafi Sharif';

  @override
  String get svcMushafSub => 'Oyatlarni o\'qish va tadabbur';

  @override
  String get svcQiblaSub => 'Qiblani aniq aniqlash';

  @override
  String get svcTasbihSub => 'Tasbeh va istig\'for hisoblagichi';

  @override
  String get svcAdhkarTitle => 'Zikr va duolar';

  @override
  String get svcAdhkarSub => 'Tonggi, kechki va duolar';

  @override
  String get svcHadithTitle => 'Kun hadisi';

  @override
  String get svcHadithSub => 'Payg\'ambar hadislari';

  @override
  String get svcZakatSub => 'Mol zakotini hisoblash';

  @override
  String get svcCalendarSub => 'Muhim kunlar va oydin kunlar';

  @override
  String get svcPrayerScheduleTitle => 'Namoz jadvali';

  @override
  String get svcPrayerScheduleSub => 'Oylik namoz vaqtlari';

  @override
  String get svcNearbyMosquesSub => 'Eng yaqin masjidni topish';

  @override
  String get svcFastingTitle => 'Ro\'za';

  @override
  String get svcFastingSub => 'Saharlik, iftorlik va eslatma';

  @override
  String get svcHajjTitle => 'Haj va Umra';

  @override
  String get svcHajjSub => 'Qadamlar va marosimlar';

  @override
  String get svcRuqyahTitle => 'Himoya va ruqiya';

  @override
  String get svcRuqyahSub => 'Himoya zikr va duolari';

  @override
  String get svcAsmaTitle => 'Allohning ismlari';

  @override
  String get svcAsmaSub => '99 ism va sharhi';

  @override
  String get svcSeerahTitle => 'Siyrat';

  @override
  String get svcSeerahSub => 'Siyrat sahifalari';

  @override
  String get svcPrayerGuideTitle => 'Namoz o\'rganish';

  @override
  String get svcPrayerGuideSub => 'Hamma uchun bosqichma-bosqich';

  @override
  String get svcWaqfTitle => 'Sadaqa va vaqf';

  @override
  String get svcWaqfSub => 'Xayr va ehson eshiklari';

  @override
  String get svcAudioSub => 'Qorilar tilovati';

  @override
  String get svcDuasTitle => 'Tanlangan duolar';

  @override
  String get svcDuasSub => 'Ma\'sur va keng qamrovli duolar';

  @override
  String get svcSettingsSub => 'Ilovani moslash';

  @override
  String get svcScreenshotTitle => 'Ulashish kartalari 📸';

  @override
  String get svcScreenshotSub => 'Karta va oyatlarni ulashish';

  @override
  String get svcAiDocTitle => 'Yordamchi qo\'llanmasi 📄';

  @override
  String get svcAiDocSub => 'AI qo\'llanma va xizmatlar';

  @override
  String get settingsThemeLight => 'Yorug\'';

  @override
  String settingsPrayerNotifError(String error) {
    return 'Namoz bildirishnomalarini sozlab bo\'lmadi: $error';
  }

  @override
  String get settingsViewSourceGithub => 'GitHub\'da manba kodini ko\'rish';

  @override
  String get drawerDefaultUser => 'Abdulloh';

  @override
  String get drawerDefaultSubtitle => '7-daraja • Izlanuvchi • 860 ball';

  @override
  String get drawerMainNav => 'Asosiy menyu';

  @override
  String get drawerHomeSub => 'Kunlik kuzatuv paneli';

  @override
  String get drawerScreenshotTitle => 'Skrinshot';

  @override
  String get drawerScreenshotSub => 'To\'liq sahifa tasviri 📸';

  @override
  String get drawerCirclesTitle => 'Mening halqalarim';

  @override
  String get drawerCirclesSub => 'Oila va do\'stlar halqalari';

  @override
  String get drawerTasksTitle => 'Halqadagi vazifalarim';

  @override
  String get drawerTasksSub => '9 ta vazifadan 4 tasi bajarildi';

  @override
  String get drawerInvitationsTitle => 'Mening takliflarim';

  @override
  String get drawerInvitationsSub => 'Yaqinlaringizni taklif qiling';

  @override
  String get drawerFazakkirTitle => 'Fazakkir';

  @override
  String get drawerFazakkirSub => 'Aqlli shaxsiy eslatma';

  @override
  String get drawerNearbyMosquesSub => 'Masjidlar va namoz vaqtlarini topish';

  @override
  String get drawerPrayerNotifTitle => 'Namoz vaqti bildirishnomalari';

  @override
  String get drawerPrayerNotifSub => 'Azon va 5 vaqt namoz eslatmasi';

  @override
  String get drawerSysNotifTitle => 'Tizim va xabar bildirishnomalari';

  @override
  String get drawerSysNotifSub => 'Tizim xabarlari va halqa vazifalari';

  @override
  String get drawerItqanWorldTitle => 'Itqan dunyosi';

  @override
  String get drawerItqanWorldSub => '20 ta vazifa • Ball to\'plang';

  @override
  String get drawerProfileRefTitle => 'Profilim va taklif kodi';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • Nusxalash va ulashish';

  @override
  String get drawerShareCardsTitle => 'Ulashish kartalari';

  @override
  String get drawerShareCardsSub => 'Ulashish uchun da\'vat rasmlari';

  @override
  String get drawerTopTenTitle => 'Eng yaxshi 10 talik';

  @override
  String get drawerTopTenSub => 'Shu haftalik peshqadamlar';

  @override
  String get drawerBadgesTitle => 'Nishonlar va yutuqlar';

  @override
  String get drawerBadgesSub => '12 ta nishon sizni kutmoqda';

  @override
  String get drawerSettingsSub => 'Bildirishnoma, joylashuv va mavzu';

  @override
  String get drawerLanguageSub => '10 ta til mavjud';

  @override
  String get drawerAiSub => 'Ibodat va fiqh haqida so\'rang';

  @override
  String get drawerHelpDocTitle => 'Yordamchi hujjati';

  @override
  String get drawerHelpDocSub => 'O\'zgarishlar qo\'llanmasi 📄';

  @override
  String get drawerKidsTitle => 'Bolalar rejimi';

  @override
  String get drawerKidsSub => 'Oddiy hikoyalar va zikrlar';

  @override
  String get drawerWaqfTitle => 'Sadaqai joriya';

  @override
  String get drawerWaqfSub => 'Suv, homiylik va vaqf';

  @override
  String get drawerContributorsTitle => 'Hissa qo\'shuvchilarga rahmat';

  @override
  String get drawerContributorsSub => 'Biz bilan yaxshilik qiluvchilar';

  @override
  String get drawerAboutSub => 'Maqsadimiz va ilova versiyasi';

  @override
  String get drawerAccountSection => 'Hisob';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • Makka';
  }

  @override
  String get drawerGuestSub => 'Itqan mehmoni • Kirish uchun bosing';

  @override
  String get drawerLogout => 'Chiqish';

  @override
  String get drawerLoginHint => 'Virdingizni saqlang va kuzating';

  @override
  String get drawerLogoutHint => 'Ko\'rishguncha';

  @override
  String get drawerFooterVersion => 'Itqan • Islomiy hayot hamrohi v2.5 🕌';

  @override
  String get svcUmrahTitle => 'Umra';

  @override
  String get svcUmrahSub => 'Marosimlar, hisoblagich va duolar';

  @override
  String get svcInheritanceTitle => 'Meros';

  @override
  String get svcInheritanceSub => 'Meros va vorislarni hisoblash';

  @override
  String get smartAdhkarTraveler => 'Musofir';

  @override
  String get smartAdhkarTravelerDesc => 'Safar duolari va zikrlari';

  @override
  String get smartAdhkarSick => 'Bemor';

  @override
  String get smartAdhkarSickDesc => 'Shifo va kasallik duolari';

  @override
  String get smartAdhkarRain => 'Yomg\'ir';

  @override
  String get smartAdhkarRainDesc => 'Yomg\'ir va chaqmoq zikrlari';

  @override
  String get smartAdhkarMosque => 'Masjidda';

  @override
  String get smartAdhkarMosqueDesc => 'Masjidga kirish va chiqish duolari';

  @override
  String get smartAdhkarHome => 'Uyda';

  @override
  String get smartAdhkarHomeDesc => 'Uyga kirish va chiqish zikrlari';

  @override
  String get smartAdhkarSadness => 'G\'amgin yoki xavotirli';

  @override
  String get smartAdhkarSadnessDesc => 'G\'am va tashvishni ketkazish duolari';

  @override
  String get smartAdhkarHeaderDesc =>
      'Hozirgi holatingiz yoki joyingizni tanlang, mos zikr va duolarni ko\'rsatamiz.';

  @override
  String get zakatTabMoney => 'Mablag\'';

  @override
  String get zakatTabCrops => 'Ekinlar';

  @override
  String get zakatTabMinerals => 'Foydali qazilmalar';

  @override
  String get zakatTabLivestock => 'Chorva';

  @override
  String get zakatSelectCurrency => 'Valyutani tanlang (Standart: Yaman riali)';

  @override
  String get waqfYouMakeDiff => 'Siz o\'zgarish yaratmoqdasiz';

  @override
  String get waqfEveryPage =>
      'Har bir o\'qilgan sahifa va tasbeh xayrli iz bo\'lib qoladi.';

  @override
  String get waqfYourStats => 'Haqiqiy statistikangiz:';

  @override
  String get waqfAyahRead => 'O\'qilgan oyatlar';

  @override
  String get waqfKhatmahCompleted => 'Tugallangan xatm';

  @override
  String get waqfTasbihUnit => 'Tasbeh';

  @override
  String get waqfReadAyahBtn => '+ Oyat o\'qish';

  @override
  String get waqfTasbihBtn => '+ Tasbeh';

  @override
  String get waqfFetchError => 'Ma\'lumotlarni yuklashda xatolik';

  @override
  String get waqfConnectionError => 'Aloqa xatosi';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'Topilgan masjidlar ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'Avval yaqinrog\'i';
}
