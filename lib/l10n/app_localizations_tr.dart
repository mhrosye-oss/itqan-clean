// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Itqan';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navQuran => 'Kur\'an';

  @override
  String get navProgress => 'İlerleme';

  @override
  String get navSettings => 'Ayarlar';

  @override
  String get homeGreeting => 'Esselamu Aleykum';

  @override
  String get homeSubtitle => 'Itqan\'a hoş geldiniz';

  @override
  String get homeContinueReading => 'Okumaya Devam Et';

  @override
  String get homeStartReading => 'Fatiha ile Başla';

  @override
  String get homeContinueBtn => 'Devam →';

  @override
  String get homeStartFromBeginning => 'Baştan ١';

  @override
  String get homeLastRead => 'Son Okunan';

  @override
  String get homePracticeMode => 'Alıştırma';

  @override
  String get homeReadMode => 'Okuma';

  @override
  String get homeListenMode => 'Dinleme';

  @override
  String get homeProgressMode => 'İlerleme';

  @override
  String get quranTitle => 'Kur\'an-ı Kerim';

  @override
  String get quranSurahsTab => 'Sureler';

  @override
  String get quranJuzTab => 'Cüzler';

  @override
  String get quranSearchHint => 'Sure ara...';

  @override
  String quranAyahCount(int count) {
    return '$count ayet';
  }

  @override
  String get quranMakki => 'Mekki';

  @override
  String get quranMadani => 'Medeni';

  @override
  String quranJuzLabel(int number) {
    return 'Cüz $number';
  }

  @override
  String get quranReadBtn => 'Oku';

  @override
  String get quranPracticeBtn => 'Alıştırma';

  @override
  String mushafPage(int page) {
    return 'Sayfa $page';
  }

  @override
  String mushafJuz(int number) {
    return 'Cüz $number';
  }

  @override
  String get mushafBookmarkSaved => 'Yer imi kaydedildi ✓';

  @override
  String get mushafBookmarkRemoved => 'Yer imi kaldırıldı';

  @override
  String get mushafJumpToPage => 'Sayfaya git';

  @override
  String get mushafJumpConfirm => 'Git';

  @override
  String get mushafJumpCancel => 'İptal';

  @override
  String get mushafTranslationToggle => 'Tercüme';

  @override
  String get mushafTajweedToggle => 'Tecvid';

  @override
  String get recitationTitle => 'Tilavet';

  @override
  String get recitationListenFirst => 'Önce Dinle';

  @override
  String get recitationRecord => 'Kaydet';

  @override
  String get recitationStop => 'Durdur';

  @override
  String get recitationRetry => 'Tekrar Dene';

  @override
  String get expected_text_label => 'Beklenen Metin';

  @override
  String get retry_button => 'Tekrar Dene';

  @override
  String get save_progress_button => 'İlerlemeyi Kaydet';

  @override
  String get progress_saved_message => 'İlerleme kaydedildi';

  @override
  String get transcript_label => 'Transkript';

  @override
  String get recitationNextAyah => 'Sonraki Ayet →';

  @override
  String get recitationRecording => 'Kaydediliyor';

  @override
  String get recitationProcessing => 'Analiz ediliyor...';

  @override
  String get recitationNextAyahLabel => 'Sonraki Ayet';

  @override
  String get recitationLastAyah => 'Bu son ayettir';

  @override
  String get resultsTitle => 'Sonuçlar';

  @override
  String get resultsOverallScore => 'Genel Puan';

  @override
  String get resultsWordAccuracy => 'Kelime Doğruluğu';

  @override
  String get resultsLetterAccuracy => 'Harf Doğruluğu';

  @override
  String get resultsTajweed => 'Tecvid';

  @override
  String get resultsFluency => 'Akıcılık';

  @override
  String get resultsExcellent => 'Mükemmel! Maşallah';

  @override
  String get resultsGood => 'İyi ilerleme! Devam et';

  @override
  String get resultsNeedsWork => 'Birlikte çalışalım';

  @override
  String get resultsMistakeCards => 'Hatalar';

  @override
  String get resultsHearCorrect => 'Doğrusunu dinle';

  @override
  String get resultsMyAudio => 'Kaydım';

  @override
  String get progressTitle => 'İlerleme';

  @override
  String get progressWeeklySummary => 'Bu Hafta';

  @override
  String get progressSessions => 'oturum';

  @override
  String get progressMinutes => 'dakika';

  @override
  String get progressAvgScore => 'Ort. Puan';

  @override
  String progressStreak(int days) {
    return '$days günlük seri';
  }

  @override
  String get progressActivity => 'Etkinlik';

  @override
  String get progressSurahsMastery => 'Sure Ustalığı';

  @override
  String get progressFocusAreas => 'Gelişim Alanları';

  @override
  String get progressNoData => 'İlerlemenizi görmek için tilavet yapın';

  @override
  String get progressTajweedMastery => 'Tecvid Ustalığı';

  @override
  String get teacher_home_title => 'Akıllı Kur\'an Öğretmeni';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsProfile => 'Profil';

  @override
  String get settingsName => 'Ad';

  @override
  String get settingsLevel => 'Tilavet Seviyesi';

  @override
  String get settingsLevelBeginner => 'Başlangıç';

  @override
  String get settingsLevelIntermediate => 'Orta';

  @override
  String get settingsLevelAdvanced => 'İleri';

  @override
  String get settingsDailyGoal => 'Günlük Hedef';

  @override
  String get settingsQuranDisplay => 'Kur\'an Görünümü';

  @override
  String get settingsScript => 'Yazı Stili';

  @override
  String get settingsFontSize => 'Yazı Boyutu';

  @override
  String get settingsTajweedColors => 'Tecvid Renkleri';

  @override
  String get settingsTranslationLanguage => 'Tercüme Dili';

  @override
  String get settingsAudio => 'Ses';

  @override
  String get settingsQari => 'Kari';

  @override
  String get settingsPlaybackSpeed => 'Oynatma Hızı';

  @override
  String get settingsScoring => 'Puanlama';

  @override
  String get settingsDifficulty => 'Zorluk';

  @override
  String get settingsApp => 'Uygulama';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Dil';

  @override
  String get settingsNotifications => 'Bildirimler';

  @override
  String get settingsAbout => 'Hakkında';

  @override
  String get settingsVersion => 'Sürüm';

  @override
  String get settingsOpenSource => 'Açık Kaynak — MIT Lisansı';

  @override
  String get settingsCredits => 'Veri: quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'Yer İmleri';

  @override
  String get settingsSaveLanguageError => 'Dil kaydedilemedi';

  @override
  String get settingsLangArabic => 'Arapça';

  @override
  String get settingsLangEnglish => 'İngilizce';

  @override
  String get settingsLangFrench => 'Fransızca';

  @override
  String get settingsLangTurkish => 'Türkçe';

  @override
  String get settingsLangUrdu => 'Urduca';

  @override
  String get settingsLangBengali => 'Bengalce';

  @override
  String get settingsLangHindi => 'Hintçe';

  @override
  String get settingsLangSpanish => 'İspanyolca';

  @override
  String get settingsLangIndonesian => 'Endonezce';

  @override
  String get settingsLangUzbek => 'Özbekçe';

  @override
  String get bookmarksTitle => 'Yer İmleri';

  @override
  String get bookmarksEmpty => 'Henüz yer imi yok';

  @override
  String get bookmarksEmptyHint =>
      'Okurken ⊕ simgesine dokunarak yerinizi kaydedin';

  @override
  String bookmarksPageLabel(int page) {
    return 'Sayfa $page';
  }

  @override
  String get timeJustNow => 'az önce';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes dakika önce';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours saat önce';
  }

  @override
  String get timeYesterday => 'dün';

  @override
  String timeDaysAgo(int days) {
    return '$days gün önce';
  }

  @override
  String get errorLoadFailed => 'Yüklenemedi';

  @override
  String get errorRetry => 'Tekrar Dene';

  @override
  String get errorNoInternet => 'İnternet bağlantısı yok';

  @override
  String get onboardingWelcomeTitle => 'Itqan\'a Hoş Geldiniz';

  @override
  String get onboardingWelcomeSubtitle =>
      'Kur\'an tilavetinizi mükemmelleştirin';

  @override
  String get onboardingLevelTitle => 'Seviyeniz nedir?';

  @override
  String get onboardingLevelBeginner => 'Başlangıç — Okumayı öğreniyorum';

  @override
  String get onboardingLevelIntermediate =>
      'Orta — Tecvidimi geliştirmek istiyorum';

  @override
  String get onboardingLevelAdvanced =>
      'İleri — Tilavetimi mükemmelleştirmek istiyorum';

  @override
  String get onboardingGoalTitle => 'Günde kaç dakika?';

  @override
  String get onboardingStartBtn => 'Fatiha ile Başla';

  @override
  String get onboardingContinue => 'Devam';

  @override
  String get wordDetailClose => 'Kapat';

  @override
  String get wordDetailYouSaid => 'Söylediğiniz';

  @override
  String get wordDetailCorrect => 'Doğrusu';

  @override
  String get wordDetailTajweedRule => 'Tecvid Kuralı';

  @override
  String get wordDetailPracticeAyah => 'Bu ayeti çalış';

  @override
  String get aboutTitle => 'Hakkında';

  @override
  String get aboutWhoWeAre => 'Hakkımızda';

  @override
  String get aboutContact => 'İletişim';

  @override
  String get aboutWhatsapp => 'WhatsApp';

  @override
  String get aboutEmail => 'E-posta';

  @override
  String get adhkarMorning => 'Sabah Zikirleri';

  @override
  String get adhkarEvening => 'Akşam Zikirleri';

  @override
  String get adhkarSleep => 'Uyku Zikirleri';

  @override
  String get adhkarRepeatCount => 'Tekrar sayısı';

  @override
  String get duasTitle => 'Dualar';

  @override
  String get duasCopied => 'Dua kopyalandı';

  @override
  String get smartAdhkarTitle => 'Akıllı Zikirler';

  @override
  String get aiChatTitle => 'Yapay Zeka Asistanı';

  @override
  String get aiChatHint => 'Sorunuzu yazın...';

  @override
  String get aiChatSend => 'Gönder';

  @override
  String get audioQuranTitle => 'Sesli Kur\'an';

  @override
  String get audioQuranSearchHint => 'Sure ara...';

  @override
  String get audioQuranSearchTooltip => 'Ara';

  @override
  String get loginEmail => 'E-posta';

  @override
  String get loginPassword => 'Şifre';

  @override
  String get loginSignIn => 'Giriş Yap';

  @override
  String get loginOr => 'veya';

  @override
  String get registerTitle => 'Hesap Oluştur';

  @override
  String get registerFullName => 'Ad Soyad';

  @override
  String get registerEmail => 'E-posta';

  @override
  String get registerPhone => 'Telefon Numarası';

  @override
  String get registerPassword => 'Şifre';

  @override
  String get registerReferralCode => 'Davet Kodu';

  @override
  String get registerValidation => 'Lütfen tüm alanları doldurun';

  @override
  String get registerGoogleError => 'Google ile giriş yapılamadı';

  @override
  String get registerError => 'Hesap oluşturulamadı';

  @override
  String get registerNotifError => 'Bildirimler etkinleştirilemedi';

  @override
  String get prayerTimesTitle => 'Namaz Vakitleri';

  @override
  String get prayerFajr => 'İmsak';

  @override
  String get prayerDhuhr => 'Öğle';

  @override
  String get prayerAsr => 'İkindi';

  @override
  String get prayerMaghrib => 'Akşam';

  @override
  String get prayerIsha => 'Yatsı';

  @override
  String get prayerSunrise => 'Güneş';

  @override
  String get qiblaTitle => 'Kıble';

  @override
  String get qiblaDirection => 'Kıble Yönü';

  @override
  String get qiblaLoading => 'Yön belirleniyor...';

  @override
  String get qiblaError => 'Kıble yönü belirlenemedi';

  @override
  String get nearbyMosquesTitle => 'Yakındaki Camiler';

  @override
  String get nearbyMosquesLoading => 'Camiler aranıyor...';

  @override
  String get nearbyMosquesError => 'Camiler yüklenemedi';

  @override
  String get nearbyMosquesEmpty => 'Yakında cami bulunamadı';

  @override
  String get hijriCalendarTitle => 'Hicri Takvim';

  @override
  String get tasbihTitle => 'Tesbih';

  @override
  String get tasbihReset => 'Sıfırla';

  @override
  String get tasbihResetConfirm => 'Sayacı sıfırlamak istiyor musunuz?';

  @override
  String get tasbihResetYes => 'Evet';

  @override
  String get tasbihResetCancel => 'İptal';

  @override
  String get tafsirTitle => 'Tefsir';

  @override
  String get tafsirNoSurahs => 'Sure bulunamadı';

  @override
  String get tafsirNoAyahs => 'Ayet bulunamadı';

  @override
  String get tafsirRetry => 'Tekrar Dene';

  @override
  String get zakatTitle => 'Zekât Hesaplayıcı';

  @override
  String get zakatCurrency => 'Para Birimi';

  @override
  String get zakatWaterMethod => 'Sulama Yöntemi';

  @override
  String get zakatRain => 'Yağmur suyu';

  @override
  String get zakatCost => 'Masraflı';

  @override
  String get waqfTitle => 'Vakıf';

  @override
  String get waqfSubtitle => 'Vakıf Bağışı';

  @override
  String get waqfStats => 'Vakıf İstatistikleri';

  @override
  String get sacredPlacesTitle => 'Kutsal Yerler';

  @override
  String get sacredPlacesComingSoon => 'Yakında...';

  @override
  String get tajweedLessonsTitle => 'Tecvid Dersleri';

  @override
  String get tajweedMushafTooltip => 'Mushaf\'ı Aç';

  @override
  String get hadithadTitle => 'Hadis-i Şerifler';

  @override
  String get loginSessionExpired =>
      'Oturumunuz sona erdi. Lütfen tekrar giriş yapın.';

  @override
  String get loginRestoreCredentialsError =>
      'Kayıtlı giriş bilgileri geri yüklenemedi.';

  @override
  String get loginEnterEmailPassword => 'E-posta ve şifrenizi girin.';

  @override
  String loginGoogleFailed(String message) {
    return 'Google ile giriş başarısız: $message';
  }

  @override
  String get loginGoogleSuccess => 'Google ile giriş başarılı.';

  @override
  String loginGoogleError(String error) {
    return 'Google ile giriş sırasında hata oluştu: $error';
  }

  @override
  String get loginNotifDisabled => 'Cihaz bildirimleri etkinleştirilemedi.';

  @override
  String loginNotifError(String error) {
    return 'Bu cihaz bildirimler için kaydedilemedi: $error';
  }

  @override
  String get loginSubtitle => 'Kur\'an tilavetinizi mükemmelleştirin';

  @override
  String get loginTitle => 'Giriş Yap';

  @override
  String get loginRememberMe => 'Beni hatırla';

  @override
  String get loginCreateAccount => 'Hesap oluştur';

  @override
  String get loginContinueAsGuest => 'Misafir olarak devam et';

  @override
  String get navPrayer => 'Namaz';

  @override
  String get navTasbih => 'Tesbih';

  @override
  String get navMore => 'Daha fazla';

  @override
  String get prayerBannerLive => 'Canlı';

  @override
  String prayerBannerRemaining(String time) {
    return 'Ezana kalan süre $time';
  }

  @override
  String get unitSecond => 'Sn';

  @override
  String get unitMinute => 'Dk';

  @override
  String get unitHour => 'Sa';

  @override
  String get prayerBannerTimetable => 'Vakitler';

  @override
  String get prayerBannerListenAdhan => 'Ezanı Dinle';

  @override
  String get prayerBannerStopAdhan => 'Ezanı Durdur';

  @override
  String prayerBannerAdhanError(String error) {
    return 'Ezan çalınamadı: $error';
  }

  @override
  String get homeDailySpace => 'Günlük Alanınız';

  @override
  String get homeViewAll => 'Tümünü gör';

  @override
  String get homeAllServices => 'Tüm İslami Hizmetler';

  @override
  String homeServicesCount(int count) {
    return '$count hizmet';
  }

  @override
  String get homeSearchServicesHint => 'Hizmet, sure veya zikir ara...';

  @override
  String get homeNoMatchingServices => 'Aramanızla eşleşen hizmet yok';

  @override
  String get homeFooterMotivation =>
      'Her gün atılan küçük bir adım büyük bir etki yaratır';

  @override
  String get homeDailyWirdTag => 'Günlük Vird';

  @override
  String get homeSampleSurah => 'Kehf Suresi';

  @override
  String get homeSamplePageProgress => 'Sayfa 293 / 604 • Hizb 30';

  @override
  String get homeContinueReadingShort => 'Okumaya devam et';

  @override
  String get homeQuranTeacherTitle => 'Kur\'an Öğretmeni';

  @override
  String get homeQuranTeacherSub => 'Ezberle, dinlet ve tekrar et';

  @override
  String get homeTasbihSubSample => 'Sübhanallah 33/100';

  @override
  String get homeAdhkarEveningSub => '5\'ten 2\'si tamamlandı';

  @override
  String get homeDuaOfDay => 'Günün Duası';

  @override
  String get homeDuaOfDaySub => 'Kolaylık ve ferahlık duası';

  @override
  String get homeEveningAdhkarFortress => 'Günlük sığınağınız ve huzur';

  @override
  String get svcPrayerSub => 'Ezan ve namaz vakitleri';

  @override
  String get svcMushafTitle => 'Mushaf-ı Şerif';

  @override
  String get svcMushafSub => 'Ayetleri oku ve tefekkür et';

  @override
  String get svcQiblaSub => 'Hassas kıble yönü';

  @override
  String get svcTasbihSub => 'Zikir ve istiğfar sayacı';

  @override
  String get svcAdhkarTitle => 'Zikirler ve Dualar';

  @override
  String get svcAdhkarSub => 'Sabah, akşam ve dualar';

  @override
  String get svcHadithTitle => 'Günün Hadisi';

  @override
  String get svcHadithSub => 'Hadis-i şerifler';

  @override
  String get svcZakatSub => 'Mal zekatını hesapla';

  @override
  String get svcCalendarSub => 'Önemli günler ve eyyam-ı biyd';

  @override
  String get svcPrayerScheduleTitle => 'Namaz Takvimi';

  @override
  String get svcPrayerScheduleSub => 'Aylık namaz vakitleri';

  @override
  String get svcNearbyMosquesSub => 'En yakın camiyi bul';

  @override
  String get svcFastingTitle => 'Oruç';

  @override
  String get svcFastingSub => 'İmsak, iftar ve hatırlatma';

  @override
  String get svcHajjTitle => 'Hac ve Umre';

  @override
  String get svcHajjSub => 'Adımlar ve menasik';

  @override
  String get svcRuqyahTitle => 'Korunma ve Rukye';

  @override
  String get svcRuqyahSub => 'Korunma zikir ve duaları';

  @override
  String get svcAsmaTitle => 'Esmaül Hüsna';

  @override
  String get svcAsmaSub => '99 isim ve açıklamaları';

  @override
  String get svcSeerahTitle => 'Siyer-i Nebi';

  @override
  String get svcSeerahSub => 'Nurlu siyer durakları';

  @override
  String get svcPrayerGuideTitle => 'Namaz Öğrenimi';

  @override
  String get svcPrayerGuideSub => 'Herkes için adım adım';

  @override
  String get svcWaqfTitle => 'Sadaka ve Vakıf';

  @override
  String get svcWaqfSub => 'İyilik ve infak kapıları';

  @override
  String get svcAudioSub => 'Kârilerden tilavetler';

  @override
  String get svcDuasTitle => 'Seçkin Dualar';

  @override
  String get svcDuasSub => 'Sahih ve kapsamlı dualar';

  @override
  String get svcSettingsSub => 'Uygulamayı özelleştir';

  @override
  String get svcScreenshotTitle => 'Kart Paylaşımı 📸';

  @override
  String get svcScreenshotSub => 'Kart ve ayet paylaş';

  @override
  String get svcAiDocTitle => 'Asistan Rehberi 📄';

  @override
  String get svcAiDocSub => 'Yapay zeka rehberi';

  @override
  String get settingsThemeLight => 'Açık';

  @override
  String settingsPrayerNotifError(String error) {
    return 'Namaz bildirimleri ayarlanamadı: $error';
  }

  @override
  String get settingsViewSourceGithub => 'Kaynak kodunu GitHub\'da görüntüle';

  @override
  String get drawerDefaultUser => 'Abdullah';

  @override
  String get drawerDefaultSubtitle => 'Seviye 7 • Arayıcı • 860 puan';

  @override
  String get drawerMainNav => 'Ana Menü';

  @override
  String get drawerHomeSub => 'Günlük takip paneli';

  @override
  String get drawerScreenshotTitle => 'Ekran Görüntüsü';

  @override
  String get drawerScreenshotSub => 'Tam sayfa görüntüsü 📸';

  @override
  String get drawerCirclesTitle => 'Halkalarım';

  @override
  String get drawerCirclesSub => 'Aile ve arkadaş halkaları';

  @override
  String get drawerTasksTitle => 'Halka Görevlerim';

  @override
  String get drawerTasksSub => '9 görevden 4\'ü tamamlandı';

  @override
  String get drawerInvitationsTitle => 'Davetiyelerim';

  @override
  String get drawerInvitationsSub => 'Sevdiklerinizi davet edin';

  @override
  String get drawerFazakkirTitle => 'Fezekkir';

  @override
  String get drawerFazakkirSub => 'Akıllı kişisel hatırlatıcı';

  @override
  String get drawerNearbyMosquesSub => 'Camileri ve namaz vakitlerini bul';

  @override
  String get drawerPrayerNotifTitle => 'Namaz Vakti Bildirimleri';

  @override
  String get drawerPrayerNotifSub => 'Ezan ve 5 vakit namaz uyarısı';

  @override
  String get drawerSysNotifTitle => 'Sistem ve Mesaj Bildirimleri';

  @override
  String get drawerSysNotifSub => 'Sistem mesajları ve halka görevleri';

  @override
  String get drawerItqanWorldTitle => 'Itqan Dünyası';

  @override
  String get drawerItqanWorldSub => '20 Görev • Puan topla';

  @override
  String get drawerProfileRefTitle => 'Profilim ve Davet Kodu';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • Kopyala ve paylaş';

  @override
  String get drawerShareCardsTitle => 'Paylaşım Kartları';

  @override
  String get drawerShareCardsSub => 'Paylaşılacak davet görselleri';

  @override
  String get drawerTopTenTitle => 'İlk 10 Sıralama';

  @override
  String get drawerTopTenSub => 'Bu haftanın lider tablosu';

  @override
  String get drawerBadgesTitle => 'Rozetler ve Başarılar';

  @override
  String get drawerBadgesSub => '12 rozet sizi bekliyor';

  @override
  String get drawerSettingsSub => 'Bildirimler, konum ve tema';

  @override
  String get drawerLanguageSub => '10 dil destekleniyor';

  @override
  String get drawerAiSub => 'İbadet ve fıkıh hakkında sor';

  @override
  String get drawerHelpDocTitle => 'Asistan Rehberi';

  @override
  String get drawerHelpDocSub => 'Değişiklik rehberi 📄';

  @override
  String get drawerKidsTitle => 'Çocuk Modu';

  @override
  String get drawerKidsSub => 'Basit hikayeler ve zikirler';

  @override
  String get drawerWaqfTitle => 'Sadaka-i Cariye';

  @override
  String get drawerWaqfSub => 'Su, kefalet ve vakıf';

  @override
  String get drawerContributorsTitle => 'Katkıda Bulunanlara Teşekkürler';

  @override
  String get drawerContributorsSub => 'Bizimle iyilik yapanlar';

  @override
  String get drawerAboutSub => 'Vizyonumuz ve sürüm';

  @override
  String get drawerAccountSection => 'Hesap';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • Mekke';
  }

  @override
  String get drawerGuestSub => 'Itqan Misafiri • Giriş için dokunun';

  @override
  String get drawerLogout => 'Çıkış yap';

  @override
  String get drawerLoginHint => 'Virdini kaydet ve görevleri takip et';

  @override
  String get drawerLogoutHint => 'Görüşmek üzere';

  @override
  String get drawerFooterVersion => 'Itqan • İslami Yaşam Rehberi v2.5 🕌';

  @override
  String get svcUmrahTitle => 'Umre';

  @override
  String get svcUmrahSub => 'Menasik, sayaçlar ve dualar';

  @override
  String get svcInheritanceTitle => 'Miras Hesaplama';

  @override
  String get svcInheritanceSub => 'Tereke ve mirasçı hesabı';

  @override
  String get smartAdhkarTraveler => 'Yolcu';

  @override
  String get smartAdhkarTravelerDesc => 'Yolculuk duaları ve zikirleri';

  @override
  String get smartAdhkarSick => 'Hasta';

  @override
  String get smartAdhkarSickDesc => 'Şifa ve hastalık duaları';

  @override
  String get smartAdhkarRain => 'Yağmur';

  @override
  String get smartAdhkarRainDesc => 'Yağmur ve gök gürültüsü duaları';

  @override
  String get smartAdhkarMosque => 'Camide';

  @override
  String get smartAdhkarMosqueDesc => 'Camiye giriş ve çıkış duaları';

  @override
  String get smartAdhkarHome => 'Evde';

  @override
  String get smartAdhkarHomeDesc => 'Eve giriş ve çıkış duaları';

  @override
  String get smartAdhkarSadness => 'Hüzünlü veya Kederli';

  @override
  String get smartAdhkarSadnessDesc => 'Keder ve hüznü giderme duaları';

  @override
  String get smartAdhkarHeaderDesc =>
      'Mevcut durumunuzu veya konumunuzu seçin, uygun zikir ve duaları gösterelim.';

  @override
  String get zakatTabMoney => 'Para';

  @override
  String get zakatTabCrops => 'Ziraat';

  @override
  String get zakatTabMinerals => 'Madenler';

  @override
  String get zakatTabLivestock => 'Hayvancılık';

  @override
  String get zakatSelectCurrency => 'Para birimi seçin (Varsayılan: YER)';

  @override
  String get waqfYouMakeDiff => 'Bir fark yaratıyorsunuz';

  @override
  String get waqfEveryPage =>
      'Okuduğunuz her sayfa ve her tesbih hayırlı bir iz olarak yazılır.';

  @override
  String get waqfYourStats => 'Gerçek İstatistikleriniz:';

  @override
  String get waqfAyahRead => 'Okunan Ayet';

  @override
  String get waqfKhatmahCompleted => 'Tamamlanan Hatim';

  @override
  String get waqfTasbihUnit => 'Tesbih';

  @override
  String get waqfReadAyahBtn => '+ Ayet Oku';

  @override
  String get waqfTasbihBtn => '+ Tesbih';

  @override
  String get waqfFetchError => 'Veri çekme hatası';

  @override
  String get waqfConnectionError => 'Bağlantı hatası';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'Bulunan Camiler ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'Önce en yakın';
}
