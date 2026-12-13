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

  @override
  String get runTitle => 'アクティビティを開始';

  @override
  String get typeRun => 'ランニング';

  @override
  String get typeWalk => 'ウォーキング';

  @override
  String get typeCycle => 'サイクリング';

  @override
  String get envOutdoor => '屋外';

  @override
  String get envIndoor => '屋内';

  @override
  String get envOutdoorHint => 'GPSで距離を測定します。';

  @override
  String get envIndoorHint => 'GPSなし。時間のみ記録し、距離は -- と表示されます。';

  @override
  String get permLocationTitle => '位置情報へのアクセスが必要です';

  @override
  String get permLocationBody =>
      '距離を測定するため、アプリの使用中に位置情報を使用します。データは端末内にのみ保存されます。';

  @override
  String get permAllow => '位置情報を許可';

  @override
  String get permDeniedBody => '位置情報がオフです。オフのままでは屋外の距離を測定できません。';

  @override
  String get permBlockedBody => '位置情報が完全に拒否されています。システム設定でオンにしてください。';

  @override
  String get permOpenSettings => '設定を開く';

  @override
  String get gpsUnavailableBody => 'このバージョンではGPS記録はまだ利用できません。屋内モードは利用できます。';

  @override
  String get simulatedBanner => 'シミュレーションデータ – 履歴には保存されません';

  @override
  String get startActivity => '開始';

  @override
  String get liveTime => '時間';

  @override
  String get liveDistance => '距離';

  @override
  String get livePace => 'ペース';

  @override
  String get liveSpeed => '速度';

  @override
  String get statusRecording => '記録中';

  @override
  String get statusPaused => '一時停止中';

  @override
  String get actionPause => '一時停止';

  @override
  String get actionResume => '再開';

  @override
  String get actionFinish => '終了';

  @override
  String get actionDiscard => '破棄';

  @override
  String get gapNotice => 'GPS信号が一時的に途切れました。時間は進み続け、欠けた部分は推定されません。';

  @override
  String get discardDialogTitle => 'このアクティビティを破棄しますか？';

  @override
  String get discardDialogBody => '何も保存されません。';

  @override
  String get keepGoing => '続ける';

  @override
  String get resultTitle => 'アクティビティの概要';

  @override
  String get shortWarningTitle => 'とても短いアクティビティ';

  @override
  String get shortWarningBody => 'このアクティビティは1分未満、または屋外で100 m未満です。保存することもできます。';

  @override
  String get saveActivity => '保存';

  @override
  String get saveNameHint => '名前（任意）';

  @override
  String get saveFailedTitle => '保存できませんでした';

  @override
  String get saveFailedBody => 'アクティビティは残っています。もう一度お試しください。';

  @override
  String get retry => '再試行';

  @override
  String get savedSimulated => 'シミュレーションのアクティビティ – 履歴には保存されません。';

  @override
  String get savedDone => 'アクティビティを保存しました';

  @override
  String get done => '完了';

  @override
  String get totalTime => '合計時間';

  @override
  String get movingTime => '移動時間';

  @override
  String get pausedTime => '一時停止時間';

  @override
  String get historyEmptyTitle => 'まだアクティビティがありません';

  @override
  String get historyEmptyBody => '完了したアクティビティはここに表示されます。';

  @override
  String get historyLoadError => '履歴を読み込めませんでした';

  @override
  String get loadMore => 'さらに読み込む';

  @override
  String get statsCountLabel => 'アクティビティ';

  @override
  String get statsDistanceLabel => '距離';

  @override
  String get statsTimeLabel => '移動時間';

  @override
  String get detailTitle => 'アクティビティの詳細';

  @override
  String get editDetails => '名前とメモを編集';

  @override
  String get fieldName => '名前';

  @override
  String get fieldNote => 'メモ';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get deleteActivity => '削除';

  @override
  String get deleteTitle => 'このアクティビティを削除しますか？';

  @override
  String get deleteBody => 'アクティビティとそのルートを完全に削除します。元に戻せません。';

  @override
  String get homeRecentOpen => '詳細を見る';

  @override
  String get mapSimulatedLabel => 'ルートのプレビュー（オフライン）';

  @override
  String get noRoutePoints => 'ルートは記録されていません';

  @override
  String get onboardingVideoFallback => '動画を再生できません';

  @override
  String get countdownGetReady => '準備して';

  @override
  String get settingsPrivacy => 'プライバシー';

  @override
  String get privacyLocalOnly => 'アクティビティ、ルート、設定はこの端末にのみ保存されます。';

  @override
  String get privacyPrivateDefault => 'アクティビティは初期設定で非公開です。何も共有されません。';

  @override
  String get privacyNoAnalytics =>
      'このバージョンには分析機能がなく、アクティビティ、ルート、個人情報をアップロードしません。Googleマップを有効にすると、Googleから地図タイルを読み込みます。';

  @override
  String get privacyMoreLater => 'その他のプライバシー設定は今後のバージョンで追加されます。';

  @override
  String get settingsPersonal => '個人情報';

  @override
  String get personalIntro =>
      '任意です。今後の推定にのみ使用し、この端末内に保存されます。スキップして後からいつでも追加できます。';

  @override
  String get personalWeight => '体重';

  @override
  String get personalHeight => '身長';

  @override
  String get personalFeet => 'フィート';

  @override
  String get personalInches => 'インチ';

  @override
  String personalRangeHint(String min, String max, String unit) {
    return '入力可能: $min～$max $unit';
  }

  @override
  String get personalOutOfRange => 'この値は許容範囲外です。';

  @override
  String get personalHeightUnusual => 'この身長は珍しい値です。ご確認ください。保存することもできます。';

  @override
  String get personalSaved => '保存しました';

  @override
  String get settingsDeleteData => 'すべてのデータを削除';

  @override
  String get deleteDataIntro =>
      '保存したすべてのアクティビティとルート、個人情報、設定をこの端末から完全に削除します。元に戻せません。';

  @override
  String get deleteDataButton => 'すべて削除';

  @override
  String get deleteDataConfirmTitle => 'すべてのデータを削除しますか？';

  @override
  String get deleteDataConfirmBody => 'この端末のすべてが消去され、アプリは初回起動の状態に戻ります。';

  @override
  String get deleteDataBusy => '先に現在のアクティビティを終了または破棄してください。';

  @override
  String get deleteDataFailed => '削除できませんでした。変更はありません。もう一度お試しください。';
}
