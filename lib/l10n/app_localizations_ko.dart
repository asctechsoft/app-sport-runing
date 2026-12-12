// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get appTitle => 'Sport Running';

  @override
  String get tabHome => '홈';

  @override
  String get tabRun => '달리기';

  @override
  String get tabHistory => '기록';

  @override
  String get tabSettings => '설정';

  @override
  String get homeToday => '오늘';

  @override
  String get homeReadyTitle => '달릴 준비 되셨나요?';

  @override
  String get homeReadySubtitle => '나의 여정을 기록하세요';

  @override
  String get homeStartRun => '달리기 시작';

  @override
  String get homeRecentTitle => '최근 달리기';

  @override
  String get homeRecentEmptyTitle => '아직 달리기 기록이 없습니다';

  @override
  String get homeRecentEmptyBody => '첫 달리기를 시작해 보세요.';

  @override
  String get comingSoonTitle => '곧 제공됩니다';

  @override
  String get comingSoonBody => '이 기능은 이 버전에서 아직 사용할 수 없습니다.';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsLanguage => '언어';

  @override
  String get settingsUnits => '단위';

  @override
  String get settingsTheme => '화면 모드';

  @override
  String get settingsReplayIntro => '소개 다시 보기';

  @override
  String settingsVersion(String version) {
    return '버전 $version';
  }

  @override
  String get themeSystem => '시스템 설정 따르기';

  @override
  String get themeLight => '라이트';

  @override
  String get themeDark => '다크';

  @override
  String get languageSystem => '기기 언어';

  @override
  String get languageSearchHint => '언어 검색';

  @override
  String get languageNoResults => '일치하는 언어가 없습니다';

  @override
  String get languageApply => '적용';

  @override
  String get unitsDistance => '거리';

  @override
  String get unitsWeight => '체중';

  @override
  String get unitsHeight => '키';

  @override
  String get unitKm => '킬로미터 (km)';

  @override
  String get unitMi => '마일 (mi)';

  @override
  String get unitKg => '킬로그램 (kg)';

  @override
  String get unitLb => '파운드 (lb)';

  @override
  String get unitCm => '센티미터 (cm)';

  @override
  String get unitFtIn => '피트와 인치 (ft, in)';

  @override
  String get unitsNote => '단위를 바꿔도 저장된 데이터는 바뀌지 않습니다.';

  @override
  String get unitsSave => '변경 사항 저장';

  @override
  String get onboardingNext => '계속';

  @override
  String get onboardingSkip => '건너뛰기';

  @override
  String get onboardingStart => '시작하기';

  @override
  String get onboarding1Title => '모든 움직임을 기록하세요';

  @override
  String get onboarding1Body => '러닝, 걷기, 자전거를 한 번의 터치로 기록하세요.';

  @override
  String get onboarding2Title => '내 데이터는 내 곁에';

  @override
  String get onboarding2Body => '활동은 기기에 저장되며 인터넷 없이도 사용할 수 있습니다.';

  @override
  String get onboarding3Title => '준비되면 바로 시작';

  @override
  String get onboarding3Body => '계정이 필요 없습니다. 지금 첫 활동을 시작하세요.';

  @override
  String homeDateHeading(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }
}
