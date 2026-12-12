// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Sport Running';

  @override
  String get tabHome => 'ホーム';

  @override
  String get tabRun => 'ランニング';

  @override
  String get tabHistory => '履歴';

  @override
  String get tabSettings => '設定';

  @override
  String get homeToday => '今日';

  @override
  String get homeReadyTitle => '走る準備はできましたか？';

  @override
  String get homeReadySubtitle => 'あなたの道のりを記録';

  @override
  String get homeStartRun => 'ランニング開始';

  @override
  String get homeRecentTitle => '最新のランニング';

  @override
  String get homeRecentEmptyTitle => 'まだランニングがありません';

  @override
  String get homeRecentEmptyBody => '最初のランニングを始めましょう。';

  @override
  String get comingSoonTitle => '近日公開';

  @override
  String get comingSoonBody => 'この機能は、このバージョンではまだ利用できません。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsLanguage => '言語';

  @override
  String get settingsUnits => '単位';

  @override
  String get settingsTheme => '外観';

  @override
  String get settingsReplayIntro => '紹介をもう一度見る';

  @override
  String settingsVersion(String version) {
    return 'バージョン $version';
  }

  @override
  String get themeSystem => 'システム設定に従う';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get languageSystem => '端末の言語';

  @override
  String get languageSearchHint => '言語を検索';

  @override
  String get languageNoResults => '一致する言語がありません';

  @override
  String get languageApply => '適用';

  @override
  String get unitsDistance => '距離';

  @override
  String get unitsWeight => '体重';

  @override
  String get unitsHeight => '身長';

  @override
  String get unitKm => 'キロメートル (km)';

  @override
  String get unitMi => 'マイル (mi)';

  @override
  String get unitKg => 'キログラム (kg)';

  @override
  String get unitLb => 'ポンド (lb)';

  @override
  String get unitCm => 'センチメートル (cm)';

  @override
  String get unitFtIn => 'フィートとインチ (ft, in)';

  @override
  String get unitsNote => '単位を変更しても、保存済みのデータは変わりません。';

  @override
  String get unitsSave => '変更を保存';

  @override
  String get onboardingNext => '続ける';

  @override
  String get onboardingSkip => 'スキップ';

  @override
  String get onboardingStart => 'はじめる';

  @override
  String get onboarding1Title => 'すべての動きを記録';

  @override
  String get onboarding1Body => 'ランニング、ウォーキング、サイクリングをワンタップで記録します。';

  @override
  String get onboarding2Title => 'データはあなたの手元に';

  @override
  String get onboarding2Body => 'アクティビティは端末に保存され、インターネットなしでも使えます。';

  @override
  String get onboarding3Title => '準備ができたらすぐに';

  @override
  String get onboarding3Body => 'アカウントは不要です。最初のアクティビティを始めましょう。';

  @override
  String homeDateHeading(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }
}
