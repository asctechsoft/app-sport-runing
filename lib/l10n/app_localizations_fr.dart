// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Sport Running';

  @override
  String get tabHome => 'Accueil';

  @override
  String get tabRun => 'Courir';

  @override
  String get tabHistory => 'Historique';

  @override
  String get tabSettings => 'Réglages';

  @override
  String get homeToday => 'Aujourd\'hui';

  @override
  String get homeReadyTitle => 'Prêt à courir ?';

  @override
  String get homeReadySubtitle => 'Enregistrez votre parcours';

  @override
  String get homeStartRun => 'Démarrer la course';

  @override
  String get homeRecentTitle => 'Dernière course';

  @override
  String get homeRecentEmptyTitle => 'Aucune course pour le moment';

  @override
  String get homeRecentEmptyBody => 'Lancez votre première course.';

  @override
  String get comingSoonTitle => 'Bientôt disponible';

  @override
  String get comingSoonBody =>
      'Cette fonctionnalité n\'est pas encore disponible dans cette version.';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get settingsLanguage => 'Langue';

  @override
  String get settingsUnits => 'Unités';

  @override
  String get settingsTheme => 'Apparence';

  @override
  String get settingsReplayIntro => 'Revoir l\'introduction';

  @override
  String settingsVersion(String version) {
    return 'Version $version';
  }

  @override
  String get themeSystem => 'Réglage du système';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeDark => 'Sombre';

  @override
  String get languageSystem => 'Langue de l\'appareil';

  @override
  String get languageSearchHint => 'Rechercher une langue';

  @override
  String get languageNoResults => 'Aucune langue correspondante';

  @override
  String get languageApply => 'Appliquer';

  @override
  String get unitsDistance => 'Distance';

  @override
  String get unitsWeight => 'Poids';

  @override
  String get unitsHeight => 'Taille';

  @override
  String get unitKm => 'Kilomètres (km)';

  @override
  String get unitMi => 'Miles (mi)';

  @override
  String get unitKg => 'Kilogrammes (kg)';

  @override
  String get unitLb => 'Livres (lb)';

  @override
  String get unitCm => 'Centimètres (cm)';

  @override
  String get unitFtIn => 'Pieds et pouces (ft, in)';

  @override
  String get unitsNote =>
      'Changer d\'unité ne modifie pas les données enregistrées.';

  @override
  String get unitsSave => 'Enregistrer les modifications';

  @override
  String get onboardingNext => 'Continuer';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboarding1Title => 'Suivez chaque mouvement';

  @override
  String get onboarding1Body =>
      'Enregistrez course, marche et vélo d\'une simple pression.';

  @override
  String get onboarding2Title => 'Vos données restent chez vous';

  @override
  String get onboarding2Body =>
      'Les activités sont enregistrées sur votre appareil et fonctionnent sans internet.';

  @override
  String get onboarding3Title => 'Prêt quand vous l\'êtes';

  @override
  String get onboarding3Body =>
      'Aucun compte requis. Commencez votre première activité maintenant.';

  @override
  String homeDateHeading(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String get runTitle => 'Démarrer une activité';

  @override
  String get typeRun => 'Course';

  @override
  String get typeWalk => 'Marche';

  @override
  String get typeCycle => 'Vélo';

  @override
  String get envOutdoor => 'Extérieur';

  @override
  String get envIndoor => 'Intérieur';

  @override
  String get envOutdoorHint => 'Utilise le GPS pour mesurer la distance.';

  @override
  String get envIndoorHint =>
      'Sans GPS. Enregistre seulement le temps ; la distance affiche --.';

  @override
  String get permLocationTitle => 'Accès à la position requis';

  @override
  String get permLocationBody =>
      'Sport Running utilise votre position quand l\'app est ouverte pour mesurer la distance. Elle reste sur votre appareil.';

  @override
  String get permAllow => 'Autoriser la position';

  @override
  String get permDeniedBody =>
      'La position est désactivée. Sans elle, la distance en extérieur ne peut pas être mesurée.';

  @override
  String get permBlockedBody =>
      'La position a été refusée définitivement. Activez-la dans les réglages système.';

  @override
  String get permOpenSettings => 'Ouvrir les réglages';

  @override
  String get gpsUnavailableBody =>
      'L\'enregistrement GPS n\'est pas encore disponible dans cette version. Le mode intérieur fonctionne.';

  @override
  String get simulatedBanner =>
      'DONNÉES SIMULÉES – non enregistrées dans l\'historique';

  @override
  String get startActivity => 'Démarrer';

  @override
  String get liveTime => 'Temps';

  @override
  String get liveDistance => 'Distance';

  @override
  String get livePace => 'Allure';

  @override
  String get liveSpeed => 'Vitesse';

  @override
  String get statusRecording => 'Enregistrement';

  @override
  String get statusPaused => 'En pause';

  @override
  String get actionPause => 'Pause';

  @override
  String get actionResume => 'Reprendre';

  @override
  String get actionFinish => 'Terminer';

  @override
  String get actionDiscard => 'Abandonner';

  @override
  String get gapNotice =>
      'Le signal GPS a été perdu un moment. Le temps a continué ; la partie manquante n\'est pas estimée.';

  @override
  String get discardDialogTitle => 'Abandonner cette activité ?';

  @override
  String get discardDialogBody => 'Rien ne sera enregistré.';

  @override
  String get keepGoing => 'Continuer';

  @override
  String get resultTitle => 'Résumé de l\'activité';

  @override
  String get shortWarningTitle => 'Activité très courte';

  @override
  String get shortWarningBody =>
      'Cette activité dure moins d\'une minute ou, en extérieur, moins de 100 m. Vous pouvez quand même l\'enregistrer.';

  @override
  String get saveActivity => 'Enregistrer';

  @override
  String get saveNameHint => 'Nom (facultatif)';

  @override
  String get saveFailedTitle => 'Échec de l\'enregistrement';

  @override
  String get saveFailedBody => 'Votre activité est toujours là. Réessayez.';

  @override
  String get retry => 'Réessayer';

  @override
  String get savedSimulated =>
      'Activité simulée – non enregistrée dans l\'historique.';

  @override
  String get savedDone => 'Activité enregistrée';

  @override
  String get done => 'Terminé';

  @override
  String get totalTime => 'Temps total';

  @override
  String get movingTime => 'Temps en mouvement';

  @override
  String get pausedTime => 'Temps en pause';

  @override
  String get historyEmptyTitle => 'Aucune activité pour le moment';

  @override
  String get historyEmptyBody => 'Les activités terminées apparaissent ici.';

  @override
  String get historyLoadError => 'Impossible de charger l\'historique';

  @override
  String get loadMore => 'Charger plus';

  @override
  String get statsCountLabel => 'Activités';

  @override
  String get statsDistanceLabel => 'Distance';

  @override
  String get statsTimeLabel => 'Temps en mouvement';

  @override
  String get detailTitle => 'Détails de l\'activité';

  @override
  String get editDetails => 'Modifier le nom et la note';

  @override
  String get fieldName => 'Nom';

  @override
  String get fieldNote => 'Note';

  @override
  String get actionCancel => 'Annuler';

  @override
  String get deleteActivity => 'Supprimer';

  @override
  String get deleteTitle => 'Supprimer cette activité ?';

  @override
  String get deleteBody =>
      'Cela supprime définitivement l\'activité et son parcours. Action irréversible.';

  @override
  String get homeRecentOpen => 'Voir les détails';

  @override
  String get mapSimulatedLabel => 'Aperçu du parcours (hors ligne)';

  @override
  String get noRoutePoints => 'Aucun parcours enregistré';

  @override
  String get onboardingVideoFallback => 'Vidéo indisponible';

  @override
  String get countdownGetReady => 'Préparez-vous';

  @override
  String get settingsPrivacy => 'Confidentialité';

  @override
  String get privacyLocalOnly =>
      'Vos activités, parcours et réglages sont enregistrés uniquement sur cet appareil.';

  @override
  String get privacyPrivateDefault =>
      'Les activités sont privées par défaut. Rien n\'est partagé.';

  @override
  String get privacyNoAnalytics =>
      'Cette version n\'a aucune analyse et ne transmet pas vos activités, parcours ni informations personnelles. Si la carte Google est activée, elle charge les tuiles de carte depuis Google.';

  @override
  String get privacyMoreLater =>
      'D\'autres options de confidentialité seront ajoutées dans une version ultérieure.';

  @override
  String get settingsPersonal => 'Informations personnelles';

  @override
  String get personalIntro =>
      'Facultatif. Utilisé uniquement pour estimer des valeurs plus tard et conservé sur cet appareil. Vous pouvez l\'ignorer et l\'ajouter quand vous voulez.';

  @override
  String get personalWeight => 'Poids';

  @override
  String get personalHeight => 'Taille';

  @override
  String get personalFeet => 'Pieds';

  @override
  String get personalInches => 'Pouces';

  @override
  String personalRangeHint(String min, String max, String unit) {
    return 'Autorisé : $min–$max $unit';
  }

  @override
  String get personalOutOfRange =>
      'Cette valeur est hors de la plage autorisée.';

  @override
  String get personalHeightUnusual =>
      'Cette taille est inhabituelle. Vérifiez-la ; vous pouvez quand même enregistrer.';

  @override
  String get personalSaved => 'Enregistré';

  @override
  String get settingsDeleteData => 'Supprimer toutes mes données';

  @override
  String get deleteDataIntro =>
      'Cela supprime définitivement toutes les activités et parcours enregistrés, vos informations personnelles et vos réglages de cet appareil. Action irréversible.';

  @override
  String get deleteDataButton => 'Tout supprimer';

  @override
  String get deleteDataConfirmTitle => 'Supprimer toutes les données ?';

  @override
  String get deleteDataConfirmBody =>
      'Tout ce qui se trouve sur cet appareil sera effacé et l\'app reviendra à son état initial.';

  @override
  String get deleteDataBusy =>
      'Terminez ou abandonnez d\'abord l\'activité en cours.';

  @override
  String get deleteDataFailed =>
      'Suppression impossible. Rien n\'a été modifié. Réessayez.';
}
