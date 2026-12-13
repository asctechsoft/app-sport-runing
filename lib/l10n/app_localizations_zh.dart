// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Sport Running';

  @override
  String get tabHome => '首页';

  @override
  String get tabRun => '跑步';

  @override
  String get tabHistory => '历史';

  @override
  String get tabSettings => '设置';

  @override
  String get homeToday => '今天';

  @override
  String get homeReadyTitle => '准备好跑步了吗？';

  @override
  String get homeReadySubtitle => '记录你的旅程';

  @override
  String get homeStartRun => '开始跑步';

  @override
  String get homeRecentTitle => '最近一次跑步';

  @override
  String get homeRecentEmptyTitle => '还没有跑步记录';

  @override
  String get homeRecentEmptyBody => '开始你的第一次跑步。';

  @override
  String get comingSoonTitle => '即将推出';

  @override
  String get comingSoonBody => '此版本暂未提供该功能。';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsLanguage => '语言';

  @override
  String get settingsUnits => '单位';

  @override
  String get settingsTheme => '外观';

  @override
  String get settingsReplayIntro => '重新查看介绍';

  @override
  String settingsVersion(String version) {
    return '版本 $version';
  }

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get languageSystem => '设备语言';

  @override
  String get languageSearchHint => '搜索语言';

  @override
  String get languageNoResults => '没有匹配的语言';

  @override
  String get languageApply => '应用';

  @override
  String get unitsDistance => '距离';

  @override
  String get unitsWeight => '体重';

  @override
  String get unitsHeight => '身高';

  @override
  String get unitKm => '公里 (km)';

  @override
  String get unitMi => '英里 (mi)';

  @override
  String get unitKg => '千克 (kg)';

  @override
  String get unitLb => '磅 (lb)';

  @override
  String get unitCm => '厘米 (cm)';

  @override
  String get unitFtIn => '英尺和英寸 (ft, in)';

  @override
  String get unitsNote => '更改单位不会改变已保存的数据。';

  @override
  String get unitsSave => '保存更改';

  @override
  String get onboardingNext => '继续';

  @override
  String get onboardingSkip => '跳过';

  @override
  String get onboardingStart => '开始使用';

  @override
  String get onboarding1Title => '记录每一次运动';

  @override
  String get onboarding1Body => '一键记录跑步、步行和骑行。';

  @override
  String get onboarding2Title => '你的数据由你掌控';

  @override
  String get onboarding2Body => '活动保存在你的设备上，无需联网也能使用。';

  @override
  String get onboarding3Title => '准备好就出发';

  @override
  String get onboarding3Body => '无需账号，立即开始你的第一次活动。';

  @override
  String homeDateHeading(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String get runTitle => '开始活动';

  @override
  String get typeRun => '跑步';

  @override
  String get typeWalk => '步行';

  @override
  String get typeCycle => '骑行';

  @override
  String get envOutdoor => '室外';

  @override
  String get envIndoor => '室内';

  @override
  String get envOutdoorHint => '使用 GPS 测量距离。';

  @override
  String get envIndoorHint => '不使用 GPS。仅记录时间，距离显示为 --。';

  @override
  String get permLocationTitle => '需要位置权限';

  @override
  String get permLocationBody =>
      '应用打开时，Sport Running 会使用你的位置来测量距离。数据仅保存在你的设备上。';

  @override
  String get permAllow => '允许位置';

  @override
  String get permDeniedBody => '位置权限已关闭。没有它就无法测量室外距离。';

  @override
  String get permBlockedBody => '位置权限已被永久拒绝。请在系统设置中开启。';

  @override
  String get permOpenSettings => '打开设置';

  @override
  String get gpsUnavailableBody => '此版本暂不支持 GPS 记录。室内模式可用。';

  @override
  String get simulatedBanner => '模拟数据 – 不会保存到历史记录';

  @override
  String get startActivity => '开始';

  @override
  String get liveTime => '时间';

  @override
  String get liveDistance => '距离';

  @override
  String get livePace => '配速';

  @override
  String get liveSpeed => '速度';

  @override
  String get statusRecording => '记录中';

  @override
  String get statusPaused => '已暂停';

  @override
  String get actionPause => '暂停';

  @override
  String get actionResume => '继续';

  @override
  String get actionFinish => '结束';

  @override
  String get actionDiscard => '放弃';

  @override
  String get gapNotice => 'GPS 信号曾短暂丢失。计时继续，缺失部分不会被估算。';

  @override
  String get discardDialogTitle => '放弃此活动？';

  @override
  String get discardDialogBody => '不会保存任何内容。';

  @override
  String get keepGoing => '继续';

  @override
  String get resultTitle => '活动摘要';

  @override
  String get shortWarningTitle => '活动时间很短';

  @override
  String get shortWarningBody => '此活动不足 1 分钟，或室外不足 100 米。你仍可保存。';

  @override
  String get saveActivity => '保存';

  @override
  String get saveNameHint => '名称（可选）';

  @override
  String get saveFailedTitle => '无法保存';

  @override
  String get saveFailedBody => '你的活动仍在，请重试。';

  @override
  String get retry => '重试';

  @override
  String get savedSimulated => '模拟活动 – 未保存到历史记录。';

  @override
  String get savedDone => '活动已保存';

  @override
  String get done => '完成';

  @override
  String get totalTime => '总时间';

  @override
  String get movingTime => '运动时间';

  @override
  String get pausedTime => '暂停时间';

  @override
  String get historyEmptyTitle => '还没有活动';

  @override
  String get historyEmptyBody => '已完成的活动会显示在这里。';

  @override
  String get historyLoadError => '无法加载历史记录';

  @override
  String get loadMore => '加载更多';

  @override
  String get statsCountLabel => '活动';

  @override
  String get statsDistanceLabel => '距离';

  @override
  String get statsTimeLabel => '运动时间';

  @override
  String get detailTitle => '活动详情';

  @override
  String get editDetails => '编辑名称和备注';

  @override
  String get fieldName => '名称';

  @override
  String get fieldNote => '备注';

  @override
  String get actionCancel => '取消';

  @override
  String get deleteActivity => '删除';

  @override
  String get deleteTitle => '删除此活动？';

  @override
  String get deleteBody => '这将永久删除该活动及其路线，且无法撤销。';

  @override
  String get homeRecentOpen => '查看详情';

  @override
  String get mapSimulatedLabel => '路线预览（离线）';

  @override
  String get noRoutePoints => '没有记录路线';

  @override
  String get onboardingVideoFallback => '视频不可用';

  @override
  String get countdownGetReady => '准备';

  @override
  String get settingsPrivacy => '隐私';

  @override
  String get privacyLocalOnly => '你的活动、路线和设置仅保存在此设备上。';

  @override
  String get privacyPrivateDefault => '活动默认为私密。不会分享任何内容。';

  @override
  String get privacyNoAnalytics =>
      '此版本没有分析功能，也不会上传你的活动、路线或个人信息。如果开启 Google 地图，将从 Google 加载地图图块。';

  @override
  String get privacyMoreLater => '更多隐私选项将在后续版本中添加。';

  @override
  String get settingsPersonal => '个人信息';

  @override
  String get personalIntro => '可选。仅用于日后估算数值，并保存在此设备上。你可以跳过，之后随时补充。';

  @override
  String get personalWeight => '体重';

  @override
  String get personalHeight => '身高';

  @override
  String get personalFeet => '英尺';

  @override
  String get personalInches => '英寸';

  @override
  String personalRangeHint(String min, String max, String unit) {
    return '允许范围：$min–$max $unit';
  }

  @override
  String get personalOutOfRange => '该数值超出允许范围。';

  @override
  String get personalHeightUnusual => '该身高不常见，请核对；你仍可保存。';

  @override
  String get personalSaved => '已保存';

  @override
  String get settingsDeleteData => '删除我的所有数据';

  @override
  String get deleteDataIntro => '这将从此设备上永久删除所有已保存的活动和路线、你的个人信息和设置，且无法撤销。';

  @override
  String get deleteDataButton => '全部删除';

  @override
  String get deleteDataConfirmTitle => '删除所有数据？';

  @override
  String get deleteDataConfirmBody => '此设备上的所有内容都将被清除，应用将恢复到首次启动状态。';

  @override
  String get deleteDataBusy => '请先结束或放弃当前活动。';

  @override
  String get deleteDataFailed => '无法删除，未做任何更改。请重试。';
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');
}
