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
}
