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
  /// **'المصحف المتكامل'**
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

  /// No description provided for @navPrayer.
  ///
  /// In ar, this message translates to:
  /// **'الصلاة'**
  String get navPrayer;

  /// No description provided for @navTasbih.
  ///
  /// In ar, this message translates to:
  /// **'التسبيح'**
  String get navTasbih;

  /// No description provided for @navMore.
  ///
  /// In ar, this message translates to:
  /// **'المزيد'**
  String get navMore;

  /// No description provided for @prayerBannerLive.
  ///
  /// In ar, this message translates to:
  /// **'مباشر'**
  String get prayerBannerLive;

  /// No description provided for @prayerBannerRemaining.
  ///
  /// In ar, this message translates to:
  /// **'متبقي حتى الأذان {time}'**
  String prayerBannerRemaining(String time);

  /// No description provided for @unitSecond.
  ///
  /// In ar, this message translates to:
  /// **'ثانية'**
  String get unitSecond;

  /// No description provided for @unitMinute.
  ///
  /// In ar, this message translates to:
  /// **'دقيقة'**
  String get unitMinute;

  /// No description provided for @unitHour.
  ///
  /// In ar, this message translates to:
  /// **'ساعات'**
  String get unitHour;

  /// No description provided for @prayerBannerTimetable.
  ///
  /// In ar, this message translates to:
  /// **'المواقيت'**
  String get prayerBannerTimetable;

  /// No description provided for @prayerBannerListenAdhan.
  ///
  /// In ar, this message translates to:
  /// **'استمع للأذان'**
  String get prayerBannerListenAdhan;

  /// No description provided for @prayerBannerStopAdhan.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الأذان'**
  String get prayerBannerStopAdhan;

  /// No description provided for @prayerBannerAdhanError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر تشغيل الأذان: {error}'**
  String prayerBannerAdhanError(String error);

  /// No description provided for @homeDailySpace.
  ///
  /// In ar, this message translates to:
  /// **'مساحتك اليومية'**
  String get homeDailySpace;

  /// No description provided for @homeViewAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get homeViewAll;

  /// No description provided for @homeAllServices.
  ///
  /// In ar, this message translates to:
  /// **'جميع الخدمات الإسلامية'**
  String get homeAllServices;

  /// No description provided for @homeServicesCount.
  ///
  /// In ar, this message translates to:
  /// **'{count} خدمة'**
  String homeServicesCount(int count);

  /// No description provided for @homeSearchServicesHint.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن خدمة، سورة، أو ذكر...'**
  String get homeSearchServicesHint;

  /// No description provided for @homeNoMatchingServices.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد خدمات مطابقة لبحثك'**
  String get homeNoMatchingServices;

  /// No description provided for @homeFooterMotivation.
  ///
  /// In ar, this message translates to:
  /// **'خطوة صغيرة كل يوم تصنع أثرًا كبيرًا'**
  String get homeFooterMotivation;

  /// No description provided for @homeDailyWirdTag.
  ///
  /// In ar, this message translates to:
  /// **'ورد اليوم'**
  String get homeDailyWirdTag;

  /// No description provided for @homeSampleSurah.
  ///
  /// In ar, this message translates to:
  /// **'سورة الكهف'**
  String get homeSampleSurah;

  /// No description provided for @homeSamplePageProgress.
  ///
  /// In ar, this message translates to:
  /// **'الصفحة 293 من 604 • الحزب 30'**
  String get homeSamplePageProgress;

  /// No description provided for @homeContinueReadingShort.
  ///
  /// In ar, this message translates to:
  /// **'أكمل القراءة'**
  String get homeContinueReadingShort;

  /// No description provided for @homeQuranTeacherTitle.
  ///
  /// In ar, this message translates to:
  /// **'معلّم القرآن'**
  String get homeQuranTeacherTitle;

  /// No description provided for @homeQuranTeacherSub.
  ///
  /// In ar, this message translates to:
  /// **'احفظ وسمّع وراجع'**
  String get homeQuranTeacherSub;

  /// No description provided for @homeTasbihSubSample.
  ///
  /// In ar, this message translates to:
  /// **'سبحان الله 33/100'**
  String get homeTasbihSubSample;

  /// No description provided for @homeAdhkarEveningSub.
  ///
  /// In ar, this message translates to:
  /// **'تم إتمام 2 من 5'**
  String get homeAdhkarEveningSub;

  /// No description provided for @homeDuaOfDay.
  ///
  /// In ar, this message translates to:
  /// **'دعاء اليوم'**
  String get homeDuaOfDay;

  /// No description provided for @homeDuaOfDaySub.
  ///
  /// In ar, this message translates to:
  /// **'دعاء تيسير الأمور والفرج'**
  String get homeDuaOfDaySub;

  /// No description provided for @homeEveningAdhkarFortress.
  ///
  /// In ar, this message translates to:
  /// **'حصنك اليومي والسكينة'**
  String get homeEveningAdhkarFortress;

  /// No description provided for @svcPrayerSub.
  ///
  /// In ar, this message translates to:
  /// **'مواقيت الأذان والصلوات'**
  String get svcPrayerSub;

  /// No description provided for @svcMushafTitle.
  ///
  /// In ar, this message translates to:
  /// **'المصحف الشريف'**
  String get svcMushafTitle;

  /// No description provided for @svcMushafSub.
  ///
  /// In ar, this message translates to:
  /// **'قراءة وتدبر الآيات'**
  String get svcMushafSub;

  /// No description provided for @svcQiblaSub.
  ///
  /// In ar, this message translates to:
  /// **'تحديد القبلة بدقة'**
  String get svcQiblaSub;

  /// No description provided for @svcTasbihSub.
  ///
  /// In ar, this message translates to:
  /// **'عداد استغفار وتسبيح'**
  String get svcTasbihSub;

  /// No description provided for @svcAdhkarTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأذكار والأدعية'**
  String get svcAdhkarTitle;

  /// No description provided for @svcAdhkarSub.
  ///
  /// In ar, this message translates to:
  /// **'صباح، مساء، وأدعية'**
  String get svcAdhkarSub;

  /// No description provided for @svcHadithTitle.
  ///
  /// In ar, this message translates to:
  /// **'حديث اليوم'**
  String get svcHadithTitle;

  /// No description provided for @svcHadithSub.
  ///
  /// In ar, this message translates to:
  /// **'أحاديث نبوية شريفة'**
  String get svcHadithSub;

  /// No description provided for @svcZakatSub.
  ///
  /// In ar, this message translates to:
  /// **'حساب زكاة المال'**
  String get svcZakatSub;

  /// No description provided for @svcCalendarSub.
  ///
  /// In ar, this message translates to:
  /// **'مناسبات وأيام بيض'**
  String get svcCalendarSub;

  /// No description provided for @svcPrayerScheduleTitle.
  ///
  /// In ar, this message translates to:
  /// **'جدول الصلوات'**
  String get svcPrayerScheduleTitle;

  /// No description provided for @svcPrayerScheduleSub.
  ///
  /// In ar, this message translates to:
  /// **'جدول شهري للمواقيت'**
  String get svcPrayerScheduleSub;

  /// No description provided for @svcNearbyMosquesSub.
  ///
  /// In ar, this message translates to:
  /// **'العثور على أقرب مسجد'**
  String get svcNearbyMosquesSub;

  /// No description provided for @svcFastingTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصيام'**
  String get svcFastingTitle;

  /// No description provided for @svcFastingSub.
  ///
  /// In ar, this message translates to:
  /// **'إمساك وإفطار وتذكير'**
  String get svcFastingSub;

  /// No description provided for @svcHajjTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحج والعمرة'**
  String get svcHajjTitle;

  /// No description provided for @svcHajjSub.
  ///
  /// In ar, this message translates to:
  /// **'خطوات ومناسك'**
  String get svcHajjSub;

  /// No description provided for @svcRuqyahTitle.
  ///
  /// In ar, this message translates to:
  /// **'الحصانة والرقية'**
  String get svcRuqyahTitle;

  /// No description provided for @svcRuqyahSub.
  ///
  /// In ar, this message translates to:
  /// **'أذكار وأدعية التحصين'**
  String get svcRuqyahSub;

  /// No description provided for @svcAsmaTitle.
  ///
  /// In ar, this message translates to:
  /// **'أسماء الله'**
  String get svcAsmaTitle;

  /// No description provided for @svcAsmaSub.
  ///
  /// In ar, this message translates to:
  /// **'99 اسماً وشرحها'**
  String get svcAsmaSub;

  /// No description provided for @svcSeerahTitle.
  ///
  /// In ar, this message translates to:
  /// **'السيرة النبوية'**
  String get svcSeerahTitle;

  /// No description provided for @svcSeerahSub.
  ///
  /// In ar, this message translates to:
  /// **'محطات السيرة العطرة'**
  String get svcSeerahSub;

  /// No description provided for @svcPrayerGuideTitle.
  ///
  /// In ar, this message translates to:
  /// **'تعليم الصلاة'**
  String get svcPrayerGuideTitle;

  /// No description provided for @svcPrayerGuideSub.
  ///
  /// In ar, this message translates to:
  /// **'خطوة بخطوة للجميع'**
  String get svcPrayerGuideSub;

  /// No description provided for @svcWaqfTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصدقة والوقف'**
  String get svcWaqfTitle;

  /// No description provided for @svcWaqfSub.
  ///
  /// In ar, this message translates to:
  /// **'أبواب الخير والعطاء'**
  String get svcWaqfSub;

  /// No description provided for @svcAudioSub.
  ///
  /// In ar, this message translates to:
  /// **'تلاوات بأصوات القراء'**
  String get svcAudioSub;

  /// No description provided for @svcDuasTitle.
  ///
  /// In ar, this message translates to:
  /// **'أدعية مختارة'**
  String get svcDuasTitle;

  /// No description provided for @svcDuasSub.
  ///
  /// In ar, this message translates to:
  /// **'أدعية مأثورة وشاملة'**
  String get svcDuasSub;

  /// No description provided for @svcSettingsSub.
  ///
  /// In ar, this message translates to:
  /// **'تخصيص التطبيق'**
  String get svcSettingsSub;

  /// No description provided for @svcScreenshotTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصوير الشاشة 📸'**
  String get svcScreenshotTitle;

  /// No description provided for @svcScreenshotSub.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة البطاقات والآيات'**
  String get svcScreenshotSub;

  /// No description provided for @svcAiDocTitle.
  ///
  /// In ar, this message translates to:
  /// **'وثيقة المساعد 📄'**
  String get svcAiDocTitle;

  /// No description provided for @svcAiDocSub.
  ///
  /// In ar, this message translates to:
  /// **'دليل وخدمات الذكاء'**
  String get svcAiDocSub;

  /// No description provided for @settingsThemeLight.
  ///
  /// In ar, this message translates to:
  /// **'فاتح'**
  String get settingsThemeLight;

  /// No description provided for @settingsPrayerNotifError.
  ///
  /// In ar, this message translates to:
  /// **'تعذر إعداد تنبيهات الصلاة: {error}'**
  String settingsPrayerNotifError(String error);

  /// No description provided for @settingsViewSourceGithub.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكود المصدري على GitHub'**
  String get settingsViewSourceGithub;

  /// No description provided for @drawerDefaultUser.
  ///
  /// In ar, this message translates to:
  /// **'عبد الله'**
  String get drawerDefaultUser;

  /// No description provided for @drawerDefaultSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'المستوى 7 • الساعي • 860 نقطة'**
  String get drawerDefaultSubtitle;

  /// No description provided for @drawerMainNav.
  ///
  /// In ar, this message translates to:
  /// **'الملاحة الرئيسية'**
  String get drawerMainNav;

  /// No description provided for @drawerHomeSub.
  ///
  /// In ar, this message translates to:
  /// **'لوحة المتابعة اليومية'**
  String get drawerHomeSub;

  /// No description provided for @drawerScreenshotTitle.
  ///
  /// In ar, this message translates to:
  /// **'تصوير الشاشة'**
  String get drawerScreenshotTitle;

  /// No description provided for @drawerScreenshotSub.
  ///
  /// In ar, this message translates to:
  /// **'لقطة كاملة للصفحة 📸'**
  String get drawerScreenshotSub;

  /// No description provided for @drawerCirclesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الرفقة الصالحة'**
  String get drawerCirclesTitle;

  /// No description provided for @drawerCirclesSub.
  ///
  /// In ar, this message translates to:
  /// **'حلقات العائلة والأصدقاء'**
  String get drawerCirclesSub;

  /// No description provided for @drawerTasksTitle.
  ///
  /// In ar, this message translates to:
  /// **'مهام الرفيق الصالح'**
  String get drawerTasksTitle;

  /// No description provided for @drawerTasksSub.
  ///
  /// In ar, this message translates to:
  /// **'4 من 9 مهام منجزة'**
  String get drawerTasksSub;

  /// No description provided for @drawerInvitationsTitle.
  ///
  /// In ar, this message translates to:
  /// **'دعواتي'**
  String get drawerInvitationsTitle;

  /// No description provided for @drawerInvitationsSub.
  ///
  /// In ar, this message translates to:
  /// **'ادعُ أحبابك واكسب الأجر'**
  String get drawerInvitationsSub;

  /// No description provided for @drawerFazakkirTitle.
  ///
  /// In ar, this message translates to:
  /// **'فَذَكِّر'**
  String get drawerFazakkirTitle;

  /// No description provided for @drawerFazakkirSub.
  ///
  /// In ar, this message translates to:
  /// **'تذكير شخصي ذكي'**
  String get drawerFazakkirSub;

  /// No description provided for @drawerNearbyMosquesSub.
  ///
  /// In ar, this message translates to:
  /// **'تحديد موقع المساجد وأوقات الصلاة'**
  String get drawerNearbyMosquesSub;

  /// No description provided for @drawerPrayerNotifTitle.
  ///
  /// In ar, this message translates to:
  /// **'إشعارات مواقيت الصلاة'**
  String get drawerPrayerNotifTitle;

  /// No description provided for @drawerPrayerNotifSub.
  ///
  /// In ar, this message translates to:
  /// **'الأذان وتنبيهات الصلوات الخمس'**
  String get drawerPrayerNotifSub;

  /// No description provided for @drawerSysNotifTitle.
  ///
  /// In ar, this message translates to:
  /// **'إشعارات النظام والرسائل'**
  String get drawerSysNotifTitle;

  /// No description provided for @drawerSysNotifSub.
  ///
  /// In ar, this message translates to:
  /// **'رسائل النظام ومهام الحلقات'**
  String get drawerSysNotifSub;

  /// No description provided for @drawerItqanWorldTitle.
  ///
  /// In ar, this message translates to:
  /// **'عالم إتقان'**
  String get drawerItqanWorldTitle;

  /// No description provided for @drawerItqanWorldSub.
  ///
  /// In ar, this message translates to:
  /// **'المهام العشرون • اجمع النقاط'**
  String get drawerItqanWorldSub;

  /// No description provided for @drawerProfileRefTitle.
  ///
  /// In ar, this message translates to:
  /// **'ملفي وكود الإحالة'**
  String get drawerProfileRefTitle;

  /// No description provided for @drawerProfileRefSub.
  ///
  /// In ar, this message translates to:
  /// **'ITQ-8X4K2 • انسخ وشارك'**
  String get drawerProfileRefSub;

  /// No description provided for @drawerShareCardsTitle.
  ///
  /// In ar, this message translates to:
  /// **'بطاقات المشاركة'**
  String get drawerShareCardsTitle;

  /// No description provided for @drawerShareCardsSub.
  ///
  /// In ar, this message translates to:
  /// **'صور دعوية للمشاركة'**
  String get drawerShareCardsSub;

  /// No description provided for @drawerTopTenTitle.
  ///
  /// In ar, this message translates to:
  /// **'العشرة الأوائل'**
  String get drawerTopTenTitle;

  /// No description provided for @drawerTopTenSub.
  ///
  /// In ar, this message translates to:
  /// **'لوحة المتصدرين هذا الأسبوع'**
  String get drawerTopTenSub;

  /// No description provided for @drawerBadgesTitle.
  ///
  /// In ar, this message translates to:
  /// **'الأوسمة والإنجازات'**
  String get drawerBadgesTitle;

  /// No description provided for @drawerBadgesSub.
  ///
  /// In ar, this message translates to:
  /// **'12 وساماً بانتظارك'**
  String get drawerBadgesSub;

  /// No description provided for @drawerSettingsSub.
  ///
  /// In ar, this message translates to:
  /// **'تنبيهات وموقع وثيم'**
  String get drawerSettingsSub;

  /// No description provided for @drawerLanguageSub.
  ///
  /// In ar, this message translates to:
  /// **'العربية • English • 10 لغات'**
  String get drawerLanguageSub;

  /// No description provided for @drawerAiSub.
  ///
  /// In ar, this message translates to:
  /// **'اسأل عن العبادات والفقه'**
  String get drawerAiSub;

  /// No description provided for @drawerHelpDocTitle.
  ///
  /// In ar, this message translates to:
  /// **'وثيقة المساعد'**
  String get drawerHelpDocTitle;

  /// No description provided for @drawerHelpDocSub.
  ///
  /// In ar, this message translates to:
  /// **'دليل التغييرات 📄'**
  String get drawerHelpDocSub;

  /// No description provided for @drawerKidsTitle.
  ///
  /// In ar, this message translates to:
  /// **'وضع الأطفال'**
  String get drawerKidsTitle;

  /// No description provided for @drawerKidsSub.
  ///
  /// In ar, this message translates to:
  /// **'قصص وأذكار مبسطة'**
  String get drawerKidsSub;

  /// No description provided for @drawerWaqfTitle.
  ///
  /// In ar, this message translates to:
  /// **'الصدقة الجارية'**
  String get drawerWaqfTitle;

  /// No description provided for @drawerWaqfSub.
  ///
  /// In ar, this message translates to:
  /// **'سقيا وكفالة ووقف'**
  String get drawerWaqfSub;

  /// No description provided for @drawerContributorsTitle.
  ///
  /// In ar, this message translates to:
  /// **'شكراً لمساهمينا'**
  String get drawerContributorsTitle;

  /// No description provided for @drawerContributorsSub.
  ///
  /// In ar, this message translates to:
  /// **'صنّاع الخير معنا'**
  String get drawerContributorsSub;

  /// No description provided for @drawerAboutSub.
  ///
  /// In ar, this message translates to:
  /// **'رؤيتنا وإصدار التطبيق'**
  String get drawerAboutSub;

  /// No description provided for @drawerAccountSection.
  ///
  /// In ar, this message translates to:
  /// **'الحساب'**
  String get drawerAccountSection;

  /// No description provided for @drawerUserLocationSub.
  ///
  /// In ar, this message translates to:
  /// **'{name} • مكة المكرمة'**
  String drawerUserLocationSub(String name);

  /// No description provided for @drawerGuestSub.
  ///
  /// In ar, this message translates to:
  /// **'زائر إتقان • انقر للتسجيل'**
  String get drawerGuestSub;

  /// No description provided for @drawerLogout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get drawerLogout;

  /// No description provided for @drawerLoginHint.
  ///
  /// In ar, this message translates to:
  /// **'احفظ وردك وتابع مهامك'**
  String get drawerLoginHint;

  /// No description provided for @drawerLogoutHint.
  ///
  /// In ar, this message translates to:
  /// **'نراكم على خير'**
  String get drawerLogoutHint;

  /// No description provided for @drawerFooterVersion.
  ///
  /// In ar, this message translates to:
  /// **'إتقان • رفيق الحياة الإسلامية v2.5 🕌'**
  String get drawerFooterVersion;

  /// No description provided for @svcUmrahTitle.
  ///
  /// In ar, this message translates to:
  /// **'العمرة'**
  String get svcUmrahTitle;

  /// No description provided for @svcUmrahSub.
  ///
  /// In ar, this message translates to:
  /// **'مناسك وعدادات وأدعية'**
  String get svcUmrahSub;

  /// No description provided for @svcInheritanceTitle.
  ///
  /// In ar, this message translates to:
  /// **'المواريث'**
  String get svcInheritanceTitle;

  /// No description provided for @svcInheritanceSub.
  ///
  /// In ar, this message translates to:
  /// **'حساب محلي للتركة والورثة'**
  String get svcInheritanceSub;

  /// No description provided for @smartAdhkarTraveler.
  ///
  /// In ar, this message translates to:
  /// **'مسافر'**
  String get smartAdhkarTraveler;

  /// No description provided for @smartAdhkarTravelerDesc.
  ///
  /// In ar, this message translates to:
  /// **'أدعية وأذكار السفر'**
  String get smartAdhkarTravelerDesc;

  /// No description provided for @smartAdhkarSick.
  ///
  /// In ar, this message translates to:
  /// **'مريض'**
  String get smartAdhkarSick;

  /// No description provided for @smartAdhkarSickDesc.
  ///
  /// In ar, this message translates to:
  /// **'أدعية الشفاء والمرض'**
  String get smartAdhkarSickDesc;

  /// No description provided for @smartAdhkarRain.
  ///
  /// In ar, this message translates to:
  /// **'ممطر'**
  String get smartAdhkarRain;

  /// No description provided for @smartAdhkarRainDesc.
  ///
  /// In ar, this message translates to:
  /// **'أذكار المطر والرعد'**
  String get smartAdhkarRainDesc;

  /// No description provided for @smartAdhkarMosque.
  ///
  /// In ar, this message translates to:
  /// **'في المسجد'**
  String get smartAdhkarMosque;

  /// No description provided for @smartAdhkarMosqueDesc.
  ///
  /// In ar, this message translates to:
  /// **'أدعية دخول وخروج المسجد'**
  String get smartAdhkarMosqueDesc;

  /// No description provided for @smartAdhkarHome.
  ///
  /// In ar, this message translates to:
  /// **'في المنزل'**
  String get smartAdhkarHome;

  /// No description provided for @smartAdhkarHomeDesc.
  ///
  /// In ar, this message translates to:
  /// **'أذكار الدخول والخروج'**
  String get smartAdhkarHomeDesc;

  /// No description provided for @smartAdhkarSadness.
  ///
  /// In ar, this message translates to:
  /// **'حزين أو مهموم'**
  String get smartAdhkarSadness;

  /// No description provided for @smartAdhkarSadnessDesc.
  ///
  /// In ar, this message translates to:
  /// **'أدعية تفريج الهم والحزن'**
  String get smartAdhkarSadnessDesc;

  /// No description provided for @smartAdhkarHeaderDesc.
  ///
  /// In ar, this message translates to:
  /// **'اختر حالتك أو مكانك الحالي، وسنعرض لك الأذكار والأدعية المناسبة لك الآن.'**
  String get smartAdhkarHeaderDesc;

  /// No description provided for @zakatTabMoney.
  ///
  /// In ar, this message translates to:
  /// **'الأموال'**
  String get zakatTabMoney;

  /// No description provided for @zakatTabCrops.
  ///
  /// In ar, this message translates to:
  /// **'الزروع'**
  String get zakatTabCrops;

  /// No description provided for @zakatTabMinerals.
  ///
  /// In ar, this message translates to:
  /// **'المعادن'**
  String get zakatTabMinerals;

  /// No description provided for @zakatTabLivestock.
  ///
  /// In ar, this message translates to:
  /// **'الأنعام'**
  String get zakatTabLivestock;

  /// No description provided for @zakatSelectCurrency.
  ///
  /// In ar, this message translates to:
  /// **'اختر العملة (الافتراضي: ريال يمني)'**
  String get zakatSelectCurrency;

  /// No description provided for @waqfYouMakeDiff.
  ///
  /// In ar, this message translates to:
  /// **'أنت تصنع فرقاً'**
  String get waqfYouMakeDiff;

  /// No description provided for @waqfEveryPage.
  ///
  /// In ar, this message translates to:
  /// **'كل صفحة تقرأها، وكل تسبيحة، تُحسب لك كأثر طيب.'**
  String get waqfEveryPage;

  /// No description provided for @waqfYourStats.
  ///
  /// In ar, this message translates to:
  /// **'إحصائياتك الحقيقية:'**
  String get waqfYourStats;

  /// No description provided for @waqfAyahRead.
  ///
  /// In ar, this message translates to:
  /// **'آية مقروءة'**
  String get waqfAyahRead;

  /// No description provided for @waqfKhatmahCompleted.
  ///
  /// In ar, this message translates to:
  /// **'ختمات تامة'**
  String get waqfKhatmahCompleted;

  /// No description provided for @waqfTasbihUnit.
  ///
  /// In ar, this message translates to:
  /// **'تسبيحة'**
  String get waqfTasbihUnit;

  /// No description provided for @waqfReadAyahBtn.
  ///
  /// In ar, this message translates to:
  /// **'+ قراءة آية'**
  String get waqfReadAyahBtn;

  /// No description provided for @waqfTasbihBtn.
  ///
  /// In ar, this message translates to:
  /// **'+ تسبيحة'**
  String get waqfTasbihBtn;

  /// No description provided for @waqfFetchError.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في جلب البيانات'**
  String get waqfFetchError;

  /// No description provided for @waqfConnectionError.
  ///
  /// In ar, this message translates to:
  /// **'خطأ في الاتصال'**
  String get waqfConnectionError;

  /// No description provided for @nearbyMosquesDiscovered.
  ///
  /// In ar, this message translates to:
  /// **'المساجد المكتشفة ({count})'**
  String nearbyMosquesDiscovered(int count);

  /// No description provided for @nearbyMosquesClosestFirst.
  ///
  /// In ar, this message translates to:
  /// **'الأقرب أولاً'**
  String get nearbyMosquesClosestFirst;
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
