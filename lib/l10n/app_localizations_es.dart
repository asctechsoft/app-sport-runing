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

  @override
  String get runTitle => 'Iniciar una actividad';

  @override
  String get typeRun => 'Correr';

  @override
  String get typeWalk => 'Caminar';

  @override
  String get typeCycle => 'Ciclismo';

  @override
  String get envOutdoor => 'Exterior';

  @override
  String get envIndoor => 'Interior';

  @override
  String get envOutdoorHint => 'Usa el GPS para medir la distancia.';

  @override
  String get envIndoorHint =>
      'Sin GPS. Solo registra el tiempo; la distancia muestra --.';

  @override
  String get permLocationTitle => 'Se necesita acceso a la ubicación';

  @override
  String get permLocationBody =>
      'Sport Running usa tu ubicación mientras la app está abierta para medir la distancia. Se queda en tu dispositivo.';

  @override
  String get permAllow => 'Permitir ubicación';

  @override
  String get permDeniedBody =>
      'La ubicación está desactivada. Sin ella no se puede medir la distancia en exteriores.';

  @override
  String get permBlockedBody =>
      'La ubicación se denegó de forma permanente. Actívala en los ajustes del sistema.';

  @override
  String get permOpenSettings => 'Abrir ajustes';

  @override
  String get gpsUnavailableBody =>
      'La grabación con GPS aún no está disponible en esta versión. El modo interior funciona.';

  @override
  String get simulatedBanner =>
      'DATOS SIMULADOS – no se guardan en el historial';

  @override
  String get startActivity => 'Empezar';

  @override
  String get liveTime => 'Tiempo';

  @override
  String get liveDistance => 'Distancia';

  @override
  String get livePace => 'Ritmo';

  @override
  String get liveSpeed => 'Velocidad';

  @override
  String get statusRecording => 'Grabando';

  @override
  String get statusPaused => 'En pausa';

  @override
  String get actionPause => 'Pausar';

  @override
  String get actionResume => 'Reanudar';

  @override
  String get actionFinish => 'Terminar';

  @override
  String get actionDiscard => 'Descartar';

  @override
  String get gapNotice =>
      'Se perdió la señal GPS durante un tiempo. El tiempo siguió corriendo; la parte que falta no se estima.';

  @override
  String get discardDialogTitle => '¿Descartar esta actividad?';

  @override
  String get discardDialogBody => 'No se guardará nada.';

  @override
  String get keepGoing => 'Seguir';

  @override
  String get resultTitle => 'Resumen de la actividad';

  @override
  String get shortWarningTitle => 'Actividad muy corta';

  @override
  String get shortWarningBody =>
      'Esta actividad dura menos de 1 minuto o, en exteriores, menos de 100 m. Aún puedes guardarla.';

  @override
  String get saveActivity => 'Guardar';

  @override
  String get saveNameHint => 'Nombre (opcional)';

  @override
  String get saveFailedTitle => 'No se pudo guardar';

  @override
  String get saveFailedBody => 'Tu actividad sigue aquí. Inténtalo de nuevo.';

  @override
  String get retry => 'Reintentar';

  @override
  String get savedSimulated =>
      'Actividad simulada – no se guardó en el historial.';

  @override
  String get savedDone => 'Actividad guardada';

  @override
  String get done => 'Hecho';

  @override
  String get totalTime => 'Tiempo total';

  @override
  String get movingTime => 'Tiempo en movimiento';

  @override
  String get pausedTime => 'Tiempo en pausa';

  @override
  String get historyEmptyTitle => 'Aún no hay actividades';

  @override
  String get historyEmptyBody => 'Las actividades terminadas aparecen aquí.';

  @override
  String get historyLoadError => 'No se pudo cargar el historial';

  @override
  String get loadMore => 'Cargar más';

  @override
  String get statsCountLabel => 'Actividades';

  @override
  String get statsDistanceLabel => 'Distancia';

  @override
  String get statsTimeLabel => 'Tiempo en movimiento';

  @override
  String get detailTitle => 'Detalles de la actividad';

  @override
  String get editDetails => 'Editar nombre y nota';

  @override
  String get fieldName => 'Nombre';

  @override
  String get fieldNote => 'Nota';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get deleteActivity => 'Eliminar';

  @override
  String get deleteTitle => '¿Eliminar esta actividad?';

  @override
  String get deleteBody =>
      'Esto elimina de forma permanente la actividad y su ruta. No se puede deshacer.';

  @override
  String get homeRecentOpen => 'Ver detalles';

  @override
  String get mapSimulatedLabel => 'Vista previa de la ruta (sin conexión)';

  @override
  String get noRoutePoints => 'No se registró ninguna ruta';

  @override
  String get onboardingVideoFallback => 'Vídeo no disponible';

  @override
  String get countdownGetReady => 'Prepárate';

  @override
  String get settingsPrivacy => 'Privacidad';

  @override
  String get privacyLocalOnly =>
      'Tus actividades, rutas y ajustes se guardan solo en este dispositivo.';

  @override
  String get privacyPrivateDefault =>
      'Las actividades son privadas por defecto. No se comparte nada.';

  @override
  String get privacyNoAnalytics =>
      'Esta versión no tiene analítica y no sube tus actividades, rutas ni información personal. Si el mapa de Google está activado, carga los mosaicos del mapa desde Google.';

  @override
  String get privacyMoreLater =>
      'Se añadirán más opciones de privacidad en una versión posterior.';

  @override
  String get settingsPersonal => 'Información personal';

  @override
  String get personalIntro =>
      'Opcional. Solo se usa para estimar valores más adelante y se guarda en este dispositivo. Puedes omitirlo y añadirlo cuando quieras.';

  @override
  String get personalWeight => 'Peso';

  @override
  String get personalHeight => 'Altura';

  @override
  String get personalFeet => 'Pies';

  @override
  String get personalInches => 'Pulgadas';

  @override
  String personalRangeHint(String min, String max, String unit) {
    return 'Permitido: $min–$max $unit';
  }

  @override
  String get personalOutOfRange => 'Este valor está fuera del rango permitido.';

  @override
  String get personalHeightUnusual =>
      'Esta altura es inusual. Compruébala; aún puedes guardar.';

  @override
  String get personalSaved => 'Guardado';

  @override
  String get settingsDeleteData => 'Eliminar todos mis datos';

  @override
  String get deleteDataIntro =>
      'Esto elimina de forma permanente todas las actividades y rutas guardadas, tu información personal y tus ajustes de este dispositivo. No se puede deshacer.';

  @override
  String get deleteDataButton => 'Eliminar todo';

  @override
  String get deleteDataConfirmTitle => '¿Eliminar todos los datos?';

  @override
  String get deleteDataConfirmBody =>
      'Todo lo de este dispositivo se borrará y la app volverá a su estado inicial.';

  @override
  String get deleteDataBusy =>
      'Termina o descarta primero la actividad actual.';

  @override
  String get deleteDataFailed =>
      'No se pudo eliminar. No se cambió nada. Inténtalo de nuevo.';
}
