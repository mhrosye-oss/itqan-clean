// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Itqan';

  @override
  String get navHome => 'Inicio';

  @override
  String get navQuran => 'Corán';

  @override
  String get navProgress => 'Progreso';

  @override
  String get navSettings => 'Configuración';

  @override
  String get homeGreeting => 'Assalamu Alaikum';

  @override
  String get homeSubtitle => 'Bienvenido a Itqan';

  @override
  String get homeContinueReading => 'Continuar leyendo';

  @override
  String get homeStartReading => 'Comenzar con Al-Fatiha';

  @override
  String get homeContinueBtn => 'Continuar →';

  @override
  String get homeStartFromBeginning => 'Desde el inicio ١';

  @override
  String get homeLastRead => 'Última lectura';

  @override
  String get homePracticeMode => 'Práctica';

  @override
  String get homeReadMode => 'Lectura';

  @override
  String get homeListenMode => 'Escuchar';

  @override
  String get homeProgressMode => 'Progreso';

  @override
  String get quranTitle => 'El Sagrado Corán';

  @override
  String get quranSurahsTab => 'Suras';

  @override
  String get quranJuzTab => 'Yuz';

  @override
  String get quranSearchHint => 'Buscar sura...';

  @override
  String quranAyahCount(int count) {
    return '$count aleyas';
  }

  @override
  String get quranMakki => 'Mequí';

  @override
  String get quranMadani => 'Medinés';

  @override
  String quranJuzLabel(int number) {
    return 'Yuz $number';
  }

  @override
  String get quranReadBtn => 'Leer';

  @override
  String get quranPracticeBtn => 'Practicar';

  @override
  String mushafPage(int page) {
    return 'Página $page';
  }

  @override
  String mushafJuz(int number) {
    return 'Yuz $number';
  }

  @override
  String get mushafBookmarkSaved => 'Marcador guardado ✓';

  @override
  String get mushafBookmarkRemoved => 'Marcador eliminado';

  @override
  String get mushafJumpToPage => 'Ir a la página';

  @override
  String get mushafJumpConfirm => 'Ir';

  @override
  String get mushafJumpCancel => 'Cancelar';

  @override
  String get mushafTranslationToggle => 'Traducción';

  @override
  String get mushafTajweedToggle => 'Tajweed';

  @override
  String get recitationTitle => 'Recitación';

  @override
  String get recitationListenFirst => 'Escucha primero';

  @override
  String get recitationRecord => 'Grabar';

  @override
  String get recitationStop => 'Detener';

  @override
  String get recitationRetry => 'Reintentar';

  @override
  String get expected_text_label => 'Texto esperado';

  @override
  String get retry_button => 'Reintentar';

  @override
  String get save_progress_button => 'Guardar progreso';

  @override
  String get progress_saved_message => 'Progreso guardado';

  @override
  String get transcript_label => 'Transcripción';

  @override
  String get recitationNextAyah => 'Siguiente aleya →';

  @override
  String get recitationRecording => 'Grabando';

  @override
  String get recitationProcessing => 'Analizando...';

  @override
  String get recitationNextAyahLabel => 'Siguiente aleya';

  @override
  String get recitationLastAyah => 'Esta es la última aleya';

  @override
  String get resultsTitle => 'Resultados';

  @override
  String get resultsOverallScore => 'Puntuación general';

  @override
  String get resultsWordAccuracy => 'Precisión de palabras';

  @override
  String get resultsLetterAccuracy => 'Precisión de letras';

  @override
  String get resultsTajweed => 'Tajweed';

  @override
  String get resultsFluency => 'Fluidez';

  @override
  String get resultsExcellent => '¡Excelente! Ma sha Allah';

  @override
  String get resultsGood => '¡Buen progreso! Sigue así';

  @override
  String get resultsNeedsWork => 'Trabajemos juntos en esto';

  @override
  String get resultsMistakeCards => 'Errores';

  @override
  String get resultsHearCorrect => 'Escuchar lo correcto';

  @override
  String get resultsMyAudio => 'Mi audio';

  @override
  String get progressTitle => 'Progreso';

  @override
  String get progressWeeklySummary => 'Esta semana';

  @override
  String get progressSessions => 'sesiones';

  @override
  String get progressMinutes => 'minutos';

  @override
  String get progressAvgScore => 'Punt. promedio';

  @override
  String progressStreak(int days) {
    return 'Racha de $days días';
  }

  @override
  String get progressActivity => 'Actividad';

  @override
  String get progressSurahsMastery => 'Dominio de suras';

  @override
  String get progressFocusAreas => 'Áreas de mejora';

  @override
  String get progressNoData => 'Comienza a recitar para ver tu progreso';

  @override
  String get progressTajweedMastery => 'Dominio del tajweed';

  @override
  String get teacher_home_title => 'Maestro de Corán Inteligente';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get settingsProfile => 'Perfil';

  @override
  String get settingsName => 'Nombre';

  @override
  String get settingsLevel => 'Nivel de recitación';

  @override
  String get settingsLevelBeginner => 'Principiante';

  @override
  String get settingsLevelIntermediate => 'Intermedio';

  @override
  String get settingsLevelAdvanced => 'Avanzado';

  @override
  String get settingsDailyGoal => 'Meta diaria';

  @override
  String get settingsQuranDisplay => 'Visualización del Corán';

  @override
  String get settingsScript => 'Escritura';

  @override
  String get settingsFontSize => 'Tamaño de fuente';

  @override
  String get settingsTajweedColors => 'Colores de tajweed';

  @override
  String get settingsTranslationLanguage => 'Idioma de traducción';

  @override
  String get settingsAudio => 'Audio';

  @override
  String get settingsQari => 'Recitador';

  @override
  String get settingsPlaybackSpeed => 'Velocidad de reproducción';

  @override
  String get settingsScoring => 'Puntuación';

  @override
  String get settingsDifficulty => 'Dificultad';

  @override
  String get settingsApp => 'Aplicación';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsNotifications => 'Notificaciones';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get settingsVersion => 'Versión';

  @override
  String get settingsOpenSource => 'Código abierto — Licencia MIT';

  @override
  String get settingsCredits => 'Datos: quran.com • EveryAyah.com';

  @override
  String get settingsBookmarks => 'Marcadores';

  @override
  String get settingsSaveLanguageError => 'No se pudo guardar el idioma';

  @override
  String get settingsLangArabic => 'Árabe';

  @override
  String get settingsLangEnglish => 'Inglés';

  @override
  String get settingsLangFrench => 'Francés';

  @override
  String get settingsLangTurkish => 'Turco';

  @override
  String get settingsLangUrdu => 'Urdu';

  @override
  String get settingsLangBengali => 'Bengalí';

  @override
  String get settingsLangHindi => 'Hindi';

  @override
  String get settingsLangSpanish => 'Español';

  @override
  String get settingsLangIndonesian => 'Indonesio';

  @override
  String get settingsLangUzbek => 'Uzbeko';

  @override
  String get bookmarksTitle => 'Marcadores';

  @override
  String get bookmarksEmpty => 'Aún no hay marcadores';

  @override
  String get bookmarksEmptyHint => 'Toca ⊕ mientras lees para guardar tu lugar';

  @override
  String bookmarksPageLabel(int page) {
    return 'Página $page';
  }

  @override
  String get timeJustNow => 'ahora mismo';

  @override
  String timeMinutesAgo(int minutes) {
    return 'hace $minutes minutos';
  }

  @override
  String timeHoursAgo(int hours) {
    return 'hace $hours horas';
  }

  @override
  String get timeYesterday => 'ayer';

  @override
  String timeDaysAgo(int days) {
    return 'hace $days días';
  }

  @override
  String get errorLoadFailed => 'Error al cargar';

  @override
  String get errorRetry => 'Reintentar';

  @override
  String get errorNoInternet => 'Sin conexión a internet';

  @override
  String get onboardingWelcomeTitle => 'Bienvenido a Itqan';

  @override
  String get onboardingWelcomeSubtitle => 'Perfecciona tu recitación del Corán';

  @override
  String get onboardingLevelTitle => '¿Cuál es tu nivel?';

  @override
  String get onboardingLevelBeginner => 'Principiante — Aprendiendo a leer';

  @override
  String get onboardingLevelIntermediate =>
      'Intermedio — Quiero mejorar el tajweed';

  @override
  String get onboardingLevelAdvanced =>
      'Avanzado — Quiero perfeccionar la recitación';

  @override
  String get onboardingGoalTitle => '¿Cuántos minutos al día?';

  @override
  String get onboardingStartBtn => 'Comenzar con Al-Fatiha';

  @override
  String get onboardingContinue => 'Continuar';

  @override
  String get wordDetailClose => 'Cerrar';

  @override
  String get wordDetailYouSaid => 'Lo que dijiste';

  @override
  String get wordDetailCorrect => 'Correcto';

  @override
  String get wordDetailTajweedRule => 'Regla de tajweed';

  @override
  String get wordDetailPracticeAyah => 'Practica esta aleya';

  @override
  String get aboutTitle => 'Acerca de';

  @override
  String get aboutWhoWeAre => 'Quiénes somos';

  @override
  String get aboutContact => 'Contacto';

  @override
  String get aboutWhatsapp => 'WhatsApp';

  @override
  String get aboutEmail => 'Correo electrónico';

  @override
  String get adhkarMorning => 'Recuerdos matutinos';

  @override
  String get adhkarEvening => 'Recuerdos vespertinos';

  @override
  String get adhkarSleep => 'Recuerdos antes de dormir';

  @override
  String get adhkarRepeatCount => 'Número de repeticiones';

  @override
  String get duasTitle => 'Súplicas';

  @override
  String get duasCopied => 'Súplica copiada';

  @override
  String get smartAdhkarTitle => 'Recuerdos inteligentes';

  @override
  String get aiChatTitle => 'Asistente de IA';

  @override
  String get aiChatHint => 'Escribe tu pregunta...';

  @override
  String get aiChatSend => 'Enviar';

  @override
  String get audioQuranTitle => 'Corán en audio';

  @override
  String get audioQuranSearchHint => 'Buscar sura...';

  @override
  String get audioQuranSearchTooltip => 'Buscar';

  @override
  String get loginEmail => 'Correo electrónico';

  @override
  String get loginPassword => 'Contraseña';

  @override
  String get loginSignIn => 'Iniciar sesión';

  @override
  String get loginOr => 'o';

  @override
  String get registerTitle => 'Crear cuenta';

  @override
  String get registerFullName => 'Nombre completo';

  @override
  String get registerEmail => 'Correo electrónico';

  @override
  String get registerPhone => 'Número de teléfono';

  @override
  String get registerPassword => 'Contraseña';

  @override
  String get registerReferralCode => 'Código de referido';

  @override
  String get registerValidation => 'Por favor completa todos los campos';

  @override
  String get registerGoogleError => 'No se pudo iniciar sesión con Google';

  @override
  String get registerError => 'No se pudo crear la cuenta';

  @override
  String get registerNotifError => 'No se pudieron activar las notificaciones';

  @override
  String get prayerTimesTitle => 'Horarios de oración';

  @override
  String get prayerFajr => 'Fayer';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get prayerSunrise => 'Amanecer';

  @override
  String get qiblaTitle => 'Qibla';

  @override
  String get qiblaDirection => 'Dirección de la Qibla';

  @override
  String get qiblaLoading => 'Determinando dirección...';

  @override
  String get qiblaError => 'No se pudo determinar la dirección de la Qibla';

  @override
  String get nearbyMosquesTitle => 'Mezquitas cercanas';

  @override
  String get nearbyMosquesLoading => 'Buscando mezquitas...';

  @override
  String get nearbyMosquesError => 'No se pudieron cargar las mezquitas';

  @override
  String get nearbyMosquesEmpty => 'No se encontraron mezquitas cercanas';

  @override
  String get hijriCalendarTitle => 'Calendario Hijri';

  @override
  String get tasbihTitle => 'Tasbih';

  @override
  String get tasbihReset => 'Reiniciar';

  @override
  String get tasbihResetConfirm => '¿Deseas reiniciar el contador?';

  @override
  String get tasbihResetYes => 'Sí';

  @override
  String get tasbihResetCancel => 'Cancelar';

  @override
  String get tafsirTitle => 'Tafsir';

  @override
  String get tafsirNoSurahs => 'No hay suras disponibles';

  @override
  String get tafsirNoAyahs => 'No hay aleyas disponibles';

  @override
  String get tafsirRetry => 'Reintentar';

  @override
  String get zakatTitle => 'Calculadora de Zakat';

  @override
  String get zakatCurrency => 'Moneda';

  @override
  String get zakatWaterMethod => 'Método de riego';

  @override
  String get zakatRain => 'Agua de lluvia';

  @override
  String get zakatCost => 'Costoso';

  @override
  String get waqfTitle => 'Waqf';

  @override
  String get waqfSubtitle => 'Donación Waqf';

  @override
  String get waqfStats => 'Estadísticas del Waqf';

  @override
  String get sacredPlacesTitle => 'Lugares sagrados';

  @override
  String get sacredPlacesComingSoon => 'Próximamente...';

  @override
  String get tajweedLessonsTitle => 'Lecciones de tajweed';

  @override
  String get tajweedMushafTooltip => 'Abrir el Mushaf';

  @override
  String get hadithadTitle => 'Hadices del Profeta';

  @override
  String get loginSessionExpired =>
      'Tu sesión ha expirado. Por favor inicia sesión nuevamente.';

  @override
  String get loginRestoreCredentialsError =>
      'No se pudieron restaurar los datos de inicio de sesión.';

  @override
  String get loginEnterEmailPassword => 'Ingresa tu correo y contraseña.';

  @override
  String loginGoogleFailed(String message) {
    return 'Inicio de sesión con Google fallido: $message';
  }

  @override
  String get loginGoogleSuccess => 'Inicio de sesión con Google exitoso.';

  @override
  String loginGoogleError(String error) {
    return 'Ocurrió un error al iniciar sesión con Google: $error';
  }

  @override
  String get loginNotifDisabled =>
      'No se pudieron activar las notificaciones del dispositivo.';

  @override
  String loginNotifError(String error) {
    return 'No se pudo registrar este dispositivo para notificaciones: $error';
  }

  @override
  String get loginSubtitle => 'Perfecciona tu recitación del Corán';

  @override
  String get loginTitle => 'Iniciar sesión';

  @override
  String get loginRememberMe => 'Recuérdame';

  @override
  String get loginCreateAccount => 'Crear una cuenta';

  @override
  String get loginContinueAsGuest => 'Continuar como invitado';

  @override
  String get navPrayer => 'Oración';

  @override
  String get navTasbih => 'Tasbih';

  @override
  String get navMore => 'Más';

  @override
  String get prayerBannerLive => 'En vivo';

  @override
  String prayerBannerRemaining(String time) {
    return 'Falta para el Adhan $time';
  }

  @override
  String get unitSecond => 'Seg';

  @override
  String get unitMinute => 'Min';

  @override
  String get unitHour => 'Hrs';

  @override
  String get prayerBannerTimetable => 'Horarios';

  @override
  String get prayerBannerListenAdhan => 'Escuchar Adhan';

  @override
  String get prayerBannerStopAdhan => 'Detener Adhan';

  @override
  String prayerBannerAdhanError(String error) {
    return 'No se pudo reproducir el Adhan: $error';
  }

  @override
  String get homeDailySpace => 'Tu espacio diario';

  @override
  String get homeViewAll => 'Ver todo';

  @override
  String get homeAllServices => 'Todos los servicios islámicos';

  @override
  String homeServicesCount(int count) {
    return '$count servicios';
  }

  @override
  String get homeSearchServicesHint => 'Buscar servicio, sura o dhikr...';

  @override
  String get homeNoMatchingServices =>
      'No hay servicios que coincidan con tu búsqueda';

  @override
  String get homeFooterMotivation =>
      'Un pequeño paso cada día genera un gran impacto';

  @override
  String get homeDailyWirdTag => 'Wird diario';

  @override
  String get homeSampleSurah => 'Sura Al-Kahf';

  @override
  String get homeSamplePageProgress => 'Página 293 de 604 • Hizb 30';

  @override
  String get homeContinueReadingShort => 'Seguir leyendo';

  @override
  String get homeQuranTeacherTitle => 'Profesor de Corán';

  @override
  String get homeQuranTeacherSub => 'Memoriza, recita y repasa';

  @override
  String get homeTasbihSubSample => 'SubhanAllah 33/100';

  @override
  String get homeAdhkarEveningSub => '2 de 5 completados';

  @override
  String get homeDuaOfDay => 'Súplica del día';

  @override
  String get homeDuaOfDaySub => 'Súplica para la facilidad';

  @override
  String get homeEveningAdhkarFortress => 'Tu fortaleza diaria y paz';

  @override
  String get svcPrayerSub => 'Horarios de Adhan y oración';

  @override
  String get svcMushafTitle => 'Noble Mushaf';

  @override
  String get svcMushafSub => 'Lee y reflexiona';

  @override
  String get svcQiblaSub => 'Dirección exacta de la Qibla';

  @override
  String get svcTasbihSub => 'Contador de tasbih';

  @override
  String get svcAdhkarTitle => 'Adhkar y Súplicas';

  @override
  String get svcAdhkarSub => 'Mañana, tarde y súplicas';

  @override
  String get svcHadithTitle => 'Hadiz del día';

  @override
  String get svcHadithSub => 'Dichos proféticos';

  @override
  String get svcZakatSub => 'Calcula tu zakat';

  @override
  String get svcCalendarSub => 'Eventos y días blancos';

  @override
  String get svcPrayerScheduleTitle => 'Tabla de oraciones';

  @override
  String get svcPrayerScheduleSub => 'Horario mensual';

  @override
  String get svcNearbyMosquesSub => 'Encuentra la mezquita más cercana';

  @override
  String get svcFastingTitle => 'Ayuno';

  @override
  String get svcFastingSub => 'Imsak, Iftar y recordatorios';

  @override
  String get svcHajjTitle => 'Hajj y Umrah';

  @override
  String get svcHajjSub => 'Pasos y rituales';

  @override
  String get svcRuqyahTitle => 'Protección y Ruqyah';

  @override
  String get svcRuqyahSub => 'Súplicas de protección';

  @override
  String get svcAsmaTitle => 'Nombres de Allah';

  @override
  String get svcAsmaSub => '99 nombres y significados';

  @override
  String get svcSeerahTitle => 'Biografía Profética';

  @override
  String get svcSeerahSub => 'Hitos de la Sira';

  @override
  String get svcPrayerGuideTitle => 'Aprender a orar';

  @override
  String get svcPrayerGuideSub => 'Paso a paso para todos';

  @override
  String get svcWaqfTitle => 'Caridad y Waqf';

  @override
  String get svcWaqfSub => 'Puertas del bien y dar';

  @override
  String get svcAudioSub => 'Recitaciones de recitadores';

  @override
  String get svcDuasTitle => 'Súplicas selectas';

  @override
  String get svcDuasSub => 'Súplicas auténticas';

  @override
  String get svcSettingsSub => 'Personalizar la app';

  @override
  String get svcScreenshotTitle => 'Tarjetas 📸';

  @override
  String get svcScreenshotSub => 'Comparte tarjetas y versos';

  @override
  String get svcAiDocTitle => 'Guía del asistente 📄';

  @override
  String get svcAiDocSub => 'Guía y servicios de IA';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String settingsPrayerNotifError(String error) {
    return 'No se pudieron configurar las notificaciones: $error';
  }

  @override
  String get settingsViewSourceGithub => 'Ver código fuente en GitHub';

  @override
  String get drawerDefaultUser => 'Abdullah';

  @override
  String get drawerDefaultSubtitle => 'Nivel 7 • Buscador • 860 pts';

  @override
  String get drawerMainNav => 'Navegación principal';

  @override
  String get drawerHomeSub => 'Panel diario';

  @override
  String get drawerScreenshotTitle => 'Captura de pantalla';

  @override
  String get drawerScreenshotSub => 'Captura completa 📸';

  @override
  String get drawerCirclesTitle => 'Mis círculos';

  @override
  String get drawerCirclesSub => 'Círculos de familia y amigos';

  @override
  String get drawerTasksTitle => 'Mis tareas en círculos';

  @override
  String get drawerTasksSub => '4 de 9 tareas completadas';

  @override
  String get drawerInvitationsTitle => 'Mis invitaciones';

  @override
  String get drawerInvitationsSub => 'Invita a tus seres queridos';

  @override
  String get drawerFazakkirTitle => 'Fazakkir';

  @override
  String get drawerFazakkirSub => 'Recordatorio inteligente';

  @override
  String get drawerNearbyMosquesSub => 'Ubicar mezquitas y horarios';

  @override
  String get drawerPrayerNotifTitle => 'Notificaciones de oración';

  @override
  String get drawerPrayerNotifSub => 'Adhan y alertas de 5 oraciones';

  @override
  String get drawerSysNotifTitle => 'Notificaciones del sistema';

  @override
  String get drawerSysNotifSub => 'Mensajes del sistema y tareas';

  @override
  String get drawerItqanWorldTitle => 'Mundo Itqan';

  @override
  String get drawerItqanWorldSub => '20 misiones • Junta puntos';

  @override
  String get drawerProfileRefTitle => 'Mi perfil y código';

  @override
  String get drawerProfileRefSub => 'ITQ-8X4K2 • Copiar y compartir';

  @override
  String get drawerShareCardsTitle => 'Tarjetas para compartir';

  @override
  String get drawerShareCardsSub => 'Imágenes islámicas para compartir';

  @override
  String get drawerTopTenTitle => 'Top 10 Clasificación';

  @override
  String get drawerTopTenSub => 'Clasificación de esta semana';

  @override
  String get drawerBadgesTitle => 'Insignias y logros';

  @override
  String get drawerBadgesSub => '12 insignias te esperan';

  @override
  String get drawerSettingsSub => 'Alertas, ubicación y tema';

  @override
  String get drawerLanguageSub => '10 idiomas disponibles';

  @override
  String get drawerAiSub => 'Pregunta sobre culto y fiqh';

  @override
  String get drawerHelpDocTitle => 'Guía del asistente';

  @override
  String get drawerHelpDocSub => 'Guía de cambios 📄';

  @override
  String get drawerKidsTitle => 'Modo Niños';

  @override
  String get drawerKidsSub => 'Historias y adhkar simples';

  @override
  String get drawerWaqfTitle => 'Caridad continua (Waqf)';

  @override
  String get drawerWaqfSub => 'Agua, patrocinio y waqf';

  @override
  String get drawerContributorsTitle => 'Gracias a los colaboradores';

  @override
  String get drawerContributorsSub => 'Creadores del bien';

  @override
  String get drawerAboutSub => 'Nuestra visión y versión';

  @override
  String get drawerAccountSection => 'Cuenta';

  @override
  String drawerUserLocationSub(String name) {
    return '$name • La Meca';
  }

  @override
  String get drawerGuestSub => 'Invitado Itqan • Toca para iniciar';

  @override
  String get drawerLogout => 'Cerrar sesión';

  @override
  String get drawerLoginHint => 'Guarda tu wird y tareas';

  @override
  String get drawerLogoutHint => 'Hasta pronto';

  @override
  String get drawerFooterVersion =>
      'Itqan • Compañero de vida islámica v2.5 🕌';

  @override
  String get svcUmrahTitle => 'Umrah';

  @override
  String get svcUmrahSub => 'Ritos, contadores y súplicas';

  @override
  String get svcInheritanceTitle => 'Herencia';

  @override
  String get svcInheritanceSub => 'Cálculo de herencia y herederos';

  @override
  String get smartAdhkarTraveler => 'Viajero';

  @override
  String get smartAdhkarTravelerDesc => 'Súplicas de viaje';

  @override
  String get smartAdhkarSick => 'Enfermo';

  @override
  String get smartAdhkarSickDesc => 'Súplicas de curación';

  @override
  String get smartAdhkarRain => 'Lluvia';

  @override
  String get smartAdhkarRainDesc => 'Adhkar para lluvia y truenos';

  @override
  String get smartAdhkarMosque => 'En la mezquita';

  @override
  String get smartAdhkarMosqueDesc => 'Entrada y salida de la mezquita';

  @override
  String get smartAdhkarHome => 'En casa';

  @override
  String get smartAdhkarHomeDesc => 'Entrada y salida del hogar';

  @override
  String get smartAdhkarSadness => 'Triste o preocupado';

  @override
  String get smartAdhkarSadnessDesc => 'Súplicas contra la ansiedad y tristeza';

  @override
  String get smartAdhkarHeaderDesc =>
      'Elige tu situación o lugar actual y te mostraremos las súplicas adecuadas.';

  @override
  String get zakatTabMoney => 'Dinero';

  @override
  String get zakatTabCrops => 'Cosechas';

  @override
  String get zakatTabMinerals => 'Minerales';

  @override
  String get zakatTabLivestock => 'Ganado';

  @override
  String get zakatSelectCurrency => 'Seleccionar moneda (Predeterminado: YER)';

  @override
  String get waqfYouMakeDiff => 'Estás marcando la diferencia';

  @override
  String get waqfEveryPage =>
      'Cada página leída y cada tasbih cuenta como una buena obra duradera.';

  @override
  String get waqfYourStats => 'Tus estadísticas reales:';

  @override
  String get waqfAyahRead => 'Aleyas leídas';

  @override
  String get waqfKhatmahCompleted => 'Khatmahs completados';

  @override
  String get waqfTasbihUnit => 'Tasbihs';

  @override
  String get waqfReadAyahBtn => '+ Leer aleya';

  @override
  String get waqfTasbihBtn => '+ Tasbih';

  @override
  String get waqfFetchError => 'Error al obtener datos';

  @override
  String get waqfConnectionError => 'Error de conexión';

  @override
  String nearbyMosquesDiscovered(int count) {
    return 'Mezquitas encontradas ($count)';
  }

  @override
  String get nearbyMosquesClosestFirst => 'El más cercano primero';
}
