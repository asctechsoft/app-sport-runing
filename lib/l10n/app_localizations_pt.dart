// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Sport Running';

  @override
  String get tabHome => 'Início';

  @override
  String get tabRun => 'Correr';

  @override
  String get tabHistory => 'Histórico';

  @override
  String get tabSettings => 'Configurações';

  @override
  String get homeToday => 'Hoje';

  @override
  String get homeReadyTitle => 'Pronto para correr?';

  @override
  String get homeReadySubtitle => 'Registre seu percurso';

  @override
  String get homeStartRun => 'Iniciar corrida';

  @override
  String get homeRecentTitle => 'Última corrida';

  @override
  String get homeRecentEmptyTitle => 'Nenhuma corrida ainda';

  @override
  String get homeRecentEmptyBody => 'Comece sua primeira corrida.';

  @override
  String get comingSoonTitle => 'Em breve';

  @override
  String get comingSoonBody =>
      'Este recurso ainda não está disponível nesta versão.';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsUnits => 'Unidades';

  @override
  String get settingsTheme => 'Aparência';

  @override
  String get settingsReplayIntro => 'Rever a introdução';

  @override
  String settingsVersion(String version) {
    return 'Versão $version';
  }

  @override
  String get themeSystem => 'Padrão do sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Escuro';

  @override
  String get languageSystem => 'Idioma do dispositivo';

  @override
  String get languageSearchHint => 'Buscar idioma';

  @override
  String get languageNoResults => 'Nenhum idioma encontrado';

  @override
  String get languageApply => 'Aplicar';

  @override
  String get unitsDistance => 'Distância';

  @override
  String get unitsWeight => 'Peso';

  @override
  String get unitsHeight => 'Altura';

  @override
  String get unitKm => 'Quilômetros (km)';

  @override
  String get unitMi => 'Milhas (mi)';

  @override
  String get unitKg => 'Quilogramas (kg)';

  @override
  String get unitLb => 'Libras (lb)';

  @override
  String get unitCm => 'Centímetros (cm)';

  @override
  String get unitFtIn => 'Pés e polegadas (ft, in)';

  @override
  String get unitsNote => 'Alterar as unidades não muda os dados salvos.';

  @override
  String get unitsSave => 'Salvar alterações';

  @override
  String get onboardingNext => 'Continuar';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboarding1Title => 'Acompanhe cada movimento';

  @override
  String get onboarding1Body =>
      'Registre corrida, caminhada e ciclismo com um toque.';

  @override
  String get onboarding2Title => 'Seus dados ficam com você';

  @override
  String get onboarding2Body =>
      'As atividades são salvas no seu dispositivo e funcionam sem internet.';

  @override
  String get onboarding3Title => 'Pronto quando você estiver';

  @override
  String get onboarding3Body =>
      'Não precisa de conta. Comece sua primeira atividade agora.';

  @override
  String homeDateHeading(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String get runTitle => 'Iniciar uma atividade';

  @override
  String get typeRun => 'Corrida';

  @override
  String get typeWalk => 'Caminhada';

  @override
  String get typeCycle => 'Ciclismo';

  @override
  String get envOutdoor => 'Ao ar livre';

  @override
  String get envIndoor => 'Em ambiente fechado';

  @override
  String get envOutdoorHint => 'Usa o GPS para medir a distância.';

  @override
  String get envIndoorHint =>
      'Sem GPS. Registra só o tempo; a distância mostra --.';

  @override
  String get permLocationTitle => 'Acesso à localização necessário';

  @override
  String get permLocationBody =>
      'O Sport Running usa sua localização enquanto o app está aberto para medir a distância. Ela fica no seu dispositivo.';

  @override
  String get permAllow => 'Permitir localização';

  @override
  String get permDeniedBody =>
      'A localização está desativada. Sem ela, a distância ao ar livre não pode ser medida.';

  @override
  String get permBlockedBody =>
      'A localização foi negada permanentemente. Ative-a nas configurações do sistema.';

  @override
  String get permOpenSettings => 'Abrir configurações';

  @override
  String get gpsUnavailableBody =>
      'A gravação com GPS ainda não está disponível nesta versão. O modo em ambiente fechado funciona.';

  @override
  String get simulatedBanner => 'DADOS SIMULADOS – não salvos no histórico';

  @override
  String get startActivity => 'Iniciar';

  @override
  String get liveTime => 'Tempo';

  @override
  String get liveDistance => 'Distância';

  @override
  String get livePace => 'Ritmo';

  @override
  String get liveSpeed => 'Velocidade';

  @override
  String get statusRecording => 'Gravando';

  @override
  String get statusPaused => 'Pausado';

  @override
  String get actionPause => 'Pausar';

  @override
  String get actionResume => 'Retomar';

  @override
  String get actionFinish => 'Concluir';

  @override
  String get actionDiscard => 'Descartar';

  @override
  String get gapNotice =>
      'O sinal de GPS foi perdido por um tempo. O tempo continuou; o trecho que falta não é estimado.';

  @override
  String get discardDialogTitle => 'Descartar esta atividade?';

  @override
  String get discardDialogBody => 'Nada será salvo.';

  @override
  String get keepGoing => 'Continuar';

  @override
  String get resultTitle => 'Resumo da atividade';

  @override
  String get shortWarningTitle => 'Atividade muito curta';

  @override
  String get shortWarningBody =>
      'Esta atividade tem menos de 1 minuto ou, ao ar livre, menos de 100 m. Você ainda pode salvá-la.';

  @override
  String get saveActivity => 'Salvar';

  @override
  String get saveNameHint => 'Nome (opcional)';

  @override
  String get saveFailedTitle => 'Não foi possível salvar';

  @override
  String get saveFailedBody =>
      'Sua atividade ainda está aqui. Tente novamente.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get savedSimulated => 'Atividade simulada – não salva no histórico.';

  @override
  String get savedDone => 'Atividade salva';

  @override
  String get done => 'Concluído';

  @override
  String get totalTime => 'Tempo total';

  @override
  String get movingTime => 'Tempo em movimento';

  @override
  String get pausedTime => 'Tempo pausado';

  @override
  String get historyEmptyTitle => 'Nenhuma atividade ainda';

  @override
  String get historyEmptyBody => 'As atividades concluídas aparecem aqui.';

  @override
  String get historyLoadError => 'Não foi possível carregar o histórico';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String get statsCountLabel => 'Atividades';

  @override
  String get statsDistanceLabel => 'Distância';

  @override
  String get statsTimeLabel => 'Tempo em movimento';

  @override
  String get detailTitle => 'Detalhes da atividade';

  @override
  String get editDetails => 'Editar nome e nota';

  @override
  String get fieldName => 'Nome';

  @override
  String get fieldNote => 'Nota';

  @override
  String get actionCancel => 'Cancelar';

  @override
  String get deleteActivity => 'Excluir';

  @override
  String get deleteTitle => 'Excluir esta atividade?';

  @override
  String get deleteBody =>
      'Isso exclui permanentemente a atividade e o percurso. Não pode ser desfeito.';

  @override
  String get homeRecentOpen => 'Ver detalhes';

  @override
  String get mapSimulatedLabel => 'Prévia do percurso (offline)';

  @override
  String get noRoutePoints => 'Nenhum percurso registrado';

  @override
  String get onboardingVideoFallback => 'Vídeo indisponível';

  @override
  String get countdownGetReady => 'Prepare-se';

  @override
  String get settingsPrivacy => 'Privacidade';

  @override
  String get privacyLocalOnly =>
      'Suas atividades, percursos e configurações ficam salvos apenas neste dispositivo.';

  @override
  String get privacyPrivateDefault =>
      'As atividades são privadas por padrão. Nada é compartilhado.';

  @override
  String get privacyNoAnalytics =>
      'Esta versão não tem análise de dados e não envia suas atividades, percursos nem informações pessoais. Se o mapa do Google estiver ativado, ele carrega os blocos do mapa do Google.';

  @override
  String get privacyMoreLater =>
      'Mais opções de privacidade serão adicionadas em uma versão futura.';

  @override
  String get settingsPersonal => 'Informações pessoais';

  @override
  String get personalIntro =>
      'Opcional. Usado apenas para estimar valores no futuro e mantido neste dispositivo. Você pode pular e adicionar quando quiser.';

  @override
  String get personalWeight => 'Peso';

  @override
  String get personalHeight => 'Altura';

  @override
  String get personalFeet => 'Pés';

  @override
  String get personalInches => 'Polegadas';

  @override
  String personalRangeHint(String min, String max, String unit) {
    return 'Permitido: $min–$max $unit';
  }

  @override
  String get personalOutOfRange =>
      'Este valor está fora do intervalo permitido.';

  @override
  String get personalHeightUnusual =>
      'Esta altura é incomum. Confira; você ainda pode salvar.';

  @override
  String get personalSaved => 'Salvo';

  @override
  String get settingsDeleteData => 'Excluir todos os meus dados';

  @override
  String get deleteDataIntro =>
      'Isso remove permanentemente todas as atividades e percursos salvos, suas informações pessoais e suas configurações deste dispositivo. Não pode ser desfeito.';

  @override
  String get deleteDataButton => 'Excluir tudo';

  @override
  String get deleteDataConfirmTitle => 'Excluir todos os dados?';

  @override
  String get deleteDataConfirmBody =>
      'Tudo neste dispositivo será apagado e o app voltará ao estado inicial.';

  @override
  String get deleteDataBusy =>
      'Conclua ou descarte primeiro a atividade atual.';

  @override
  String get deleteDataFailed =>
      'Não foi possível excluir. Nada foi alterado. Tente novamente.';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');
}
