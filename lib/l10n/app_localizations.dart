import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ja'),
    Locale('ko'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('vi'),
    Locale('zh'),
    Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans'),
  ];

  /// Application display name (temporary)
  ///
  /// In en, this message translates to:
  /// **'Sport Running'**
  String get appTitle;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get tabRun;

  /// No description provided for @tabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get tabHistory;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @homeToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get homeToday;

  /// No description provided for @homeReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to run?'**
  String get homeReadyTitle;

  /// No description provided for @homeReadySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Record your journey'**
  String get homeReadySubtitle;

  /// No description provided for @homeStartRun.
  ///
  /// In en, this message translates to:
  /// **'Start run'**
  String get homeStartRun;

  /// No description provided for @homeRecentTitle.
  ///
  /// In en, this message translates to:
  /// **'Latest run'**
  String get homeRecentTitle;

  /// No description provided for @homeRecentEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No runs yet'**
  String get homeRecentEmptyTitle;

  /// No description provided for @homeRecentEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Start your first run.'**
  String get homeRecentEmptyBody;

  /// No description provided for @comingSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoonTitle;

  /// No description provided for @comingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'This feature is not available in this build yet.'**
  String get comingSoonBody;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get settingsUnits;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsTheme;

  /// No description provided for @settingsReplayIntro.
  ///
  /// In en, this message translates to:
  /// **'Replay introduction'**
  String get settingsReplayIntro;

  /// No description provided for @settingsVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String settingsVersion(String version);

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Device language'**
  String get languageSystem;

  /// No description provided for @languageSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search language'**
  String get languageSearchHint;

  /// No description provided for @languageNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching language'**
  String get languageNoResults;

  /// No description provided for @languageApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get languageApply;

  /// No description provided for @unitsDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get unitsDistance;

  /// No description provided for @unitsWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get unitsWeight;

  /// No description provided for @unitsHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get unitsHeight;

  /// No description provided for @unitKm.
  ///
  /// In en, this message translates to:
  /// **'Kilometers (km)'**
  String get unitKm;

  /// No description provided for @unitMi.
  ///
  /// In en, this message translates to:
  /// **'Miles (mi)'**
  String get unitMi;

  /// No description provided for @unitKg.
  ///
  /// In en, this message translates to:
  /// **'Kilograms (kg)'**
  String get unitKg;

  /// No description provided for @unitLb.
  ///
  /// In en, this message translates to:
  /// **'Pounds (lb)'**
  String get unitLb;

  /// No description provided for @unitCm.
  ///
  /// In en, this message translates to:
  /// **'Centimeters (cm)'**
  String get unitCm;

  /// No description provided for @unitFtIn.
  ///
  /// In en, this message translates to:
  /// **'Feet and inches (ft, in)'**
  String get unitFtIn;

  /// No description provided for @unitsNote.
  ///
  /// In en, this message translates to:
  /// **'Changing units does not change saved data.'**
  String get unitsNote;

  /// No description provided for @unitsSave.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get unitsSave;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingNext;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingStart;

  /// No description provided for @onboarding1Title.
  ///
  /// In en, this message translates to:
  /// **'Track every move'**
  String get onboarding1Title;

  /// No description provided for @onboarding1Body.
  ///
  /// In en, this message translates to:
  /// **'Record running, walking and cycling with one tap.'**
  String get onboarding1Body;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Your data stays with you'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Body.
  ///
  /// In en, this message translates to:
  /// **'Activities are saved on your device and work without internet.'**
  String get onboarding2Body;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Ready when you are'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Body.
  ///
  /// In en, this message translates to:
  /// **'No account needed. Start your first activity now.'**
  String get onboarding3Body;

  /// No description provided for @homeDateHeading.
  ///
  /// In en, this message translates to:
  /// **'{date}'**
  String homeDateHeading(DateTime date);

  /// No description provided for @runTitle.
  ///
  /// In en, this message translates to:
  /// **'Start an activity'**
  String get runTitle;

  /// No description provided for @typeRun.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get typeRun;

  /// No description provided for @typeWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get typeWalk;

  /// No description provided for @typeCycle.
  ///
  /// In en, this message translates to:
  /// **'Cycle'**
  String get typeCycle;

  /// No description provided for @envOutdoor.
  ///
  /// In en, this message translates to:
  /// **'Outdoor'**
  String get envOutdoor;

  /// No description provided for @envIndoor.
  ///
  /// In en, this message translates to:
  /// **'Indoor'**
  String get envIndoor;

  /// No description provided for @envOutdoorHint.
  ///
  /// In en, this message translates to:
  /// **'Uses GPS to measure distance.'**
  String get envOutdoorHint;

  /// No description provided for @envIndoorHint.
  ///
  /// In en, this message translates to:
  /// **'No GPS. Records time only; distance shows --.'**
  String get envIndoorHint;

  /// No description provided for @permLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location access needed'**
  String get permLocationTitle;

  /// No description provided for @permLocationBody.
  ///
  /// In en, this message translates to:
  /// **'Sport Running uses your location while the app is open to measure distance. It stays on your device.'**
  String get permLocationBody;

  /// No description provided for @permAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow location'**
  String get permAllow;

  /// No description provided for @permDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Location is off. Without it, outdoor distance cannot be measured.'**
  String get permDeniedBody;

  /// No description provided for @permBlockedBody.
  ///
  /// In en, this message translates to:
  /// **'Location was denied permanently. Turn it on in system settings.'**
  String get permBlockedBody;

  /// No description provided for @permOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get permOpenSettings;

  /// No description provided for @gpsUnavailableBody.
  ///
  /// In en, this message translates to:
  /// **'GPS recording is not available in this build yet. Indoor mode works.'**
  String get gpsUnavailableBody;

  /// No description provided for @simulatedBanner.
  ///
  /// In en, this message translates to:
  /// **'SIMULATED DATA – not saved to history'**
  String get simulatedBanner;

  /// No description provided for @startActivity.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startActivity;

  /// No description provided for @liveTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get liveTime;

  /// No description provided for @liveDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get liveDistance;

  /// No description provided for @livePace.
  ///
  /// In en, this message translates to:
  /// **'Pace'**
  String get livePace;

  /// No description provided for @liveSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get liveSpeed;

  /// No description provided for @statusRecording.
  ///
  /// In en, this message translates to:
  /// **'Recording'**
  String get statusRecording;

  /// No description provided for @statusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get statusPaused;

  /// No description provided for @actionPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get actionPause;

  /// No description provided for @actionResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get actionResume;

  /// No description provided for @actionFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get actionFinish;

  /// No description provided for @actionDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get actionDiscard;

  /// No description provided for @gapNotice.
  ///
  /// In en, this message translates to:
  /// **'GPS signal was lost for a while. Time kept running; the missing part is not estimated.'**
  String get gapNotice;

  /// No description provided for @discardDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard this activity?'**
  String get discardDialogTitle;

  /// No description provided for @discardDialogBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing will be saved.'**
  String get discardDialogBody;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get keepGoing;

  /// No description provided for @resultTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity summary'**
  String get resultTitle;

  /// No description provided for @shortWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'Very short activity'**
  String get shortWarningTitle;

  /// No description provided for @shortWarningBody.
  ///
  /// In en, this message translates to:
  /// **'This activity is under 1 minute or, outdoors, under 100 m. You can still save it.'**
  String get shortWarningBody;

  /// No description provided for @saveActivity.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveActivity;

  /// No description provided for @saveNameHint.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get saveNameHint;

  /// No description provided for @saveFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not save'**
  String get saveFailedTitle;

  /// No description provided for @saveFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Your activity is still here. Try again.'**
  String get saveFailedBody;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @savedSimulated.
  ///
  /// In en, this message translates to:
  /// **'Simulated activity – not saved to history.'**
  String get savedSimulated;

  /// No description provided for @savedDone.
  ///
  /// In en, this message translates to:
  /// **'Activity saved'**
  String get savedDone;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Total time'**
  String get totalTime;

  /// No description provided for @movingTime.
  ///
  /// In en, this message translates to:
  /// **'Moving time'**
  String get movingTime;

  /// No description provided for @pausedTime.
  ///
  /// In en, this message translates to:
  /// **'Paused time'**
  String get pausedTime;

  /// No description provided for @historyEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No activities yet'**
  String get historyEmptyTitle;

  /// No description provided for @historyEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Finished activities appear here.'**
  String get historyEmptyBody;

  /// No description provided for @historyLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load history'**
  String get historyLoadError;

  /// No description provided for @loadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// No description provided for @statsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Activities'**
  String get statsCountLabel;

  /// No description provided for @statsDistanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get statsDistanceLabel;

  /// No description provided for @statsTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Moving time'**
  String get statsTimeLabel;

  /// No description provided for @detailTitle.
  ///
  /// In en, this message translates to:
  /// **'Activity details'**
  String get detailTitle;

  /// No description provided for @editDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit name and note'**
  String get editDetails;

  /// No description provided for @fieldName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get fieldName;

  /// No description provided for @fieldNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get fieldNote;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @deleteActivity.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteActivity;

  /// No description provided for @deleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this activity?'**
  String get deleteTitle;

  /// No description provided for @deleteBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes the activity and its route. It cannot be undone.'**
  String get deleteBody;

  /// No description provided for @homeRecentOpen.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get homeRecentOpen;

  /// No description provided for @mapSimulatedLabel.
  ///
  /// In en, this message translates to:
  /// **'Route preview (offline)'**
  String get mapSimulatedLabel;

  /// No description provided for @noRoutePoints.
  ///
  /// In en, this message translates to:
  /// **'No route recorded'**
  String get noRoutePoints;

  /// No description provided for @onboardingVideoFallback.
  ///
  /// In en, this message translates to:
  /// **'Video unavailable'**
  String get onboardingVideoFallback;

  /// No description provided for @countdownGetReady.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get countdownGetReady;

  /// No description provided for @settingsPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get settingsPrivacy;

  /// No description provided for @privacyLocalOnly.
  ///
  /// In en, this message translates to:
  /// **'Your activities, routes and settings are stored on this device only.'**
  String get privacyLocalOnly;

  /// No description provided for @privacyPrivateDefault.
  ///
  /// In en, this message translates to:
  /// **'Activities are private by default. Nothing is shared.'**
  String get privacyPrivateDefault;

  /// No description provided for @privacyNoAnalytics.
  ///
  /// In en, this message translates to:
  /// **'This version has no analytics and does not upload your activities, routes or personal information. If the Google map is turned on, it loads map tiles from Google.'**
  String get privacyNoAnalytics;

  /// No description provided for @privacyMoreLater.
  ///
  /// In en, this message translates to:
  /// **'More privacy options will be added in a later version.'**
  String get privacyMoreLater;

  /// No description provided for @settingsPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get settingsPersonal;

  /// No description provided for @personalIntro.
  ///
  /// In en, this message translates to:
  /// **'Optional. Used only to estimate values later and kept on this device. You can skip it and add it any time.'**
  String get personalIntro;

  /// No description provided for @personalWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get personalWeight;

  /// No description provided for @personalHeight.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get personalHeight;

  /// No description provided for @personalFeet.
  ///
  /// In en, this message translates to:
  /// **'Feet'**
  String get personalFeet;

  /// No description provided for @personalInches.
  ///
  /// In en, this message translates to:
  /// **'Inches'**
  String get personalInches;

  /// No description provided for @personalRangeHint.
  ///
  /// In en, this message translates to:
  /// **'Allowed: {min}–{max} {unit}'**
  String personalRangeHint(String min, String max, String unit);

  /// No description provided for @personalOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'This value is outside the allowed range.'**
  String get personalOutOfRange;

  /// No description provided for @personalHeightUnusual.
  ///
  /// In en, this message translates to:
  /// **'This height is unusual. Please check it; you can still save.'**
  String get personalHeightUnusual;

  /// No description provided for @personalSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get personalSaved;

  /// No description provided for @settingsDeleteData.
  ///
  /// In en, this message translates to:
  /// **'Delete all my data'**
  String get settingsDeleteData;

  /// No description provided for @deleteDataIntro.
  ///
  /// In en, this message translates to:
  /// **'This permanently removes every saved activity and route, your personal information and your settings from this device. It cannot be undone.'**
  String get deleteDataIntro;

  /// No description provided for @deleteDataButton.
  ///
  /// In en, this message translates to:
  /// **'Delete everything'**
  String get deleteDataButton;

  /// No description provided for @deleteDataConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete all data?'**
  String get deleteDataConfirmTitle;

  /// No description provided for @deleteDataConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Everything on this device will be erased and the app will return to its first-launch state.'**
  String get deleteDataConfirmBody;

  /// No description provided for @deleteDataBusy.
  ///
  /// In en, this message translates to:
  /// **'Finish or discard the current activity first.'**
  String get deleteDataBusy;

  /// No description provided for @deleteDataFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete. Nothing was changed. Please try again.'**
  String get deleteDataFailed;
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
    'de',
    'en',
    'es',
    'fr',
    'ja',
    'ko',
    'pt',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+script codes are specified.
  switch (locale.languageCode) {
    case 'zh':
      {
        switch (locale.scriptCode) {
          case 'Hans':
            return AppLocalizationsZhHans();
        }
        break;
      }
  }

  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'pt':
      return AppLocalizationsPt();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
