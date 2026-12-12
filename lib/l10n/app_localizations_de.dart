// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Sport Running';

  @override
  String get tabHome => 'Start';

  @override
  String get tabRun => 'Laufen';

  @override
  String get tabHistory => 'Verlauf';

  @override
  String get tabSettings => 'Einstellungen';

  @override
  String get homeToday => 'Heute';

  @override
  String get homeReadyTitle => 'Bereit zum Laufen?';

  @override
  String get homeReadySubtitle => 'Zeichne deine Strecke auf';

  @override
  String get homeStartRun => 'Lauf starten';

  @override
  String get homeRecentTitle => 'Letzter Lauf';

  @override
  String get homeRecentEmptyTitle => 'Noch keine Läufe';

  @override
  String get homeRecentEmptyBody => 'Starte deinen ersten Lauf.';

  @override
  String get comingSoonTitle => 'Demnächst verfügbar';

  @override
  String get comingSoonBody =>
      'Diese Funktion ist in dieser Version noch nicht verfügbar.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsLanguage => 'Sprache';

  @override
  String get settingsUnits => 'Einheiten';

  @override
  String get settingsTheme => 'Darstellung';

  @override
  String get settingsReplayIntro => 'Einführung erneut ansehen';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get themeSystem => 'Systemstandard';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get languageSystem => 'Gerätesprache';

  @override
  String get languageSearchHint => 'Sprache suchen';

  @override
  String get languageNoResults => 'Keine passende Sprache';

  @override
  String get languageApply => 'Anwenden';

  @override
  String get unitsDistance => 'Strecke';

  @override
  String get unitsWeight => 'Gewicht';

  @override
  String get unitsHeight => 'Größe';

  @override
  String get unitKm => 'Kilometer (km)';

  @override
  String get unitMi => 'Meilen (mi)';

  @override
  String get unitKg => 'Kilogramm (kg)';

  @override
  String get unitLb => 'Pfund (lb)';

  @override
  String get unitCm => 'Zentimeter (cm)';

  @override
  String get unitFtIn => 'Fuß und Zoll (ft, in)';

  @override
  String get unitsNote =>
      'Das Ändern der Einheiten verändert keine gespeicherten Daten.';

  @override
  String get unitsSave => 'Änderungen speichern';

  @override
  String get onboardingNext => 'Weiter';

  @override
  String get onboardingSkip => 'Überspringen';

  @override
  String get onboardingStart => 'Los geht\'s';

  @override
  String get onboarding1Title => 'Jede Bewegung erfassen';

  @override
  String get onboarding1Body =>
      'Laufen, Gehen und Radfahren mit einem Fingertipp aufzeichnen.';

  @override
  String get onboarding2Title => 'Deine Daten bleiben bei dir';

  @override
  String get onboarding2Body =>
      'Aktivitäten werden auf deinem Gerät gespeichert und funktionieren ohne Internet.';

  @override
  String get onboarding3Title => 'Bereit, wenn du es bist';

  @override
  String get onboarding3Body =>
      'Kein Konto nötig. Starte jetzt deine erste Aktivität.';

  @override
  String homeDateHeading(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }
}
