// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Sport Running';

  @override
  String get tabHome => 'Home';

  @override
  String get tabRun => 'Run';

  @override
  String get tabHistory => 'History';

  @override
  String get tabSettings => 'Settings';

  @override
  String get homeToday => 'Today';

  @override
  String get homeReadyTitle => 'Ready to run?';

  @override
  String get homeReadySubtitle => 'Record your journey';

  @override
  String get homeStartRun => 'Start run';

  @override
  String get homeRecentTitle => 'Latest run';

  @override
  String get homeRecentEmptyTitle => 'No runs yet';

  @override
  String get homeRecentEmptyBody => 'Start your first run.';

  @override
  String get comingSoonTitle => 'Coming soon';

  @override
  String get comingSoonBody =>
      'This feature is not available in this build yet.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsUnits => 'Units';

  @override
  String get settingsTheme => 'Appearance';

  @override
  String get settingsReplayIntro => 'Replay introduction';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageSystem => 'Device language';

  @override
  String get languageSearchHint => 'Search language';

  @override
  String get languageNoResults => 'No matching language';

  @override
  String get languageApply => 'Apply';

  @override
  String get unitsDistance => 'Distance';

  @override
  String get unitsWeight => 'Weight';

  @override
  String get unitsHeight => 'Height';

  @override
  String get unitKm => 'Kilometers (km)';

  @override
  String get unitMi => 'Miles (mi)';

  @override
  String get unitKg => 'Kilograms (kg)';

  @override
  String get unitLb => 'Pounds (lb)';

  @override
  String get unitCm => 'Centimeters (cm)';

  @override
  String get unitFtIn => 'Feet and inches (ft, in)';

  @override
  String get unitsNote => 'Changing units does not change saved data.';

  @override
  String get unitsSave => 'Save changes';

  @override
  String get onboardingNext => 'Continue';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboarding1Title => 'Track every move';

  @override
  String get onboarding1Body =>
      'Record running, walking and cycling with one tap.';

  @override
  String get onboarding2Title => 'Your data stays with you';

  @override
  String get onboarding2Body =>
      'Activities are saved on your device and work without internet.';

  @override
  String get onboarding3Title => 'Ready when you are';

  @override
  String get onboarding3Body =>
      'No account needed. Start your first activity now.';

  @override
  String homeDateHeading(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String get runTitle => 'Start an activity';

  @override
  String get typeRun => 'Run';

  @override
  String get typeWalk => 'Walk';

  @override
  String get typeCycle => 'Cycle';

  @override
  String get envOutdoor => 'Outdoor';

  @override
  String get envIndoor => 'Indoor';

  @override
  String get envOutdoorHint => 'Uses GPS to measure distance.';

  @override
  String get envIndoorHint => 'No GPS. Records time only; distance shows --.';

  @override
  String get permLocationTitle => 'Location access needed';

  @override
  String get permLocationBody =>
      'Sport Running uses your location while the app is open to measure distance. It stays on your device.';

  @override
  String get permAllow => 'Allow location';

  @override
  String get permDeniedBody =>
      'Location is off. Without it, outdoor distance cannot be measured.';

  @override
  String get permBlockedBody =>
      'Location was denied permanently. Turn it on in system settings.';

  @override
  String get permOpenSettings => 'Open settings';

  @override
  String get gpsUnavailableBody =>
      'GPS recording is not available in this build yet. Indoor mode works.';

  @override
  String get simulatedBanner => 'SIMULATED DATA – not saved to history';

  @override
  String get startActivity => 'Start';

  @override
  String get liveTime => 'Time';

  @override
  String get liveDistance => 'Distance';

  @override
  String get livePace => 'Pace';

  @override
  String get liveSpeed => 'Speed';

  @override
  String get statusRecording => 'Recording';

  @override
  String get statusPaused => 'Paused';

  @override
  String get actionPause => 'Pause';

  @override
  String get actionResume => 'Resume';

  @override
  String get actionFinish => 'Finish';

  @override
  String get actionDiscard => 'Discard';

  @override
  String get gapNotice =>
      'GPS signal was lost for a while. Time kept running; the missing part is not estimated.';

  @override
  String get discardDialogTitle => 'Discard this activity?';

  @override
  String get discardDialogBody => 'Nothing will be saved.';

  @override
  String get keepGoing => 'Keep going';

  @override
  String get resultTitle => 'Activity summary';

  @override
  String get shortWarningTitle => 'Very short activity';

  @override
  String get shortWarningBody =>
      'This activity is under 1 minute or, outdoors, under 100 m. You can still save it.';

  @override
  String get saveActivity => 'Save';

  @override
  String get saveNameHint => 'Name (optional)';

  @override
  String get saveFailedTitle => 'Could not save';

  @override
  String get saveFailedBody => 'Your activity is still here. Try again.';

  @override
  String get retry => 'Try again';

  @override
  String get savedSimulated => 'Simulated activity – not saved to history.';

  @override
  String get savedDone => 'Activity saved';

  @override
  String get done => 'Done';

  @override
  String get totalTime => 'Total time';

  @override
  String get movingTime => 'Moving time';

  @override
  String get pausedTime => 'Paused time';

  @override
  String get historyEmptyTitle => 'No activities yet';

  @override
  String get historyEmptyBody => 'Finished activities appear here.';

  @override
  String get historyLoadError => 'Could not load history';

  @override
  String get loadMore => 'Load more';

  @override
  String get statsCountLabel => 'Activities';

  @override
  String get statsDistanceLabel => 'Distance';

  @override
  String get statsTimeLabel => 'Moving time';

  @override
  String get detailTitle => 'Activity details';

  @override
  String get editDetails => 'Edit name and note';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldNote => 'Note';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get deleteActivity => 'Delete';

  @override
  String get deleteTitle => 'Delete this activity?';

  @override
  String get deleteBody =>
      'This permanently deletes the activity and its route. It cannot be undone.';

  @override
  String get homeRecentOpen => 'View details';

  @override
  String get mapSimulatedLabel => 'Route preview (offline)';

  @override
  String get noRoutePoints => 'No route recorded';

  @override
  String get onboardingVideoFallback => 'Video unavailable';

  @override
  String get countdownGetReady => 'Get ready';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get privacyLocalOnly =>
      'Your activities, routes and settings are stored on this device only.';

  @override
  String get privacyPrivateDefault =>
      'Activities are private by default. Nothing is shared.';

  @override
  String get privacyNoAnalytics =>
      'This version has no analytics and does not upload your activities, routes or personal information. If the Google map is turned on, it loads map tiles from Google.';

  @override
  String get privacyMoreLater =>
      'More privacy options will be added in a later version.';

  @override
  String get settingsPersonal => 'Personal information';

  @override
  String get personalIntro =>
      'Optional. Used only to estimate values later and kept on this device. You can skip it and add it any time.';

  @override
  String get personalWeight => 'Weight';

  @override
  String get personalHeight => 'Height';

  @override
  String get personalFeet => 'Feet';

  @override
  String get personalInches => 'Inches';

  @override
  String personalRangeHint(String min, String max, String unit) {
    return 'Allowed: $min–$max $unit';
  }

  @override
  String get personalOutOfRange => 'This value is outside the allowed range.';

  @override
  String get personalHeightUnusual =>
      'This height is unusual. Please check it; you can still save.';

  @override
  String get personalSaved => 'Saved';

  @override
  String get settingsDeleteData => 'Delete all my data';

  @override
  String get deleteDataIntro =>
      'This permanently removes every saved activity and route, your personal information and your settings from this device. It cannot be undone.';

  @override
  String get deleteDataButton => 'Delete everything';

  @override
  String get deleteDataConfirmTitle => 'Delete all data?';

  @override
  String get deleteDataConfirmBody =>
      'Everything on this device will be erased and the app will return to its first-launch state.';

  @override
  String get deleteDataBusy => 'Finish or discard the current activity first.';

  @override
  String get deleteDataFailed =>
      'Could not delete. Nothing was changed. Please try again.';
}
