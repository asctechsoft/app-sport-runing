// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Sport Running';

  @override
  String get tabHome => 'Inicio';

  @override
  String get tabRun => 'Correr';

  @override
  String get tabHistory => 'Historial';

  @override
  String get tabSettings => 'Ajustes';

  @override
  String get homeToday => 'Hoy';

  @override
  String get homeReadyTitle => '¿Listo para correr?';

  @override
  String get homeReadySubtitle => 'Registra tu recorrido';

  @override
  String get homeStartRun => 'Empezar a correr';

  @override
  String get homeRecentTitle => 'Última carrera';

  @override
  String get homeRecentEmptyTitle => 'Aún no hay carreras';

  @override
  String get homeRecentEmptyBody => 'Empieza tu primera carrera.';

  @override
  String get comingSoonTitle => 'Próximamente';

  @override
  String get comingSoonBody =>
      'Esta función aún no está disponible en esta versión.';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsUnits => 'Unidades';

  @override
  String get settingsTheme => 'Apariencia';

  @override
  String get settingsReplayIntro => 'Ver de nuevo la introducción';

  @override
  String settingsVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get themeSystem => 'Predeterminado del sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get languageSystem => 'Idioma del dispositivo';

  @override
  String get languageSearchHint => 'Buscar idioma';

  @override
  String get languageNoResults => 'Ningún idioma coincide';

  @override
  String get languageApply => 'Aplicar';

  @override
  String get unitsDistance => 'Distancia';

  @override
  String get unitsWeight => 'Peso';

  @override
  String get unitsHeight => 'Altura';

  @override
  String get unitKm => 'Kilómetros (km)';

  @override
  String get unitMi => 'Millas (mi)';

  @override
  String get unitKg => 'Kilogramos (kg)';

  @override
  String get unitLb => 'Libras (lb)';

  @override
  String get unitCm => 'Centímetros (cm)';

  @override
  String get unitFtIn => 'Pies y pulgadas (ft, in)';

  @override
  String get unitsNote =>
      'Cambiar las unidades no modifica los datos guardados.';

  @override
  String get unitsSave => 'Guardar cambios';

  @override
  String get onboardingNext => 'Continuar';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String get onboarding1Title => 'Registra cada movimiento';

  @override
  String get onboarding1Body =>
      'Registra correr, caminar y andar en bici con un toque.';

  @override
  String get onboarding2Title => 'Tus datos se quedan contigo';

  @override
  String get onboarding2Body =>
      'Las actividades se guardan en tu dispositivo y funcionan sin internet.';

  @override
  String get onboarding3Title => 'Listo cuando tú lo estés';

  @override
  String get onboarding3Body =>
      'No necesitas cuenta. Empieza tu primera actividad ahora.';

  @override
  String homeDateHeading(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }
}
