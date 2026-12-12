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
}
