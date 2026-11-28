// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Itqan';

  @override
  String get navHome => 'Beranda';

  @override
  String get navQuran => 'Quran';

  @override
  String get navProgress => 'Kemajuan';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get homeGreeting => 'Assalamu Alaikum';

  @override
  String get homeSubtitle => 'Selamat datang di Itqan';

  @override
  String get homeContinueReading => 'Lanjutkan Membaca';

  @override
  String get homeStartReading => 'Mulai dengan Al-Fatihah';

  @override
  String get homeContinueBtn => 'Lanjutkan →';

  @override
  String get homeStartFromBeginning => 'Dari awal ١';

  @override
  String get homeLastRead => 'Terakhir Dibaca';

  @override
  String get homePracticeMode => 'Latihan';

  @override
  String get homeReadMode => 'Membaca';

  @override
  String get homeListenMode => 'Mendengar';

  @override
  String get homeProgressMode => 'Kemajuan';

  @override
  String get quranTitle => 'Al-Quran Al-Karim';

  @override
  String get quranSurahsTab => 'Surah';

  @override
  String get quranJuzTab => 'Juz';

  @override
  String get quranSearchHint => 'Cari surah...';

  @override
  String quranAyahCount(int count) {
    return '$count ayat';
  }

  @override
  String get quranMakki => 'Makkiyah';

  @override
  String get quranMadani => 'Madaniyah';

  @override
  String quranJuzLabel(int number) {
    return 'Juz $number';
  }

  @override
  String get quranReadBtn => 'Baca';

  @override
  String get quranPracticeBtn => 'Latihan';

  @override
  String mushafPage(int page) {
    return 'Halaman $page';
  }

  @override
  String mushafJuz(int number) {
    return 'Juz $number';
  }

  @override
  String get mushafBookmarkSaved => 'Penanda tersimpan ✓';

  @override
  String get mushafBookmarkRemoved => 'Penanda dihapus';

  @override
  String get mushafJumpToPage => 'Ke halaman';

  @override
  String get mushafJumpConfirm => 'Pergi';

  @override
  String get mushafJumpCancel => 'Batal';

  @override
  String get mushafTranslationToggle => 'Terjemahan';

  @override
  String get mushafTajweedToggle => 'Tajwid';

  @override
  String get recitationTitle => 'Tilawah';

  @override
  String get recitationListenFirst => 'Dengarkan Dulu';

  @override
  String get recitationRecord => 'Rekam';

  @override
  String get recitationStop => 'Berhenti';

  @override
  String get recitationRetry => 'Coba Lagi';

  @override
  String get expected_text_label => 'Teks yang Diharapkan';

  @override
  String get retry_button => 'Coba Lagi';

  @override
  String get save_progress_button => 'Simpan Kemajuan';

  @override
  String get progress_saved_message => 'Kemajuan tersimpan';

  @override
  String get transcript_label => 'Transkrip';

  @override
  String get recitationNextAyah => 'Ayat Selanjutnya →';

  @override
  String get recitationRecording => 'Merekam';

  @override
  String get recitationProcessing => 'Menganalisis...';

  @override
  String get recitationNextAyahLabel => 'Ayat Selanjutnya';

  @override
  String get recitationLastAyah => 'Ini ayat terakhir';

  @override
  String get resultsTitle => 'Hasil';

  @override
  String get resultsOverallScore => 'Skor Keseluruhan';

  @override
  String get resultsWordAccuracy => 'Akurasi Kata';

  @override
  String get resultsLetterAccuracy => 'Akurasi Huruf';

  @override
  String get resultsTajweed => 'Tajwid';

  @override
  String get resultsFluency => 'Kelancaran';

  @override
  String get resultsExcellent => 'Luar biasa! Masyaa Allah';

  @override
  String get resultsGood => 'Kemajuan bagus! Terus semangat';

  @override
  String get resultsNeedsWork => 'Mari kita tingkatkan bersama';

  @override
  String get resultsMistakeCards => 'Kesalahan';

  @override
  String get resultsHearCorrect => 'Dengar yang benar';

  @override
  String get resultsMyAudio => 'Rekaman saya';

  @override
  String get progressTitle => 'Kemajuan';

  @override
  String get progressWeeklySummary => 'Minggu Ini';

  @override
  String get progressSessions => 'sesi';

  @override
  String get progressMinutes => 'menit';

  @override
  String get progressAvgScore => 'Skor rata-rata';

  @override
  String progressStreak(int days) {
    return 'Beruntun $days hari';
  }

  @override
  String get progressActivity => 'Aktivitas';

  @override
  String get progressSurahsMastery => 'Penguasaan Surah';

  @override
  String get progressFocusAreas => 'Area Peningkatan';

  @override
  String get progressNoData => 'Mulai tilawah untuk melihat kemajuan Anda';

  @override
  String get progressTajweedMastery => 'Penguasaan Tajwid';

  @override
  String get teacher_home_title => 'Guru Al-Quran Pintar';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsProfile => 'Profil';

  @override
  String get settingsName => 'Nama';

  @override
  String get settingsLevel => 'Tingkat Tilawah';

  @override
  String get settingsLevelBeginner => 'Pemula';

  @override
  String get settingsLevelIntermediate => 'Menengah';

  @override
  String get settingsLevelAdvanced => 'Lanjutan';

  @override
  String get settingsDailyGoal => 'Target Harian';

  @override
  String get settingsQuranDisplay => 'Tampilan Al-Quran';

  @override
  String get settingsScript => 'Jenis Tulisan';

  @override
  String get settingsFontSize => 'Ukuran Font';

  @override
  String get settingsTajweedColors => 'Warna Tajwid';

  @override
  String get settingsTranslationLanguage => 'Bahasa Terjemahan';

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsQari => 'Qari';

  @override
  String get settingsPlaybackSpeed => 'Kecepatan Putar';

  @override
  String get settingsScoring => 'Penilaian';

  @override
  String get settingsDifficulty => 'Tingkat Kesulitan';

  @override
  String get settingsApp => 'Aplikasi';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get settingsNotifications => 'Notifikasi';

  @override
  String get settingsAbout => 'Tentang';

  @override
  String get settingsVersion => 'Versi';

  @override
  String get settingsOpenSource => 'Sumber Terbuka — Lisensi MIT';

  @override
  String get settingsCredits => 'Data: quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'Penanda';

  @override
  String get settingsSaveLanguageError => 'Bahasa tidak dapat disimpan';

  @override
  String get settingsLangArabic => 'Arab';

  @override
  String get settingsLangEnglish => 'Inggris';

  @override
  String get settingsLangFrench => 'Prancis';

  @override
  String get settingsLangTurkish => 'Turki';

  @override
  String get settingsLangUrdu => 'Urdu';

  @override
  String get settingsLangBengali => 'Bengali';

  @override
  String get settingsLangHindi => 'Hindi';

  @override
  String get settingsLangSpanish => 'Spanyol';

  @override
  String get settingsLangIndonesian => 'Indonesia';

  @override
  String get settingsLangUzbek => 'Uzbek';

  @override
  String get bookmarksTitle => 'Penanda';

  @override
  String get bookmarksEmpty => 'Belum ada penanda';

  @override
  String get bookmarksEmptyHint =>
      'Ketuk ⊕ saat membaca untuk menyimpan posisi Anda';

  @override
  String bookmarksPageLabel(int page) {
    return 'Halaman $page';
  }

  @override
  String get timeJustNow => 'baru saja';

  @override
  String timeMinutesAgo(int minutes) {
    return '$minutes menit lalu';
  }

  @override
  String timeHoursAgo(int hours) {
    return '$hours jam lalu';
  }

  @override
  String get timeYesterday => 'kemarin';

  @override
  String timeDaysAgo(int days) {
    return '$days hari lalu';
  }

  @override
  String get errorLoadFailed => 'Gagal memuat';

  @override
  String get errorRetry => 'Coba Lagi';

  @override
  String get errorNoInternet => 'Tidak ada koneksi internet';

  @override
  String get onboardingWelcomeTitle => 'Selamat Datang di Itqan';

  @override
  String get onboardingWelcomeSubtitle => 'Sempurnakan bacaan Al-Quran Anda';

  @override
  String get onboardingLevelTitle => 'Apa level Anda?';

  @override
  String get onboardingLevelBeginner => 'Pemula — Sedang belajar membaca';

  @override
  String get onboardingLevelIntermediate =>
      'Menengah — Ingin memperbaiki tajwid';

  @override
  String get onboardingLevelAdvanced =>
      'Lanjutan — Ingin menyempurnakan tilawah';

  @override
  String get onboardingGoalTitle => 'Berapa menit per hari?';

  @override
  String get onboardingStartBtn => 'Mulai dengan Al-Fatihah';

  @override
  String get onboardingContinue => 'Lanjutkan';

  @override
  String get wordDetailClose => 'Tutup';

  @override
  String get wordDetailYouSaid => 'Yang Anda ucapkan';

  @override
  String get wordDetailCorrect => 'Yang benar';

  @override
  String get wordDetailTajweedRule => 'Aturan Tajwid';

  @override
  String get wordDetailPracticeAyah => 'Latih ayat ini';

  @override
  String get aboutTitle => 'Tentang Aplikasi';

  @override
  String get aboutWhoWeAre => 'Tentang Kami';

  @override
  String get aboutContact => 'Kontak';

  @override
  String get aboutWhatsapp => 'WhatsApp';

  @override
  String get aboutEmail => 'Email';

  @override
  String get adhkarMorning => 'Dzikir Pagi';

  @override
  String get adhkarEvening => 'Dzikir Sore';

  @override
  String get adhkarSleep => 'Dzikir Tidur';

  @override
  String get adhkarRepeatCount => 'Jumlah pengulangan';

  @override
  String get duasTitle => 'Doa-doa';

  @override
  String get duasCopied => 'Doa disalin';

  @override
  String get smartAdhkarTitle => 'Dzikir Pintar';

  @override
  String get aiChatTitle => 'Asisten AI';

  @override
  String get aiChatHint => 'Tulis pertanyaan Anda...';

  @override
  String get aiChatSend => 'Kirim';

  @override
  String get audioQuranTitle => 'Quran Audio';

  @override
  String get audioQuranSearchHint => 'Cari surah...';

  @override
  String get audioQuranSearchTooltip => 'Cari';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Kata Sandi';

  @override
  String get loginSignIn => 'Masuk';

  @override
  String get loginOr => 'atau';

  @override
  String get registerTitle => 'Buat Akun';

  @override
  String get registerFullName => 'Nama Lengkap';

  @override
  String get registerEmail => 'Email';

  @override
  String get registerPhone => 'Nomor Telepon';

  @override
  String get registerPassword => 'Kata Sandi';

  @override
  String get registerReferralCode => 'Kode Referral';

  @override
  String get registerValidation => 'Silakan lengkapi semua kolom';

  @override
  String get registerGoogleError => 'Gagal masuk dengan Google';

  @override
  String get registerError => 'Gagal membuat akun';

  @override
  String get registerNotifError => 'Gagal mengaktifkan notifikasi';

  @override
  String get prayerTimesTitle => 'Waktu Sholat';

  @override
  String get prayerFajr => 'Subuh';

  @override
  String get prayerDhuhr => 'Dzuhur';

  @override
  String get prayerAsr => 'Ashar';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isya';

  @override
  String get prayerSunrise => 'Terbit';

  @override
  String get qiblaTitle => 'Kiblat';

  @override
  String get qiblaDirection => 'Arah Kiblat';

  @override
  String get qiblaLoading => 'Menentukan arah...';

  @override
  String get qiblaError => 'Tidak dapat menentukan arah kiblat';

  @override
  String get nearbyMosquesTitle => 'Masjid Terdekat';

  @override
  String get nearbyMosquesLoading => 'Mencari masjid...';

  @override
  String get nearbyMosquesError => 'Gagal memuat masjid';

  @override
  String get nearbyMosquesEmpty => 'Tidak ada masjid terdekat';

  @override
  String get hijriCalendarTitle => 'Kalender Hijriyah';

  @override
  String get tasbihTitle => 'Tasbih';

  @override
  String get tasbihReset => 'Reset';

  @override
  String get tasbihResetConfirm => 'Apakah Anda ingin mereset penghitung?';

  @override
  String get tasbihResetYes => 'Ya';

  @override
  String get tasbihResetCancel => 'Batal';

  @override
  String get tafsirTitle => 'Tafsir';

  @override
  String get tafsirNoSurahs => 'Tidak ada surah';

  @override
  String get tafsirNoAyahs => 'Tidak ada ayat';

  @override
  String get tafsirRetry => 'Coba Lagi';

  @override
  String get zakatTitle => 'Kalkulator Zakat';

  @override
  String get zakatCurrency => 'Mata Uang';

  @override
  String get zakatWaterMethod => 'Metode Irigasi';

  @override
  String get zakatRain => 'Air hujan';

  @override
  String get zakatCost => 'Biaya';

  @override
  String get waqfTitle => 'Wakaf';

  @override
  String get waqfSubtitle => 'Donasi Wakaf';

  @override
  String get waqfStats => 'Statistik Wakaf';

  @override
  String get sacredPlacesTitle => 'Tempat Suci';

  @override
  String get sacredPlacesComingSoon => 'Segera hadir...';

  @override
  String get tajweedLessonsTitle => 'Pelajaran Tajwid';

  @override
  String get tajweedMushafTooltip => 'Buka Mushaf';

  @override
  String get hadithadTitle => 'Hadits Nabi';

  @override
  String get loginSessionExpired =>
      'Sesi Anda telah berakhir. Silakan masuk kembali.';

  @override
  String get loginRestoreCredentialsError =>
      'Tidak dapat memulihkan data masuk tersimpan.';

  @override
  String get loginEnterEmailPassword => 'Masukkan email dan kata sandi Anda.';

  @override
  String loginGoogleFailed(String message) {
    return 'Gagal masuk dengan Google: $message';
  }

  @override
  String get loginGoogleSuccess => 'Berhasil masuk dengan Google.';

  @override
  String loginGoogleError(String error) {
    return 'Terjadi kesalahan saat masuk dengan Google: $error';
  }

  @override
  String get loginNotifDisabled =>
      'Tidak dapat mengaktifkan notifikasi perangkat.';

  @override
  String loginNotifError(String error) {
    return 'Tidak dapat mendaftarkan perangkat ini untuk notifikasi: $error';
  }

  @override
  String get loginSubtitle => 'Sempurnakan bacaan Al-Quran Anda';

  @override
  String get loginTitle => 'Masuk';

  @override
  String get loginRememberMe => 'Ingat saya';

  @override
  String get loginCreateAccount => 'Buat akun';

  @override
  String get loginContinueAsGuest => 'Lanjutkan sebagai tamu';

  @override
  String get navPrayer => 'Salat';

  @override
  String get navTasbih => 'Tasbih';

  @override
  String get navMore => 'Lainnya';

  @override
  String get prayerBannerLive => 'Langsung';

  @override
  String prayerBannerRemaining(String time) {
    return 'Tersisa menuju Azan $time';
  }

  @override
  String get unitSecond => 'Detik';

  @override
  String get unitMinute => 'Menit';

  @override
  String get unitHour => 'Jam';

  @override
  String get prayerBannerTimetable => 'Jadwal';

  @override
  String get prayerBannerListenAdhan => 'Dengar Azan';

  @override
  String get prayerBannerStopAdhan => 'Hentikan Azan';

  @override
  String prayerBannerAdhanError(String error) {
    return 'Gagal memutar Azan: $error';
  }

  @override
  String get homeDailySpace => 'Ruang Harian Anda';

  @override
  String get homeViewAll => 'Lihat semua';

  @override
  String get homeAllServices => 'Semua Layanan Islami';

  @override
  String homeServicesCount(int count) {
    return '$count layanan';
  }

  @override
  String get homeSearchServicesHint => 'Cari layanan, surah, atau zikir...';

  @override
  String get homeNoMatchingServices =>
      'Tidak ada layanan yang cocok dengan pencarian Anda';

  @override
  String get homeFooterMotivation =>
      'Langkah kecil setiap hari memberi dampak besar';

  @override
  String get homeDailyWirdTag => 'Wirid Harian';

  @override
  String get homeSampleSurah => 'Surah Al-Kahfi';

  @override
  String get homeSamplePageProgress => 'Halaman 293 dari 604 • Hizb 30';

  @override
  String get homeContinueReadingShort => 'Lanjutkan membaca';

  @override
  String get homeQuranTeacherTitle => 'Guru Al-Qur\'an';

  @override
  String get homeQuranTeacherSub => 'Hafal, setor & murojaah';

  @override
  String get homeTasbihSubSample => 'Subhanallah 33/100';

  @override
  String get homeAdhkarEveningSub => '2 dari 5 selesai';

  @override
  String get homeDuaOfDay => 'Doa Hari Ini';

  @override
  String get homeDuaOfDaySub => 'Doa kemudahan dan kelapangan';

  @override
  String get homeEveningAdhkarFortress => 'Benteng harian & ketenangan';

  @override
  String get svcPrayerSub => 'Jadwal azan dan salat';

  @override
  String get svcMushafTitle => 'Mushaf Al-Qur\'an';

  @override
  String get svcMushafSub => 'Baca & tadaburi ayat';

  @override
  String get svcQiblaSub => 'Penentu arah kiblat akurat';

  @override
  String get svcTasbihSub => 'Penghitung tasbih & istigfar';

  @override
  String get svcAdhkarTitle => 'Zikir & Doa';

  @override
  String get svcAdhkarSub => 'Pagi, petang & doa';

  @override
  String get svcHadithTitle => 'Hadis Hari Ini';

  @override
  String get svcHadithSub => 'Hadis-hadis Nabi';

  @override
  String get svcZakatSub => 'Hitung zakat harta';

  @override
  String get svcCalendarSub => 'Hari besar & ayyamul bidh';

  @override
  String get svcPrayerScheduleTitle => 'Jadwal Salat Bulanan';

  @override
  String get svcPrayerScheduleSub => 'Jadwal waktu bulanan';

  @override
  String get svcNearbyMosquesSub => 'Temukan masjid terdekat';

  @override
  String get svcFastingTitle => 'Puasa';

  @override
  String get svcFastingSub => 'Imsak, buka & pengingat';

  @override
  String get svcHajjTitle => 'Haji & Umrah';

  @override
  String get svcHajjSub => 'Langkah & manasik';

  @override
  String get svcRuqyahTitle => 'Perlindungan & Ruqyah';

  @override
  String get svcRuqyahSub => 'Zikir dan doa perlindungan';

  @override
  String get svcAsmaTitle => 'Asmaul Husna';

  @override
  String get svcAsmaSub => '99 Nama & maknanya';

  @override
  String get svcSeerahTitle => 'Sirah Nabawiyah';

  @override
  String get svcSeerahSub => 'Kisah perjalanan Nabi';

  @override
  String get svcPrayerGuideTitle => 'Belajar Salat';

  @override
  String get svcPrayerGuideSub => 'Langkah demi langkah';

  @override
  String get svcWaqfTitle => 'Sedekah & Wakaf';

  @override
  String get svcWaqfSub => 'Pintu kebaikan & berbagi';

  @override
  String get svcAudioSub => 'Tilawah para qari';

  @override
  String get svcDuasTitle => 'Doa Pilihan';

  @override
  String get svcDuasSub => 'Doa ma\'tsur & lengkap';

  @override
  String get svcSettingsSub => 'Sesuaikan aplikasi';

  @override
  String get svcScreenshotTitle => 'Kartu Bagikan 📸';

  @override
  String get svcScreenshotSub => 'Bagikan kartu & ayat';

  @override
  String get svcAiDocTitle => 'Panduan Asisten 📄';

  @override
  String get svcAiDocSub => 'Panduan & layanan AI';

  @override
  String get settingsThemeLight => 'Terang';

  @override
  String settingsPrayerNotifError(String error) {
    return 'Gagal mengatur notifikasi salat: $error';
  }

  @override
  String get settingsViewSourceGithub => 'Lihat kode sumber di GitHub';

  @override
  String get drawerDefaultUser => 'Abdullah';

  @override
  String get drawerDefaultSubtitle => 'Level 7 • Pencari • 860 poin';

  @override
  String get drawerMainNav => 'Navigasi Utama';

  @override
  String get drawerHomeSub => 'Dasbor harian';

  @override
  String get drawerScreenshotTitle => 'Tangkapan Layar';

  @override
  String get drawerScreenshotSub => 'Cuplikan halaman penuh 📸';

  @override
  String get drawerCirclesTitle => 'Lingkaran Saya';

  @override
  String get drawerCirclesSub => 'Lingkaran keluarga & teman';

  @override
  String get drawerTasksTitle => 'Tugas Lingkaran Saya';

  @override
  String get drawerTasksSub => '4 dari 9 tugas selesai';

  @override
  String get drawerInvitationsTitle => 'Undangan Saya';

  @override
  String get drawerInvitationsSub => 'Ajak orang tercinta & raih pahala';

  @override
  String get drawerFazakkirTitle => 'Fazakkir';

  @override
  String get drawerFazakkirSub => 'Pengingat pribadi cerdas';

  @override
  String get drawerNearbyMosquesSub => 'Lokasi masjid & waktu salat';

  @override
  String get drawerPrayerNotifTitle => 'Notifikasi Waktu Salat';

  @override
  String get drawerPrayerNotifSub => 'Azan & pengingat 5 salat';

  @override
  String get drawerSysNotifTitle => 'Notifikasi Sistem & Pesan';

  @override
  String get drawerSysNotifSub => 'Pesan sistem & tugas lingkaran';

  @override
  String get drawerItqanWorldTitle => 'Dunia Itqan';

  @override
  String get drawerItqanWorldSub => '20 Misi • Kumpulkan poin';

  @override
  String get drawerProfileRefTitle => 'Profil & Kode Referral';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • Salin & bagikan';

  @override
  String get drawerShareCardsTitle => 'Kartu Bagikan';

  @override
  String get drawerShareCardsSub => 'Gambar dakwah untuk dibagikan';

  @override
  String get drawerTopTenTitle => '10 Besar Peringkat';

  @override
  String get drawerTopTenSub => 'Papan peringkat minggu ini';

  @override
  String get drawerBadgesTitle => 'Lencana & Pencapaian';

  @override
  String get drawerBadgesSub => '12 lencana menanti Anda';

  @override
  String get drawerSettingsSub => 'Notifikasi, lokasi & tema';

  @override
  String get drawerLanguageSub => '10 bahasa didukung';

  @override
  String get drawerAiSub => 'Tanya tentang ibadah & fikih';

  @override
  String get drawerHelpDocTitle => 'Dokumen Asisten';

  @override
  String get drawerHelpDocSub => 'Panduan & catatan 📄';

  @override
  String get drawerKidsTitle => 'Mode Anak';

  @override
  String get drawerKidsSub => 'Kisah & zikir sederhana';

  @override
  String get drawerWaqfTitle => 'Sedekah Jariyah';

  @override
  String get drawerWaqfSub => 'Air, santunan & wakaf';

  @override
  String get drawerContributorsTitle => 'Terima Kasih Kontributor';

  @override
  String get drawerContributorsSub => 'Penggerak kebaikan bersama';

  @override
  String get drawerAboutSub => 'Visi kami & versi aplikasi';

  @override
  String get drawerAccountSection => 'Akun';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • Makkah';
  }

  @override
  String get drawerGuestSub => 'Tamu Itqan • Ketuk untuk masuk';

  @override
  String get drawerLogout => 'Keluar';

  @override
  String get drawerLoginHint => 'Simpan wirid & pantau tugas';

  @override
  String get drawerLogoutHint => 'Sampai jumpa';

  @override
  String get drawerFooterVersion => 'Itqan • Sahabat Hidup Islami v2.5 🕌';

  @override
  String get svcUmrahTitle => 'Umrah';

  @override
  String get svcUmrahSub => 'Manasik, penghitung & doa';

  @override
  String get svcInheritanceTitle => 'Waris';

  @override
  String get svcInheritanceSub => 'Hitung warisan & ahli waris';

  @override
  String get smartAdhkarTraveler => 'Musafir';

  @override
  String get smartAdhkarTravelerDesc => 'Doa & zikir bepergian';

  @override
  String get smartAdhkarSick => 'Sakit';

  @override
  String get smartAdhkarSickDesc => 'Doa kesembuhan & penyakit';

  @override
  String get smartAdhkarRain => 'Hujan';

  @override
  String get smartAdhkarRainDesc => 'Zikir hujan & guntur';

  @override
  String get smartAdhkarMosque => 'Di Masjid';

  @override
  String get smartAdhkarMosqueDesc => 'Doa masuk & keluar masjid';

  @override
  String get smartAdhkarHome => 'Di Rumah';

  @override
  String get smartAdhkarHomeDesc => 'Zikir masuk & keluar rumah';

  @override
  String get smartAdhkarSadness => 'Sedih atau Gelisah';

  @override
  String get smartAdhkarSadnessDesc => 'Doa penghilang duka & gelisah';

  @override
  String get smartAdhkarHeaderDesc =>
      'Pilih situasi atau lokasi Anda, dan kami akan tampilkan zikir serta doa yang sesuai.';

  @override
  String get zakatTabMoney => 'Harta';

  @override
  String get zakatTabCrops => 'Pertanian';

  @override
  String get zakatTabMinerals => 'Barang Tambang';

  @override
  String get zakatTabLivestock => 'Ternak';

  @override
  String get zakatSelectCurrency => 'Pilih mata uang (Bawaan: Rial Yaman)';

  @override
  String get waqfYouMakeDiff => 'Anda membuat perubahan';

  @override
  String get waqfEveryPage =>
      'Setiap halaman yang dibaca dan setiap tasbih bernilai kebaikan abadi.';

  @override
  String get waqfYourStats => 'Statistik Nyata Anda:';

  @override
  String get waqfAyahRead => 'Ayat Dibaca';

  @override
  String get waqfKhatmahCompleted => 'Khatam Selesai';

  @override
  String get waqfTasbihUnit => 'Tasbih';

  @override
  String get waqfReadAyahBtn => '+ Baca Ayat';

  @override
  String get waqfTasbihBtn => '+ Tasbih';

  @override
  String get waqfFetchError => 'Gagal mengambil data';

  @override
  String get waqfConnectionError => 'Kesalahan koneksi';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'Masjid Ditemukan ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'Terdekat dahulu';
}
