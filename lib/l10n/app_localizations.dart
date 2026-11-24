import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_uz.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('tr'),
    Locale('ur'),
    Locale('uz')
  ];

  /// No description provided for @appName.
  ///
  /// In ar, this message translates to:
  /// **'إتقان'**
  String get appName;

  /// No description provided for @navHome.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get navHome;

  /// No description provided for @navQuran.
  ///
  /// In ar, this message translates to:
  /// **'القرآن'**
  String get navQuran;

  /// No description provided for @navProgress.
  ///
  /// In ar, this message translates to:
  /// **'التقدم'**
  String get navProgress;

  /// No description provided for @navSettings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get navSettings;

  /// No description provided for @homeGreeting.
  ///
  /// In ar, this message translates to:
  /// **'السلام عليكم'**
  String get homeGreeting;

  /// No description provided for @homeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك في إتقان'**
  String get homeSubtitle;

  /// No description provided for @homeContinueReading.
  ///
  /// In ar, this message translates to:
  /// **'متابعة القراءة'**
  String get homeContinueReading;

  /// No description provided for @homeStartReading.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ بالفاتحة'**
  String get homeStartReading;

  /// No description provided for @homeContinueBtn.
  ///
  /// In ar, this message translates to:
  /// **'متابعة ←'**
  String get homeContinueBtn;

  /// No description provided for @homeStartFromBeginning.
  ///
  /// In ar, this message translates to:
  /// **'من البداية ١'**
  String get homeStartFromBeginning;

  /// No description provided for @homeLastRead.
  ///
  /// In ar, this message translates to:
  /// **'آخر قراءة'**
  String get homeLastRead;

  /// No description provided for @homePracticeMode.
  ///
  /// In ar, this message translates to:
  /// **'وضع الممارسة'**
  String get homePracticeMode;

  /// No description provided for @homeReadMode.
  ///
  /// In ar, this message translates to:
  /// **'وضع القراءة'**
  String get homeReadMode;

  /// No description provided for @homeListenMode.
  ///
  /// In ar, this message translates to:
  /// **'وضع الاستماع'**
  String get homeListenMode;

  /// No description provided for @homeProgressMode.
  ///
  /// In ar, this message translates to:
  /// **'التقدم'**
  String get homeProgressMode;

  /// No description provided for @quranTitle.
  ///
  /// In ar, this message translates to:
  /// **'القرآن الكريم'**
  String get quranTitle;

  /// No description provided for @quranSurahsTab.
  ///
  /// In ar, this message translates to:
  /// **'السور'**
  String get quranSurahsTab;

  /// No description provided for @quranJuzTab.
  ///
  /// In ar, this message translates to:
  /// **'الأجزاء'**
  String get quranJuzTab;

  /// No description provided for @quranSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن سورة...'**
  String get quranSearchHint;

  /// No description provided for @quranAyahCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} آيات'**
  String quranAyahCount(int count);

  /// No description provided for @quranMakki.
  ///
  /// In ar, this message translates to:
  /// **'مكية'**
  String get quranMakki;

  /// No description provided for @quranMadani.
  ///
  /// In ar, this message translates to:
  /// **'مدنية'**
  String get quranMadani;

  /// No description provided for @quranJuzLabel.
  ///
  /// In ar, this message translates to:
  /// **'الجزء {number}'**
  String quranJuzLabel(int number);

  /// No description provided for @quranReadBtn.
  ///
  /// In ar, this message translates to:
  /// **'قراءة'**
  String get quranReadBtn;

  /// No description provided for @quranPracticeBtn.
  ///
  /// In ar, this message translates to:
  /// **'ممارسة'**
  String get quranPracticeBtn;

  /// No description provided for @mushafPage.
  ///
  /// In ar, this message translates to:
  /// **'صفحة {page}'**
  String mushafPage(int page);

  /// No description provided for @mushafJuz.
  ///
  /// In ar, this message translates to:
  /// **'الجزء {number}'**
  String mushafJuz(int number);

  /// No description provided for @mushafBookmarkSaved.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ الإشارة ✓'**
  String get mushafBookmarkSaved;

  /// No description provided for @mushafBookmarkRemoved.
  ///
  /// In ar, this message translates to:
  /// **'تمت إزالة الإشارة'**
  String get mushafBookmarkRemoved;

  /// No description provided for @mushafJumpToPage.
  ///
  /// In ar, this message translates to:
  /// **'انتقل إلى صفحة'**
  String get mushafJumpToPage;

  /// No description provided for @mushafJumpConfirm.
  ///
  /// In ar, this message translates to:
  /// **'انتقال'**
  String get mushafJumpConfirm;

  /// No description provided for @mushafJumpCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get mushafJumpCancel;

  /// No description provided for @mushafTranslationToggle.
  ///
  /// In ar, this message translates to:
  /// **'الترجمة'**
  String get mushafTranslationToggle;

  /// No description provided for @mushafTajweedToggle.
  ///
  /// In ar, this message translates to:
  /// **'التجويد'**
  String get mushafTajweedToggle;

  /// No description provided for @recitationTitle.
  ///
  /// In ar, this message translates to:
  /// **'التلاوة'**
  String get recitationTitle;

  /// No description provided for @recitationListenFirst.
  ///
  /// In ar, this message translates to:
  /// **'استمع أولاً'**
  String get recitationListenFirst;

  /// No description provided for @recitationRecord.
  ///
  /// In ar, this message translates to:
  /// **'سجّل'**
  String get recitationRecord;

  /// No description provided for @recitationStop.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف'**
  String get recitationStop;

  /// No description provided for @recitationRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get recitationRetry;

  /// No description provided for @expected_text_label.
  ///
  /// In ar, this message translates to:
  /// **'النص المتوقع'**
  String get expected_text_label;

  /// No description provided for @retry_button.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry_button;

  /// No description provided for @save_progress_button.
  ///
  /// In ar, this message translates to:
  /// **'حفظ التقدم'**
  String get save_progress_button;

  /// No description provided for @progress_saved_message.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التقدم'**
  String get progress_saved_message;

  /// No description provided for @transcript_label.
  ///
  /// In ar, this message translates to:
  /// **'نص التفريغ'**
  String get transcript_label;

  /// No description provided for @recitationNextAyah.
  ///
  /// In ar, this message translates to:
  /// **'الآية التالية ←'**
  String get recitationNextAyah;

  /// No description provided for @recitationRecording.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التسجيل'**
  String get recitationRecording;

  /// No description provided for @recitationProcessing.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ التحليل...'**
  String get recitationProcessing;

  /// No description provided for @recitationNextAyahLabel.
  ///
  /// In ar, this message translates to:
  /// **'الآية التالية'**
  String get recitationNextAyahLabel;

  /// No description provided for @recitationLastAyah.
  ///
  /// In ar, this message translates to:
  /// **'هذه آخر آية'**
  String get recitationLastAyah;

  /// No description provided for @resultsTitle.
  ///
  /// In ar, this message translates to:
  /// **'النتائج'**
  String get resultsTitle;

  /// No description provided for @resultsOverallScore.
  ///
  /// In ar, this message translates to:
  /// **'النتيجة الإجمالية'**
  String get resultsOverallScore;

  /// No description provided for @resultsWordAccuracy.
  ///
  /// In ar, this message translates to:
  /// **'دقة الكلمات'**
  String get resultsWordAccuracy;

  /// No description provided for @resultsLetterAccuracy.
  ///
  /// In ar, this message translates to:
  /// **'دقة الحروف'**
  String get resultsLetterAccuracy;

  /// No description provided for @resultsTajweed.
  ///
  /// In ar, this message translates to:
  /// **'التجويد'**
  String get resultsTajweed;

  /// No description provided for @resultsFluency.
  ///
  /// In ar, this message translates to:
  /// **'الطلاقة'**
  String get resultsFluency;

  /// No description provided for @resultsExcellent.
  ///
  /// In ar, this message translates to:
  /// **'ممتاز! ما شاء الله'**
  String get resultsExcellent;

  /// No description provided for @resultsGood.
  ///
  /// In ar, this message translates to:
  /// **'أداء جيد! استمر'**
  String get resultsGood;

  /// No description provided for @resultsNeedsWork.
  ///
  /// In ar, this message translates to:
  /// **'هيا نتحسن معاً'**
  String get resultsNeedsWork;

  /// No description provided for @resultsMistakeCards.
  ///
  /// In ar, this message translates to:
  /// **'الأخطاء'**
  String get resultsMistakeCards;

  /// No description provided for @resultsHearCorrect.
  ///
  /// In ar, this message translates to:
  /// **'استمع للصحيح'**
  String get resultsHearCorrect;

  /// No description provided for @resultsMyAudio.
  ///
  /// In ar, this message translates to:
  /// **'تسجيلي'**
  String get resultsMyAudio;

  /// No description provided for @progressTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقدم'**
  String get progressTitle;

  /// No description provided for @progressWeeklySummary.
  ///
  /// In ar, this message translates to:
  /// **'ملخص الأسبوع'**
  String get progressWeeklySummary;

  /// No description provided for @progressSessions.
  ///
  /// In ar, this message translates to:
  /// **'جلسات'**
  String get progressSessions;

  /// No description provided for @progressMinutes.
  ///
  /// In ar, this message translates to:
  /// **'دقيقة'**
  String get progressMinutes;

  /// No description provided for @progressAvgScore.
  ///
  /// In ar, this message translates to:
  /// **'متوسط النتيجة'**
  String get progressAvgScore;

  /// No description provided for @progressStreak.
  ///
  /// In ar, this message translates to:
  /// **'سلسلة {days} يوم'**
  String progressStreak(int days);

  /// No description provided for @progressActivity.
  ///
  /// In ar, this message translates to:
  /// **'نشاطي'**
  String get progressActivity;

  /// No description provided for @progressSurahsMastery.
  ///
  /// In ar, this message translates to:
  /// **'إتقان السور'**
  String get progressSurahsMastery;

  /// No description provided for @progressFocusAreas.
  ///
  /// In ar, this message translates to:
  /// **'مجالات التحسين'**
  String get progressFocusAreas;

  /// No description provided for @progressNoData.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ التلاوة لرؤية تقدمك'**
  String get progressNoData;

  /// No description provided for @progressTajweedMastery.
  ///
  /// In ar, this message translates to:
  /// **'إتقان التجويد'**
  String get progressTajweedMastery;

  /// No description provided for @teacher_home_title.
  ///
  /// In ar, this message translates to:
  /// **'شاشة المعلم'**
  String get teacher_home_title;

  /// No description provided for @settingsTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settingsTitle;

  /// No description provided for @settingsProfile.
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي'**
  String get settingsProfile;

  /// No description provided for @settingsName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get settingsName;

  /// No description provided for @settingsLevel.
  ///
  /// In ar, this message translates to:
  /// **'مستوى التلاوة'**
  String get settingsLevel;

  /// No description provided for @settingsLevelBeginner.
  ///
  /// In ar, this message translates to:
  /// **'مبتدئ'**
  String get settingsLevelBeginner;

  /// No description provided for @settingsLevelIntermediate.
  ///
  /// In ar, this message translates to:
  /// **'متوسط'**
  String get settingsLevelIntermediate;

  /// No description provided for @settingsLevelAdvanced.
  ///
  /// In ar, this message translates to:
  /// **'متقدم'**
  String get settingsLevelAdvanced;

  /// No description provided for @settingsDailyGoal.
  ///
  /// In ar, this message translates to:
  /// **'الهدف اليومي'**
  String get settingsDailyGoal;

  /// No description provided for @settingsQuranDisplay.
  ///
  /// In ar, this message translates to:
  /// **'عرض القرآن'**
  String get settingsQuranDisplay;

  /// No description provided for @settingsScript.
  ///
  /// In ar, this message translates to:
  /// **'الرسم الإملائي'**
  String get settingsScript;

  /// No description provided for @settingsFontSize.
  ///
  /// In ar, this message translates to:
  /// **'حجم الخط'**
  String get settingsFontSize;

  /// No description provided for @settingsTajweedColors.
  ///
  /// In ar, this message translates to:
  /// **'ألوان التجويد'**
  String get settingsTajweedColors;

  /// No description provided for @settingsTranslationLanguage.
  ///
  /// In ar, this message translates to:
  /// **'لغة الترجمة'**
  String get settingsTranslationLanguage;

  /// No description provided for @settingsAudio.
  ///
  /// In ar, this message translates to:
  /// **'الصوت'**
  String get settingsAudio;

  /// No description provided for @settingsQari.
  ///
  /// In ar, this message translates to:
  /// **'القارئ'**
  String get settingsQari;

  /// No description provided for @settingsPlaybackSpeed.
  ///
  /// In ar, this message translates to:
  /// **'سرعة التشغيل'**
  String get settingsPlaybackSpeed;

  /// No description provided for @settingsScoring.
  ///
  /// In ar, this message translates to:
  /// **'التقييم'**
  String get settingsScoring;

  /// No description provided for @settingsDifficulty.
  ///
  /// In ar, this message translates to:
  /// **'مستوى الصعوبة'**
  String get settingsDifficulty;

  /// No description provided for @settingsApp.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق'**
  String get settingsApp;

  /// No description provided for @settingsTheme.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get settingsTheme;

  /// No description provided for @settingsLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get settingsLanguage;

  /// No description provided for @settingsNotifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get settingsNotifications;

  /// No description provided for @settingsAbout.
  ///
  /// In ar, this message translates to:
  /// **'حول التطبيق'**
  String get settingsAbout;

  /// No description provided for @settingsVersion.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار'**
  String get settingsVersion;

  /// No description provided for @settingsOpenSource.
  ///
  /// In ar, this message translates to:
  /// **'مفتوح المصدر — رخصة MIT'**
  String get settingsOpenSource;

  /// No description provided for @settingsCredits.
  ///
  /// In ar, this message translates to:
  /// **'مصادر البيانات: quran.com • EveryAyah.com'**
  String get settingsCredits;

  /// No description provided for @settingsBookmarks.
  ///
  /// In ar, this message translates to:
  /// **'الإشارات المرجعية'**
  String get settingsBookmarks;

  /// No description provided for @settingsSaveLanguageError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر حفظ اللغة'**
  String get settingsSaveLanguageError;

  /// No description provided for @settingsLangArabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get settingsLangArabic;

  /// No description provided for @settingsLangEnglish.
  ///
  /// In ar, this message translates to:
  /// **'الإنجليزية'**
  String get settingsLangEnglish;

  /// No description provided for @settingsLangFrench.
  ///
  /// In ar, this message translates to:
  /// **'الفرنسية'**
  String get settingsLangFrench;

  /// No description provided for @settingsLangTurkish.
  ///
  /// In ar, this message translates to:
  /// **'التركية'**
  String get settingsLangTurkish;

  /// No description provided for @settingsLangUrdu.
  ///
  /// In ar, this message translates to:
  /// **'الأردية'**
  String get settingsLangUrdu;

  /// No description provided for @settingsLangBengali.
  ///
  /// In ar, this message translates to:
  /// **'البنغالية'**
  String get settingsLangBengali;

  /// No description provided for @settingsLangHindi.
  ///
  /// In ar, this message translates to:
  /// **'الهندية'**
  String get settingsLangHindi;

  /// No description provided for @settingsLangSpanish.
  ///
  /// In ar, this message translates to:
  /// **'الإسبانية'**
  String get settingsLangSpanish;

  /// No description provided for @settingsLangIndonesian.
  ///
  /// In ar, this message translates to:
  /// **'الإندونيسية'**
  String get settingsLangIndonesian;

  /// No description provided for @settingsLangUzbek.
  ///
  /// In ar, this message translates to:
  /// **'الأوزبكية'**
  String get settingsLangUzbek;

  /// No description provided for @bookmarksTitle.
  ///
  /// In ar, this message translates to:
  /// **'الإشارات المرجعية'**
  String get bookmarksTitle;

  /// No description provided for @bookmarksEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشارات بعد'**
  String get bookmarksEmpty;

  /// No description provided for @bookmarksEmptyHint.
  ///
  /// In ar, this message translates to:
  /// **'اضغط ⊕ أثناء القراءة لحفظ موضعك'**
  String get bookmarksEmptyHint;

  /// No description provided for @bookmarksPageLabel.
  ///
  /// In ar, this message translates to:
  /// **'صفحة {page}'**
  String bookmarksPageLabel(int page);

  /// No description provided for @timeJustNow.
  ///
  /// In ar, this message translates to:
  /// **'الآن'**
  String get timeJustNow;

  /// No description provided for @timeMinutesAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {minutes} دقيقة'**
  String timeMinutesAgo(int minutes);

  /// No description provided for @timeHoursAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {hours} ساعة'**
  String timeHoursAgo(int hours);

  /// No description provided for @timeYesterday.
  ///
  /// In ar, this message translates to:
  /// **'أمس'**
  String get timeYesterday;

  /// No description provided for @timeDaysAgo.
  ///
  /// In ar, this message translates to:
  /// **'منذ {days} أيام'**
  String timeDaysAgo(int days);

  /// No description provided for @errorLoadFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر التحميل'**
  String get errorLoadFailed;

  /// No description provided for @errorRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get errorRetry;

  /// No description provided for @errorNoInternet.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت'**
  String get errorNoInternet;

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك في إتقان'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أتقِن تلاوة القرآن الكريم'**
  String get onboardingWelcomeSubtitle;

  /// No description provided for @onboardingLevelTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما مستواك؟'**
  String get onboardingLevelTitle;

  /// No description provided for @onboardingLevelBeginner.
  ///
  /// In ar, this message translates to:
  /// **'مبتدئ — أتعلم القراءة'**
  String get onboardingLevelBeginner;

  /// No description provided for @onboardingLevelIntermediate.
  ///
  /// In ar, this message translates to:
  /// **'متوسط — أريد تحسين التجويد'**
  String get onboardingLevelIntermediate;

  /// No description provided for @onboardingLevelAdvanced.
  ///
  /// In ar, this message translates to:
  /// **'متقدم — أريد إتقان التلاوة'**
  String get onboardingLevelAdvanced;

  /// No description provided for @onboardingGoalTitle.
  ///
  /// In ar, this message translates to:
  /// **'كم دقيقة يومياً؟'**
  String get onboardingGoalTitle;

  /// No description provided for @onboardingStartBtn.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ بالفاتحة'**
  String get onboardingStartBtn;

  /// No description provided for @onboardingContinue.
  ///
  /// In ar, this message translates to:
  /// **'متابعة'**
  String get onboardingContinue;

  /// No description provided for @wordDetailClose.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get wordDetailClose;

  /// No description provided for @wordDetailYouSaid.
  ///
  /// In ar, this message translates to:
  /// **'ما قلته'**
  String get wordDetailYouSaid;

  /// No description provided for @wordDetailCorrect.
  ///
  /// In ar, this message translates to:
  /// **'الصحيح'**
  String get wordDetailCorrect;

  /// No description provided for @wordDetailTajweedRule.
  ///
  /// In ar, this message translates to:
  /// **'قاعدة التجويد'**
  String get wordDetailTajweedRule;

  /// No description provided for @wordDetailPracticeAyah.
  ///
  /// In ar, this message translates to:
  /// **'تدرّب على هذه الآية'**
  String get wordDetailPracticeAyah;

  /// No description provided for @aboutTitle.
  ///
  /// In ar, this message translates to:
  /// **'حول التطبيق'**
  String get aboutTitle;

  /// No description provided for @aboutWhoWeAre.
  ///
  /// In ar, this message translates to:
  /// **'من نحن'**
  String get aboutWhoWeAre;

  /// No description provided for @aboutContact.
  ///
  /// In ar, this message translates to:
  /// **'تواصل معنا'**
  String get aboutContact;

  /// No description provided for @aboutWhatsapp.
  ///
  /// In ar, this message translates to:
  /// **'واتساب'**
  String get aboutWhatsapp;

  /// No description provided for @aboutEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get aboutEmail;

  /// No description provided for @adhkarMorning.
  ///
  /// In ar, this message translates to:
  /// **'أذكار الصباح'**
  String get adhkarMorning;

  /// No description provided for @adhkarEvening.
  ///
  /// In ar, this message translates to:
  /// **'أذكار المساء'**
  String get adhkarEvening;

  /// No description provided for @adhkarSleep.
  ///
  /// In ar, this message translates to:
  /// **'أذكار النوم'**
  String get adhkarSleep;

  /// No description provided for @adhkarRepeatCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد مرات الترديد'**
  String get adhkarRepeatCount;

  /// No description provided for @duasTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأدعية'**
  String get duasTitle;

  /// No description provided for @duasCopied.
  ///
  /// In ar, this message translates to:
  /// **'تم نسخ الدعاء'**
  String get duasCopied;

  /// No description provided for @smartAdhkarTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأذكار الذكية'**
  String get smartAdhkarTitle;

  /// No description provided for @aiChatTitle.
  ///
  /// In ar, this message translates to:
  /// **'المساعد الذكي'**
  String get aiChatTitle;

  /// No description provided for @aiChatHint.
  ///
  /// In ar, this message translates to:
  /// **'اكتب سؤالك هنا...'**
  String get aiChatHint;

  /// No description provided for @aiChatSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get aiChatSend;

  /// No description provided for @audioQuranTitle.
  ///
  /// In ar, this message translates to:
  /// **'القرآن الصوتي'**
  String get audioQuranTitle;

  /// No description provided for @audioQuranSearchHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن سورة...'**
  String get audioQuranSearchHint;

  /// No description provided for @audioQuranSearchTooltip.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get audioQuranSearchTooltip;

  /// No description provided for @loginEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get loginEmail;

  /// No description provided for @loginPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get loginPassword;

  /// No description provided for @loginSignIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginSignIn;

  /// No description provided for @loginOr.
  ///
  /// In ar, this message translates to:
  /// **'أو'**
  String get loginOr;

  /// No description provided for @registerTitle.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get registerTitle;

  /// No description provided for @registerFullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get registerFullName;

  /// No description provided for @registerEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get registerEmail;

  /// No description provided for @registerPhone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get registerPhone;

  /// No description provided for @registerPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get registerPassword;

  /// No description provided for @registerReferralCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز الإحالة'**
  String get registerReferralCode;

  /// No description provided for @registerValidation.
  ///
  /// In ar, this message translates to:
  /// **'يرجى ملء جميع الحقول'**
  String get registerValidation;

  /// No description provided for @registerGoogleError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تسجيل الدخول بجوجل'**
  String get registerGoogleError;

  /// No description provided for @registerError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر إنشاء الحساب'**
  String get registerError;

  /// No description provided for @registerNotifError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تفعيل الإشعارات'**
  String get registerNotifError;

  /// No description provided for @prayerTimesTitle.
  ///
  /// In ar, this message translates to:
  /// **'مواقيت الصلاة'**
  String get prayerTimesTitle;

  /// No description provided for @prayerFajr.
  ///
  /// In ar, this message translates to:
  /// **'الفجر'**
  String get prayerFajr;

  /// No description provided for @prayerDhuhr.
  ///
  /// In ar, this message translates to:
  /// **'الظهر'**
  String get prayerDhuhr;

  /// No description provided for @prayerAsr.
  ///
  /// In ar, this message translates to:
  /// **'العصر'**
  String get prayerAsr;

  /// No description provided for @prayerMaghrib.
  ///
  /// In ar, this message translates to:
  /// **'المغرب'**
  String get prayerMaghrib;

  /// No description provided for @prayerIsha.
  ///
  /// In ar, this message translates to:
  /// **'العشاء'**
  String get prayerIsha;

  /// No description provided for @prayerSunrise.
  ///
  /// In ar, this message translates to:
  /// **'الشروق'**
  String get prayerSunrise;

  /// No description provided for @qiblaTitle.
  ///
  /// In ar, this message translates to:
  /// **'القبلة'**
  String get qiblaTitle;

  /// No description provided for @qiblaDirection.
  ///
  /// In ar, this message translates to:
  /// **'اتجاه القبلة'**
  String get qiblaDirection;

  /// No description provided for @qiblaLoading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ تحديد الاتجاه...'**
  String get qiblaLoading;

  /// No description provided for @qiblaError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحديد اتجاه القبلة'**
  String get qiblaError;

  /// No description provided for @nearbyMosquesTitle.
  ///
  /// In ar, this message translates to:
  /// **'المساجد القريبة'**
  String get nearbyMosquesTitle;

  /// No description provided for @nearbyMosquesLoading.
  ///
  /// In ar, this message translates to:
  /// **'جارٍ البحث عن المساجد...'**
  String get nearbyMosquesLoading;

  /// No description provided for @nearbyMosquesError.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تحميل المساجد'**
  String get nearbyMosquesError;

  /// No description provided for @nearbyMosquesEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مساجد قريبة'**
  String get nearbyMosquesEmpty;

  /// No description provided for @hijriCalendarTitle.
  ///
  /// In ar, this message translates to:
  /// **'التقويم الهجري'**
  String get hijriCalendarTitle;

  /// No description provided for @tasbihTitle.
  ///
  /// In ar, this message translates to:
  /// **'السبحة'**
  String get tasbihTitle;

  /// No description provided for @tasbihReset.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الضبط'**
  String get tasbihReset;

  /// No description provided for @tasbihResetConfirm.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد إعادة ضبط العداد؟'**
  String get tasbihResetConfirm;

  /// No description provided for @tasbihResetYes.
  ///
  /// In ar, this message translates to:
  /// **'نعم'**
  String get tasbihResetYes;

  /// No description provided for @tasbihResetCancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get tasbihResetCancel;

  /// No description provided for @tafsirTitle.
  ///
  /// In ar, this message translates to:
  /// **'التفسير'**
  String get tafsirTitle;

  /// No description provided for @tafsirNoSurahs.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد سور'**
  String get tafsirNoSurahs;

  /// No description provided for @tafsirNoAyahs.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد آيات'**
  String get tafsirNoAyahs;

  /// No description provided for @tafsirRetry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get tafsirRetry;

  /// No description provided for @zakatTitle.
  ///
  /// In ar, this message translates to:
  /// **'حاسبة الزكاة'**
  String get zakatTitle;

  /// No description provided for @zakatCurrency.
  ///
  /// In ar, this message translates to:
  /// **'العملة'**
  String get zakatCurrency;

  /// No description provided for @zakatWaterMethod.
  ///
  /// In ar, this message translates to:
  /// **'طريقة حساب الماء'**
  String get zakatWaterMethod;

  /// No description provided for @zakatRain.
  ///
  /// In ar, this message translates to:
  /// **'مطري'**
  String get zakatRain;

  /// No description provided for @zakatCost.
  ///
  /// In ar, this message translates to:
  /// **'تكلفة'**
  String get zakatCost;

  /// No description provided for @waqfTitle.
  ///
  /// In ar, this message translates to:
  /// **'الوقف'**
  String get waqfTitle;

  /// No description provided for @waqfSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'تبرع بالوقف'**
  String get waqfSubtitle;

  /// No description provided for @waqfStats.
  ///
  /// In ar, this message translates to:
  /// **'إحصائيات الوقف'**
  String get waqfStats;

  /// No description provided for @sacredPlacesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأماكن المقدسة'**
  String get sacredPlacesTitle;

  /// No description provided for @sacredPlacesComingSoon.
  ///
  /// In ar, this message translates to:
  /// **'قريباً...'**
  String get sacredPlacesComingSoon;

  /// No description provided for @tajweedLessonsTitle.
  ///
  /// In ar, this message translates to:
  /// **'دروس التجويد'**
  String get tajweedLessonsTitle;

  /// No description provided for @tajweedMushafTooltip.
  ///
  /// In ar, this message translates to:
  /// **'فتح المصحف'**
  String get tajweedMushafTooltip;

  /// No description provided for @hadithadTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأحاديث النبوية'**
  String get hadithadTitle;

  /// No description provided for @loginSessionExpired.
  ///
  /// In ar, this message translates to:
  /// **'انتهت جلستك. يرجى تسجيل الدخول مجدداً'**
  String get loginSessionExpired;

  /// No description provided for @loginRestoreCredentialsError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر استعادة بيانات تسجيل الدخول المحفوظة'**
  String get loginRestoreCredentialsError;

  /// No description provided for @loginEnterEmailPassword.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال البريد الإلكتروني وكلمة المرور'**
  String get loginEnterEmailPassword;

  /// No description provided for @loginGoogleFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تسجيل الدخول باستخدام Google: {message}'**
  String loginGoogleFailed(String message);

  /// No description provided for @loginGoogleSuccess.
  ///
  /// In ar, this message translates to:
  /// **'تم تسجيل الدخول باستخدام Google بنجاح'**
  String get loginGoogleSuccess;

  /// No description provided for @loginGoogleError.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ أثناء تسجيل الدخول باستخدام Google: {error}'**
  String loginGoogleError(String error);

  /// No description provided for @loginNotifDisabled.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تفعيل إشعارات الجهاز'**
  String get loginNotifDisabled;

  /// No description provided for @loginNotifError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تسجيل الجهاز للإشعارات: {error}'**
  String loginNotifError(String error);

  /// No description provided for @loginSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'أتقن تلاوة القرآن الكريم'**
  String get loginSubtitle;

  /// No description provided for @loginTitle.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get loginTitle;

  /// No description provided for @loginRememberMe.
  ///
  /// In ar, this message translates to:
  /// **'تذكرني'**
  String get loginRememberMe;

  /// No description provided for @loginCreateAccount.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get loginCreateAccount;

  /// No description provided for @loginContinueAsGuest.
  ///
  /// In ar, this message translates to:
  /// **'المتابعة كضيف'**
  String get loginContinueAsGuest;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'bn',
        'en',
        'es',
        'fr',
        'hi',
        'id',
        'tr',
        'ur',
        'uz'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'tr':
      return AppLocalizationsTr();
    case 'ur':
      return AppLocalizationsUr();
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
