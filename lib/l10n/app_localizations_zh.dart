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
}

/// The translations for Chinese, using the Han script (`zh_Hans`).
class AppLocalizationsZhHans extends AppLocalizationsZh {
  AppLocalizationsZhHans() : super('zh_Hans');
}
