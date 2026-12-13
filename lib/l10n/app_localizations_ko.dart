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

  @override
  String get runTitle => '활동 시작';

  @override
  String get typeRun => '달리기';

  @override
  String get typeWalk => '걷기';

  @override
  String get typeCycle => '자전거';

  @override
  String get envOutdoor => '야외';

  @override
  String get envIndoor => '실내';

  @override
  String get envOutdoorHint => 'GPS로 거리를 측정합니다.';

  @override
  String get envIndoorHint => 'GPS 없음. 시간만 기록하며 거리는 --로 표시됩니다.';

  @override
  String get permLocationTitle => '위치 접근 권한이 필요합니다';

  @override
  String get permLocationBody =>
      '거리를 측정하기 위해 앱을 사용하는 동안 위치를 사용합니다. 데이터는 기기에만 저장됩니다.';

  @override
  String get permAllow => '위치 허용';

  @override
  String get permDeniedBody => '위치가 꺼져 있습니다. 위치가 없으면 야외 거리를 측정할 수 없습니다.';

  @override
  String get permBlockedBody => '위치 권한이 영구적으로 거부되었습니다. 시스템 설정에서 켜 주세요.';

  @override
  String get permOpenSettings => '설정 열기';

  @override
  String get gpsUnavailableBody =>
      '이 버전에서는 아직 GPS 기록을 사용할 수 없습니다. 실내 모드는 사용할 수 있습니다.';

  @override
  String get simulatedBanner => '시뮬레이션 데이터 – 기록에 저장되지 않음';

  @override
  String get startActivity => '시작';

  @override
  String get liveTime => '시간';

  @override
  String get liveDistance => '거리';

  @override
  String get livePace => '페이스';

  @override
  String get liveSpeed => '속도';

  @override
  String get statusRecording => '기록 중';

  @override
  String get statusPaused => '일시정지됨';

  @override
  String get actionPause => '일시정지';

  @override
  String get actionResume => '계속';

  @override
  String get actionFinish => '종료';

  @override
  String get actionDiscard => '삭제';

  @override
  String get gapNotice => 'GPS 신호가 한동안 끊겼습니다. 시간은 계속 흘렀으며 누락된 구간은 추정하지 않습니다.';

  @override
  String get discardDialogTitle => '이 활동을 삭제할까요?';

  @override
  String get discardDialogBody => '아무것도 저장되지 않습니다.';

  @override
  String get keepGoing => '계속하기';

  @override
  String get resultTitle => '활동 요약';

  @override
  String get shortWarningTitle => '매우 짧은 활동';

  @override
  String get shortWarningBody =>
      '이 활동은 1분 미만이거나 야외에서 100 m 미만입니다. 그래도 저장할 수 있습니다.';

  @override
  String get saveActivity => '저장';

  @override
  String get saveNameHint => '이름(선택)';

  @override
  String get saveFailedTitle => '저장할 수 없습니다';

  @override
  String get saveFailedBody => '활동은 그대로 있습니다. 다시 시도하세요.';

  @override
  String get retry => '다시 시도';

  @override
  String get savedSimulated => '시뮬레이션 활동 – 기록에 저장되지 않았습니다.';

  @override
  String get savedDone => '활동이 저장되었습니다';

  @override
  String get done => '완료';

  @override
  String get totalTime => '총 시간';

  @override
  String get movingTime => '이동 시간';

  @override
  String get pausedTime => '일시정지 시간';

  @override
  String get historyEmptyTitle => '아직 활동이 없습니다';

  @override
  String get historyEmptyBody => '완료한 활동이 여기에 표시됩니다.';

  @override
  String get historyLoadError => '기록을 불러올 수 없습니다';

  @override
  String get loadMore => '더 보기';

  @override
  String get statsCountLabel => '활동';

  @override
  String get statsDistanceLabel => '거리';

  @override
  String get statsTimeLabel => '이동 시간';

  @override
  String get detailTitle => '활동 상세';

  @override
  String get editDetails => '이름과 메모 편집';

  @override
  String get fieldName => '이름';

  @override
  String get fieldNote => '메모';

  @override
  String get actionCancel => '취소';

  @override
  String get deleteActivity => '삭제';

  @override
  String get deleteTitle => '이 활동을 삭제할까요?';

  @override
  String get deleteBody => '활동과 경로가 영구적으로 삭제됩니다. 되돌릴 수 없습니다.';

  @override
  String get homeRecentOpen => '상세 보기';

  @override
  String get mapSimulatedLabel => '경로 미리보기(오프라인)';

  @override
  String get noRoutePoints => '기록된 경로 없음';

  @override
  String get onboardingVideoFallback => '동영상을 재생할 수 없습니다';

  @override
  String get countdownGetReady => '준비하세요';

  @override
  String get settingsPrivacy => '개인정보';

  @override
  String get privacyLocalOnly => '활동, 경로, 설정은 이 기기에만 저장됩니다.';

  @override
  String get privacyPrivateDefault => '활동은 기본적으로 비공개입니다. 공유되는 것은 없습니다.';

  @override
  String get privacyNoAnalytics =>
      '이 버전에는 분석 기능이 없으며 활동, 경로, 개인 정보를 업로드하지 않습니다. Google 지도를 켜면 Google에서 지도 타일을 불러옵니다.';

  @override
  String get privacyMoreLater => '추가 개인정보 옵션은 이후 버전에서 제공됩니다.';

  @override
  String get settingsPersonal => '개인 정보';

  @override
  String get personalIntro =>
      '선택 사항입니다. 나중에 추정값을 계산할 때만 사용하며 이 기기에 저장됩니다. 건너뛰고 언제든 추가할 수 있습니다.';

  @override
  String get personalWeight => '체중';

  @override
  String get personalHeight => '키';

  @override
  String get personalFeet => '피트';

  @override
  String get personalInches => '인치';

  @override
  String personalRangeHint(String min, String max, String unit) {
    return '허용 범위: $min–$max $unit';
  }

  @override
  String get personalOutOfRange => '이 값은 허용 범위를 벗어났습니다.';

  @override
  String get personalHeightUnusual =>
      '이 키는 일반적이지 않습니다. 확인해 주세요. 그래도 저장할 수 있습니다.';

  @override
  String get personalSaved => '저장됨';

  @override
  String get settingsDeleteData => '내 데이터 모두 삭제';

  @override
  String get deleteDataIntro =>
      '저장된 모든 활동과 경로, 개인 정보, 설정이 이 기기에서 영구적으로 삭제됩니다. 되돌릴 수 없습니다.';

  @override
  String get deleteDataButton => '모두 삭제';

  @override
  String get deleteDataConfirmTitle => '모든 데이터를 삭제할까요?';

  @override
  String get deleteDataConfirmBody => '이 기기의 모든 항목이 지워지고 앱이 처음 실행한 상태로 돌아갑니다.';

  @override
  String get deleteDataBusy => '먼저 현재 활동을 종료하거나 삭제하세요.';

  @override
  String get deleteDataFailed => '삭제할 수 없습니다. 변경된 내용은 없습니다. 다시 시도해 주세요.';
}
