// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'Itqan';

  @override
  String get navHome => 'Accueil';

  @override
  String get navQuran => 'Coran';

  @override
  String get navProgress => 'Progrès';

  @override
  String get navSettings => 'Paramètres';

  @override
  String get homeGreeting => 'Assalamu Alaikum';

  @override
  String get homeSubtitle => 'Bienvenue sur Itqan';

  @override
  String get homeContinueReading => 'Continuer la lecture';

  @override
  String get homeStartReading => 'Commencer par Al-Fatiha';

  @override
  String get homeContinueBtn => 'Continuer →';

  @override
  String get homeStartFromBeginning => 'Recommencer ١';

  @override
  String get homeLastRead => 'Dernière lecture';

  @override
  String get homePracticeMode => 'Pratique';

  @override
  String get homeReadMode => 'Lire';

  @override
  String get homeListenMode => 'Écouter';

  @override
  String get homeProgressMode => 'Progrès';

  @override
  String get quranTitle => 'Le Saint Coran';

  @override
  String get quranSurahsTab => 'Sourates';

  @override
  String get quranJuzTab => 'Jouz';

  @override
  String get quranSearchHint => 'Rechercher une sourate...';

  @override
  String quranAyahCount(int count) {
    return '$count versets';
  }

  @override
  String get quranMakki => 'Mecquoise';

  @override
  String get quranMadani => 'Médinoise';

  @override
  String quranJuzLabel(int number) {
    return 'Jouz $number';
  }

  @override
  String get quranReadBtn => 'Lire';

  @override
  String get quranPracticeBtn => 'Pratiquer';

  @override
  String mushafPage(int page) {
    return 'Page $page';
  }

  @override
  String mushafJuz(int number) {
    return 'Jouz $number';
  }

  @override
  String get mushafBookmarkSaved => 'Signet enregistré ✓';

  @override
  String get mushafBookmarkRemoved => 'Signet supprimé';

  @override
  String get mushafJumpToPage => 'Aller à la page';

  @override
  String get mushafJumpConfirm => 'Aller';

  @override
  String get mushafJumpCancel => 'Annuler';

  @override
  String get mushafTranslationToggle => 'Traduction';

  @override
  String get mushafTajweedToggle => 'Tajweed';

  @override
  String get recitationTitle => 'Récitation';

  @override
  String get recitationListenFirst => 'Écouter d\'abord';

  @override
  String get recitationRecord => 'Enregistrer';

  @override
  String get recitationStop => 'Arrêter';

  @override
  String get recitationRetry => 'Réessayer';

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
  String get recitationNextAyah => 'Verset suivant →';

  @override
  String get recitationRecording => 'Enregistrement';

  @override
  String get recitationProcessing => 'Analyse en cours...';

  @override
  String get recitationNextAyahLabel => 'الآية التالية';

  @override
  String get recitationLastAyah => 'هذه آخر آية';

  @override
  String get resultsTitle => 'Résultats';

  @override
  String get resultsOverallScore => 'Score global';

  @override
  String get resultsWordAccuracy => 'Précision des mots';

  @override
  String get resultsLetterAccuracy => 'Précision des lettres';

  @override
  String get resultsTajweed => 'Tajweed';

  @override
  String get resultsFluency => 'Fluidité';

  @override
  String get resultsExcellent => 'Excellent ! Ma sha Allah';

  @override
  String get resultsGood => 'Bon progrès ! Continuez';

  @override
  String get resultsNeedsWork => 'Travaillons ensemble';

  @override
  String get resultsMistakeCards => 'Erreurs';

  @override
  String get resultsHearCorrect => 'Écouter la version correcte';

  @override
  String get resultsMyAudio => 'Mon enregistrement';

  @override
  String get progressTitle => 'Progrès';

  @override
  String get progressWeeklySummary => 'Cette semaine';

  @override
  String get progressSessions => 'séances';

  @override
  String get progressMinutes => 'minutes';

  @override
  String get progressAvgScore => 'Score moyen';

  @override
  String progressStreak(int days) {
    return '$days jours consécutifs';
  }

  @override
  String get progressActivity => 'Activité';

  @override
  String get progressSurahsMastery => 'Maîtrise des sourates';

  @override
  String get progressFocusAreas => 'Axes d\'amélioration';

  @override
  String get progressNoData => 'Commencez à réciter pour voir vos progrès';

  @override
  String get progressTajweedMastery => 'Maîtrise du tajweed';

  @override
  String get teacher_home_title => 'شاشة المعلم';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsProfile => 'Profil';

  @override
  String get settingsName => 'Nom';

  @override
  String get settingsLevel => 'Niveau de récitation';

  @override
  String get settingsLevelBeginner => 'Débutant';

  @override
  String get settingsLevelIntermediate => 'Intermédiaire';

  @override
  String get settingsLevelAdvanced => 'Avancé';

  @override
  String get settingsDailyGoal => 'Objectif quotidien';

  @override
  String get settingsQuranDisplay => 'Affichage du Coran';

  @override
  String get settingsScript => 'Script';

  @override
  String get settingsFontSize => 'Taille de la police';

  @override
  String get settingsTajweedColors => 'Couleurs du tajweed';

  @override
  String get settingsTranslationLanguage => 'Langue de traduction';

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsQari => 'Récitant';

  @override
  String get settingsPlaybackSpeed => 'Vitesse de lecture';

  @override
  String get settingsScoring => 'Évaluation';

  @override
  String get settingsDifficulty => 'Niveau de difficulté';

  @override
  String get settingsApp => 'Application';

  @override
  String get settingsTheme => 'Thème';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsAbout => 'À propos';

  @override
  String get settingsVersion => 'Version';

  @override
  String get settingsOpenSource => 'Open Source — Licence MIT';

  @override
  String get settingsCredits => 'Données : quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'Signets';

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
  String get bookmarksTitle => 'Signets';

  @override
  String get bookmarksEmpty => 'Aucun signet pour l\'instant';

  @override
  String get bookmarksEmptyHint =>
      'Appuyez sur ⊕ pendant la lecture pour sauvegarder votre position';

  @override
  String bookmarksPageLabel(int page) {
    return 'Page $page';
  }

  @override
  String get timeJustNow => 'à l\'instant';

  @override
  String timeMinutesAgo(int minutes) {
    return 'il y a $minutes minutes';
  }

  @override
  String timeHoursAgo(int hours) {
    return 'il y a $hours heures';
  }

  @override
  String get timeYesterday => 'hier';

  @override
  String timeDaysAgo(int days) {
    return 'il y a $days jours';
  }

  @override
  String get errorLoadFailed => 'Échec du chargement';

  @override
  String get errorRetry => 'Réessayer';

  @override
  String get errorNoInternet => 'Pas de connexion internet';

  @override
  String get onboardingWelcomeTitle => 'Bienvenue sur Itqan';

  @override
  String get onboardingWelcomeSubtitle =>
      'Perfectionnez votre récitation du Coran';

  @override
  String get onboardingLevelTitle => 'Quel est votre niveau ?';

  @override
  String get onboardingLevelBeginner =>
      'Débutant — Apprentissage de la lecture';

  @override
  String get onboardingLevelIntermediate =>
      'Intermédiaire — Améliorer le tajweed';

  @override
  String get onboardingLevelAdvanced => 'Avancé — Perfectionner la récitation';

  @override
  String get onboardingGoalTitle => 'Combien de minutes par jour ?';

  @override
  String get onboardingStartBtn => 'Commencer par Al-Fatiha';

  @override
  String get onboardingContinue => 'Continuer';

  @override
  String get wordDetailClose => 'Fermer';

  @override
  String get wordDetailYouSaid => 'Ce que vous avez dit';

  @override
  String get wordDetailCorrect => 'Correct';

  @override
  String get wordDetailTajweedRule => 'Règle du tajweed';

  @override
  String get wordDetailPracticeAyah => 'Pratiquer ce verset';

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
