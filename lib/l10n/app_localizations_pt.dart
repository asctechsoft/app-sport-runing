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
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');
}
