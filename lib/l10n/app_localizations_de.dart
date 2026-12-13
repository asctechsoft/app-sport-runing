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

  @override
  String get runTitle => 'Aktivität starten';

  @override
  String get typeRun => 'Laufen';

  @override
  String get typeWalk => 'Gehen';

  @override
  String get typeCycle => 'Radfahren';

  @override
  String get envOutdoor => 'Draußen';

  @override
  String get envIndoor => 'Drinnen';

  @override
  String get envOutdoorHint => 'Nutzt GPS zur Streckenmessung.';

  @override
  String get envIndoorHint =>
      'Kein GPS. Nur die Zeit wird erfasst; die Strecke zeigt --.';

  @override
  String get permLocationTitle => 'Standortzugriff erforderlich';

  @override
  String get permLocationBody =>
      'Sport Running nutzt deinen Standort, solange die App geöffnet ist, um die Strecke zu messen. Er bleibt auf deinem Gerät.';

  @override
  String get permAllow => 'Standort erlauben';

  @override
  String get permDeniedBody =>
      'Standort ist aus. Ohne ihn kann die Strecke draußen nicht gemessen werden.';

  @override
  String get permBlockedBody =>
      'Der Standort wurde dauerhaft verweigert. Aktiviere ihn in den Systemeinstellungen.';

  @override
  String get permOpenSettings => 'Einstellungen öffnen';

  @override
  String get gpsUnavailableBody =>
      'GPS-Aufzeichnung ist in dieser Version noch nicht verfügbar. Der Indoor-Modus funktioniert.';

  @override
  String get simulatedBanner =>
      'SIMULIERTE DATEN – nicht im Verlauf gespeichert';

  @override
  String get startActivity => 'Start';

  @override
  String get liveTime => 'Zeit';

  @override
  String get liveDistance => 'Strecke';

  @override
  String get livePace => 'Pace';

  @override
  String get liveSpeed => 'Tempo';

  @override
  String get statusRecording => 'Aufzeichnung';

  @override
  String get statusPaused => 'Pausiert';

  @override
  String get actionPause => 'Pause';

  @override
  String get actionResume => 'Fortsetzen';

  @override
  String get actionFinish => 'Beenden';

  @override
  String get actionDiscard => 'Verwerfen';

  @override
  String get gapNotice =>
      'Das GPS-Signal war zeitweise weg. Die Zeit lief weiter; der fehlende Teil wird nicht geschätzt.';

  @override
  String get discardDialogTitle => 'Diese Aktivität verwerfen?';

  @override
  String get discardDialogBody => 'Es wird nichts gespeichert.';

  @override
  String get keepGoing => 'Weitermachen';

  @override
  String get resultTitle => 'Aktivitätszusammenfassung';

  @override
  String get shortWarningTitle => 'Sehr kurze Aktivität';

  @override
  String get shortWarningBody =>
      'Diese Aktivität dauert unter 1 Minute oder ist draußen kürzer als 100 m. Du kannst sie trotzdem speichern.';

  @override
  String get saveActivity => 'Speichern';

  @override
  String get saveNameHint => 'Name (optional)';

  @override
  String get saveFailedTitle => 'Speichern fehlgeschlagen';

  @override
  String get saveFailedBody =>
      'Deine Aktivität ist noch da. Versuche es erneut.';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get savedSimulated =>
      'Simulierte Aktivität – nicht im Verlauf gespeichert.';

  @override
  String get savedDone => 'Aktivität gespeichert';

  @override
  String get done => 'Fertig';

  @override
  String get totalTime => 'Gesamtzeit';

  @override
  String get movingTime => 'Bewegungszeit';

  @override
  String get pausedTime => 'Pausenzeit';

  @override
  String get historyEmptyTitle => 'Noch keine Aktivitäten';

  @override
  String get historyEmptyBody => 'Beendete Aktivitäten erscheinen hier.';

  @override
  String get historyLoadError => 'Verlauf konnte nicht geladen werden';

  @override
  String get loadMore => 'Mehr laden';

  @override
  String get statsCountLabel => 'Aktivitäten';

  @override
  String get statsDistanceLabel => 'Strecke';

  @override
  String get statsTimeLabel => 'Bewegungszeit';

  @override
  String get detailTitle => 'Aktivitätsdetails';

  @override
  String get editDetails => 'Name und Notiz bearbeiten';

  @override
  String get fieldName => 'Name';

  @override
  String get fieldNote => 'Notiz';

  @override
  String get actionCancel => 'Abbrechen';

  @override
  String get deleteActivity => 'Löschen';

  @override
  String get deleteTitle => 'Diese Aktivität löschen?';

  @override
  String get deleteBody =>
      'Dadurch werden die Aktivität und ihre Route endgültig gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get homeRecentOpen => 'Details ansehen';

  @override
  String get mapSimulatedLabel => 'Routenvorschau (offline)';

  @override
  String get noRoutePoints => 'Keine Route aufgezeichnet';

  @override
  String get onboardingVideoFallback => 'Video nicht verfügbar';

  @override
  String get countdownGetReady => 'Mach dich bereit';

  @override
  String get settingsPrivacy => 'Datenschutz';

  @override
  String get privacyLocalOnly =>
      'Deine Aktivitäten, Routen und Einstellungen werden nur auf diesem Gerät gespeichert.';

  @override
  String get privacyPrivateDefault =>
      'Aktivitäten sind standardmäßig privat. Es wird nichts geteilt.';

  @override
  String get privacyNoAnalytics =>
      'Diese Version hat keine Analyse und lädt deine Aktivitäten, Routen oder persönlichen Angaben nicht hoch. Ist die Google-Karte aktiviert, lädt sie Kartenkacheln von Google.';

  @override
  String get privacyMoreLater =>
      'Weitere Datenschutzoptionen folgen in einer späteren Version.';

  @override
  String get settingsPersonal => 'Persönliche Angaben';

  @override
  String get personalIntro =>
      'Optional. Wird nur später für Schätzwerte genutzt und bleibt auf diesem Gerät. Du kannst es überspringen und jederzeit nachtragen.';

  @override
  String get personalWeight => 'Gewicht';

  @override
  String get personalHeight => 'Größe';

  @override
  String get personalFeet => 'Fuß';

  @override
  String get personalInches => 'Zoll';

  @override
  String personalRangeHint(String min, String max, String unit) {
    return 'Erlaubt: $min–$max $unit';
  }

  @override
  String get personalOutOfRange =>
      'Dieser Wert liegt außerhalb des erlaubten Bereichs.';

  @override
  String get personalHeightUnusual =>
      'Diese Größe ist ungewöhnlich. Bitte prüfe sie; du kannst trotzdem speichern.';

  @override
  String get personalSaved => 'Gespeichert';

  @override
  String get settingsDeleteData => 'Alle meine Daten löschen';

  @override
  String get deleteDataIntro =>
      'Dadurch werden alle gespeicherten Aktivitäten und Routen, deine persönlichen Angaben und deine Einstellungen endgültig von diesem Gerät gelöscht. Das kann nicht rückgängig gemacht werden.';

  @override
  String get deleteDataButton => 'Alles löschen';

  @override
  String get deleteDataConfirmTitle => 'Alle Daten löschen?';

  @override
  String get deleteDataConfirmBody =>
      'Alles auf diesem Gerät wird gelöscht und die App kehrt in den Ausgangszustand zurück.';

  @override
  String get deleteDataBusy =>
      'Beende oder verwirf zuerst die aktuelle Aktivität.';

  @override
  String get deleteDataFailed =>
      'Löschen fehlgeschlagen. Es wurde nichts geändert. Bitte versuche es erneut.';
}
