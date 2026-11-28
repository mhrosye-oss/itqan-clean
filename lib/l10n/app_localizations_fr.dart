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
  String get homeStartFromBeginning => 'Recommencer 1';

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
  String get expected_text_label => 'Texte attendu';

  @override
  String get retry_button => 'Réessayer';

  @override
  String get save_progress_button => 'Enregistrer les progrès';

  @override
  String get progress_saved_message => 'Progrès enregistrés';

  @override
  String get transcript_label => 'Transcription';

  @override
  String get recitationNextAyah => 'Verset suivant →';

  @override
  String get recitationRecording => 'Enregistrement';

  @override
  String get recitationProcessing => 'Analyse en cours...';

  @override
  String get recitationNextAyahLabel => 'Verset suivant';

  @override
  String get recitationLastAyah => 'Ceci est le dernier verset';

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
  String get teacher_home_title => 'Espace Enseignant';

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
  String get settingsSaveLanguageError => 'Impossible d\'enregistrer la langue';

  @override
  String get settingsLangArabic => 'Arabe';

  @override
  String get settingsLangEnglish => 'Anglais';

  @override
  String get settingsLangFrench => 'Français';

  @override
  String get settingsLangTurkish => 'Turc';

  @override
  String get settingsLangUrdu => 'Ourdou';

  @override
  String get settingsLangBengali => 'Bengali';

  @override
  String get settingsLangHindi => 'Hindi';

  @override
  String get settingsLangSpanish => 'Espagnol';

  @override
  String get settingsLangIndonesian => 'Indonésien';

  @override
  String get settingsLangUzbek => 'Ouzbek';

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
  String get aboutTitle => 'À propos';

  @override
  String get aboutWhoWeAre => 'Qui sommes-nous';

  @override
  String get aboutContact => 'Contactez-nous';

  @override
  String get aboutWhatsapp => 'WhatsApp';

  @override
  String get aboutEmail => 'E-mail';

  @override
  String get adhkarMorning => 'Adhkar du matin';

  @override
  String get adhkarEvening => 'Adhkar du soir';

  @override
  String get adhkarSleep => 'Adhkar du sommeil';

  @override
  String get adhkarRepeatCount => 'Nombre de répétitions';

  @override
  String get duasTitle => 'Bibliothèque d\'invocations';

  @override
  String get duasCopied => 'Invocation copiée';

  @override
  String get smartAdhkarTitle => 'Adhkar intelligents';

  @override
  String get aiChatTitle => 'Assistant IA';

  @override
  String get aiChatHint => 'Écrivez votre question ici...';

  @override
  String get aiChatSend => 'Envoyer';

  @override
  String get audioQuranTitle => 'Coran Audio';

  @override
  String get audioQuranSearchHint => 'Rechercher une sourate...';

  @override
  String get audioQuranSearchTooltip => 'Rechercher';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Mot de passe';

  @override
  String get loginSignIn => 'Se connecter';

  @override
  String get loginOr => 'ou';

  @override
  String get registerTitle => 'Créer un compte';

  @override
  String get registerFullName => 'Nom complet';

  @override
  String get registerEmail => 'E-mail';

  @override
  String get registerPhone => 'Numéro de téléphone';

  @override
  String get registerPassword => 'Mot de passe';

  @override
  String get registerReferralCode => 'Code de parrainage';

  @override
  String get registerValidation => 'Veuillez remplir tous les champs';

  @override
  String get registerGoogleError => 'Impossible de se connecter avec Google';

  @override
  String get registerError => 'Impossible de créer le compte';

  @override
  String get registerNotifError => 'Impossible d\'activer les notifications';

  @override
  String get prayerTimesTitle => 'Horaires de prière';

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
  String get prayerSunrise => 'Lever du soleil';

  @override
  String get qiblaTitle => 'Qibla';

  @override
  String get qiblaDirection => 'Direction de la Qibla';

  @override
  String get qiblaLoading => 'Détermination de la direction...';

  @override
  String get qiblaError => 'Impossible de déterminer la direction de la Qibla';

  @override
  String get nearbyMosquesTitle => 'Mosquées à proximité';

  @override
  String get nearbyMosquesLoading => 'Recherche des mosquées...';

  @override
  String get nearbyMosquesError => 'Impossible de charger les mosquées';

  @override
  String get nearbyMosquesEmpty => 'Aucune mosquée à proximité';

  @override
  String get hijriCalendarTitle => 'Calendrier hégirien';

  @override
  String get tasbihTitle => 'Tasbih';

  @override
  String get tasbihReset => 'Réinitialiser';

  @override
  String get tasbihResetConfirm => 'Voulez-vous réinitialiser le compteur ?';

  @override
  String get tasbihResetYes => 'Oui';

  @override
  String get tasbihResetCancel => 'Annuler';

  @override
  String get tafsirTitle => 'Tafsir';

  @override
  String get tafsirNoSurahs => 'Aucune sourate disponible';

  @override
  String get tafsirNoAyahs => 'Aucun verset disponible';

  @override
  String get tafsirRetry => 'Réessayer';

  @override
  String get zakatTitle => 'Calculateur de Zakat';

  @override
  String get zakatCurrency => 'Devise';

  @override
  String get zakatWaterMethod => 'Méthode d\'irrigation';

  @override
  String get zakatRain => 'Pluviale';

  @override
  String get zakatCost => 'Irriguée (avec coût)';

  @override
  String get waqfTitle => 'Waqf';

  @override
  String get waqfSubtitle => 'Faire un don au Waqf';

  @override
  String get waqfStats => 'Statistiques du Waqf';

  @override
  String get sacredPlacesTitle => 'Lieux saints';

  @override
  String get sacredPlacesComingSoon => 'Bientôt disponible...';

  @override
  String get tajweedLessonsTitle => 'Leçons de Tajweed';

  @override
  String get tajweedMushafTooltip => 'Ouvrir le Mushaf';

  @override
  String get hadithadTitle => 'Hadiths prophétiques';

  @override
  String get loginSessionExpired =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String get loginRestoreCredentialsError =>
      'Impossible de restaurer les identifiants enregistrés.';

  @override
  String get loginEnterEmailPassword =>
      'Veuillez saisir votre e-mail et votre mot de passe.';

  @override
  String loginGoogleFailed(String message) {
    return 'Échec de la connexion Google : $message';
  }

  @override
  String get loginGoogleSuccess => 'Connexion avec Google réussie.';

  @override
  String loginGoogleError(String error) {
    return 'Erreur lors de la connexion avec Google : $error';
  }

  @override
  String get loginNotifDisabled =>
      'Impossible d\'activer les notifications de l\'appareil.';

  @override
  String loginNotifError(String error) {
    return 'Impossible d\'enregistrer cet appareil pour les notifications : $error';
  }

  @override
  String get loginSubtitle => 'Perfectionnez votre récitation du Coran';

  @override
  String get loginTitle => 'Se connecter';

  @override
  String get loginRememberMe => 'Se souvenir de moi';

  @override
  String get loginCreateAccount => 'Créer un compte';

  @override
  String get loginContinueAsGuest => 'Continuer en tant qu\'invité';

  @override
  String get navPrayer => 'Prière';

  @override
  String get navTasbih => 'Tasbih';

  @override
  String get navMore => 'Plus';

  @override
  String get prayerBannerLive => 'En direct';

  @override
  String prayerBannerRemaining(String time) {
    return 'Temps restant avant l\'Adhan $time';
  }

  @override
  String get unitSecond => 'Sec';

  @override
  String get unitMinute => 'Min';

  @override
  String get unitHour => 'Heures';

  @override
  String get prayerBannerTimetable => 'Horaires';

  @override
  String get prayerBannerListenAdhan => 'Écouter l\'Adhan';

  @override
  String get prayerBannerStopAdhan => 'Arrêter l\'Adhan';

  @override
  String prayerBannerAdhanError(String error) {
    return 'Impossible de lire l\'Adhan : $error';
  }

  @override
  String get homeDailySpace => 'Votre espace quotidien';

  @override
  String get homeViewAll => 'Tout voir';

  @override
  String get homeAllServices => 'Tous les services islamiques';

  @override
  String homeServicesCount(int count) {
    return '$count services';
  }

  @override
  String get homeSearchServicesHint =>
      'Rechercher un service, une sourate ou un dhikr...';

  @override
  String get homeNoMatchingServices =>
      'Aucun service ne correspond à votre recherche';

  @override
  String get homeFooterMotivation =>
      'Un petit pas chaque jour crée un grand impact';

  @override
  String get homeDailyWirdTag => 'Wird du jour';

  @override
  String get homeSampleSurah => 'Sourate Al-Kahf';

  @override
  String get homeSamplePageProgress => 'Page 293 sur 604 • Hizb 30';

  @override
  String get homeContinueReadingShort => 'Continuer la lecture';

  @override
  String get homeQuranTeacherTitle => 'Professeur de Coran';

  @override
  String get homeQuranTeacherSub => 'Mémoriser, réciter et réviser';

  @override
  String get homeTasbihSubSample => 'SubhanAllah 33/100';

  @override
  String get homeAdhkarEveningSub => '2 sur 5 terminés';

  @override
  String get homeDuaOfDay => 'Invocation du jour';

  @override
  String get homeDuaOfDaySub => 'Invocation pour la facilité';

  @override
  String get homeEveningAdhkarFortress => 'Votre forteresse quotidienne';

  @override
  String get svcPrayerSub => 'Horaires d\'Adhan et prières';

  @override
  String get svcMushafTitle => 'Le Noble Mushaf';

  @override
  String get svcMushafSub => 'Lire et méditer les versets';

  @override
  String get svcQiblaSub => 'Boussole Qibla précise';

  @override
  String get svcTasbihSub => 'Compteur de tasbih';

  @override
  String get svcAdhkarTitle => 'Adhkar et Douas';

  @override
  String get svcAdhkarSub => 'Matin, soir et douas';

  @override
  String get svcHadithTitle => 'Hadith du jour';

  @override
  String get svcHadithSub => 'Hadiths prophétiques';

  @override
  String get svcZakatSub => 'Calculer votre zakat';

  @override
  String get svcCalendarSub => 'Événements et jours blancs';

  @override
  String get svcPrayerScheduleTitle => 'Calendrier des prières';

  @override
  String get svcPrayerScheduleSub => 'Horaires mensuels';

  @override
  String get svcNearbyMosquesSub => 'Trouver la mosquée la plus proche';

  @override
  String get svcFastingTitle => 'Jeûne';

  @override
  String get svcFastingSub => 'Imsak, Iftar et rappels';

  @override
  String get svcHajjTitle => 'Hajj et Omra';

  @override
  String get svcHajjSub => 'Étapes et rites';

  @override
  String get svcRuqyahTitle => 'Protection et Roqya';

  @override
  String get svcRuqyahSub => 'Invocations de protection';

  @override
  String get svcAsmaTitle => 'Noms d\'Allah';

  @override
  String get svcAsmaSub => '99 noms et significations';

  @override
  String get svcSeerahTitle => 'Biographie du Prophète';

  @override
  String get svcSeerahSub => 'Étapes de la Sira';

  @override
  String get svcPrayerGuideTitle => 'Apprendre la prière';

  @override
  String get svcPrayerGuideSub => 'Étape par étape pour tous';

  @override
  String get svcWaqfTitle => 'Aumône et Waqf';

  @override
  String get svcWaqfSub => 'Portes du bien et du don';

  @override
  String get svcAudioSub => 'Récitations des récitateurs';

  @override
  String get svcDuasTitle => 'Douas choisies';

  @override
  String get svcDuasSub => 'Invocations authentiques';

  @override
  String get svcSettingsSub => 'Personnaliser l\'application';

  @override
  String get svcScreenshotTitle => 'Cartes à partager 📸';

  @override
  String get svcScreenshotSub => 'Partager cartes et versets';

  @override
  String get svcAiDocTitle => 'Guide assistant 📄';

  @override
  String get svcAiDocSub => 'Guide et services IA';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String settingsPrayerNotifError(String error) {
    return 'Impossible de configurer les notifications de prière : $error';
  }

  @override
  String get settingsViewSourceGithub => 'Voir le code source sur GitHub';

  @override
  String get drawerDefaultUser => 'Abdullah';

  @override
  String get drawerDefaultSubtitle => 'Niveau 7 • Chercheur • 860 pts';

  @override
  String get drawerMainNav => 'Navigation principale';

  @override
  String get drawerHomeSub => 'Tableau de bord quotidien';

  @override
  String get drawerScreenshotTitle => 'Capture d\'écran';

  @override
  String get drawerScreenshotSub => 'Capture complète 📸';

  @override
  String get drawerCirclesTitle => 'Mes cercles';

  @override
  String get drawerCirclesSub => 'Cercles famille & amis';

  @override
  String get drawerTasksTitle => 'Mes tâches';

  @override
  String get drawerTasksSub => '4 sur 9 tâches terminées';

  @override
  String get drawerInvitationsTitle => 'Mes invitations';

  @override
  String get drawerInvitationsSub => 'Invitez vos proches';

  @override
  String get drawerFazakkirTitle => 'Fazakkir';

  @override
  String get drawerFazakkirSub => 'Rappel personnel intelligent';

  @override
  String get drawerNearbyMosquesSub => 'Localiser les mosquées';

  @override
  String get drawerPrayerNotifTitle => 'Notifications de prière';

  @override
  String get drawerPrayerNotifSub => 'Adhan et alertes des 5 prières';

  @override
  String get drawerSysNotifTitle => 'Notifications système';

  @override
  String get drawerSysNotifSub => 'Messages et tâches des cercles';

  @override
  String get drawerItqanWorldTitle => 'Monde Itqan';

  @override
  String get drawerItqanWorldSub => '20 missions • Gagnez des points';

  @override
  String get drawerProfileRefTitle => 'Mon profil et parrainage';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • Copier et partager';

  @override
  String get drawerShareCardsTitle => 'Cartes à partager';

  @override
  String get drawerShareCardsSub => 'Images islamiques à partager';

  @override
  String get drawerTopTenTitle => 'Top 10 Classement';

  @override
  String get drawerTopTenSub => 'Classement de la semaine';

  @override
  String get drawerBadgesTitle => 'Badges et réalisations';

  @override
  String get drawerBadgesSub => '12 badges vous attendent';

  @override
  String get drawerSettingsSub => 'Alertes, lieu et thème';

  @override
  String get drawerLanguageSub => '10 langues disponibles';

  @override
  String get drawerAiSub => 'Questions sur le culte et le fiqh';

  @override
  String get drawerHelpDocTitle => 'Guide de l\'assistant';

  @override
  String get drawerHelpDocSub => 'Journal et guide 📄';

  @override
  String get drawerKidsTitle => 'Mode Enfants';

  @override
  String get drawerKidsSub => 'Histoires et adhkar simples';

  @override
  String get drawerWaqfTitle => 'Aumône continue (Waqf)';

  @override
  String get drawerWaqfSub => 'Eau, parrainage et waqf';

  @override
  String get drawerContributorsTitle => 'Merci aux contributeurs';

  @override
  String get drawerContributorsSub => 'Acteurs du bien avec nous';

  @override
  String get drawerAboutSub => 'Notre vision et version';

  @override
  String get drawerAccountSection => 'Compte';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • La Mecque';
  }

  @override
  String get drawerGuestSub => 'Invité Itqan • Appuyez pour vous connecter';

  @override
  String get drawerLogout => 'Se déconnecter';

  @override
  String get drawerLoginHint => 'Sauvegardez votre wird';

  @override
  String get drawerLogoutHint => 'À bientôt';

  @override
  String get drawerFooterVersion =>
      'Itqan • Compagnon de vie islamique v2.5 🕌';

  @override
  String get svcUmrahTitle => 'Omra';

  @override
  String get svcUmrahSub => 'Rites, compteurs et douas';

  @override
  String get svcInheritanceTitle => 'Succession';

  @override
  String get svcInheritanceSub => 'Calcul de la succession et héritiers';

  @override
  String get smartAdhkarTraveler => 'Voyageur';

  @override
  String get smartAdhkarTravelerDesc => 'Douas et adhkar de voyage';

  @override
  String get smartAdhkarSick => 'Malade';

  @override
  String get smartAdhkarSickDesc => 'Douas de guérison et maladie';

  @override
  String get smartAdhkarRain => 'Pluvieux';

  @override
  String get smartAdhkarRainDesc => 'Adhkar de pluie et tonnerre';

  @override
  String get smartAdhkarMosque => 'À la mosquée';

  @override
  String get smartAdhkarMosqueDesc => 'Entrée et sortie de la mosquée';

  @override
  String get smartAdhkarHome => 'À la maison';

  @override
  String get smartAdhkarHomeDesc => 'Entrée et sortie de la maison';

  @override
  String get smartAdhkarSadness => 'Triste ou soucieux';

  @override
  String get smartAdhkarSadnessDesc => 'Douas contre le souci et la tristesse';

  @override
  String get smartAdhkarHeaderDesc =>
      'Choisissez votre situation actuelle pour afficher les invocations adaptées.';

  @override
  String get zakatTabMoney => 'Argent';

  @override
  String get zakatTabCrops => 'Récoltes';

  @override
  String get zakatTabMinerals => 'Minéraux';

  @override
  String get zakatTabLivestock => 'Bétail';

  @override
  String get zakatSelectCurrency => 'Sélectionner la devise (Défaut : YER)';

  @override
  String get waqfYouMakeDiff => 'Vous faites la différence';

  @override
  String get waqfEveryPage =>
      'Chaque page lue et chaque tasbih compte comme une bonne action durable.';

  @override
  String get waqfYourStats => 'Vos statistiques réelles :';

  @override
  String get waqfAyahRead => 'Versets lus';

  @override
  String get waqfKhatmahCompleted => 'Khatmahs terminées';

  @override
  String get waqfTasbihUnit => 'Tasbihs';

  @override
  String get waqfReadAyahBtn => '+ Lire un verset';

  @override
  String get waqfTasbihBtn => '+ Tasbih';

  @override
  String get waqfFetchError => 'Erreur lors de la récupération des données';

  @override
  String get waqfConnectionError => 'Erreur de connexion';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'Mosquées découvertes ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'Le plus proche d\'abord';
}
