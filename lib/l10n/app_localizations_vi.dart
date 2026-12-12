// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'Sport Running';

  @override
  String get tabHome => 'Trang chủ';

  @override
  String get tabRun => 'Chạy';

  @override
  String get tabHistory => 'Lịch sử';

  @override
  String get tabSettings => 'Cài đặt';

  @override
  String get homeToday => 'Hôm nay';

  @override
  String get homeReadyTitle => 'Sẵn sàng chạy bộ?';

  @override
  String get homeReadySubtitle => 'Ghi lại hành trình của bạn';

  @override
  String get homeStartRun => 'Bắt đầu chạy';

  @override
  String get homeRecentTitle => 'Buổi chạy gần nhất';

  @override
  String get homeRecentEmptyTitle => 'Chưa có buổi chạy nào';

  @override
  String get homeRecentEmptyBody => 'Bắt đầu buổi chạy đầu tiên của bạn.';

  @override
  String get comingSoonTitle => 'Sắp ra mắt';

  @override
  String get comingSoonBody => 'Tính năng này chưa có trong bản này.';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsLanguage => 'Ngôn ngữ';

  @override
  String get settingsUnits => 'Đơn vị đo';

  @override
  String get settingsTheme => 'Giao diện';

  @override
  String get settingsReplayIntro => 'Xem lại giới thiệu';

  @override
  String settingsVersion(String version) {
    return 'Phiên bản $version';
  }

  @override
  String get themeSystem => 'Theo hệ thống';

  @override
  String get themeLight => 'Sáng';

  @override
  String get themeDark => 'Tối';

  @override
  String get languageSystem => 'Theo thiết bị';

  @override
  String get languageSearchHint => 'Tìm ngôn ngữ';

  @override
  String get languageNoResults => 'Không có ngôn ngữ phù hợp';

  @override
  String get languageApply => 'Áp dụng';

  @override
  String get unitsDistance => 'Quãng đường';

  @override
  String get unitsWeight => 'Cân nặng';

  @override
  String get unitsHeight => 'Chiều cao';

  @override
  String get unitKm => 'Ki-lô-mét (km)';

  @override
  String get unitMi => 'Dặm (mi)';

  @override
  String get unitKg => 'Ki-lô-gam (kg)';

  @override
  String get unitLb => 'Pound (lb)';

  @override
  String get unitCm => 'Xen-ti-mét (cm)';

  @override
  String get unitFtIn => 'Feet và inch (ft, in)';

  @override
  String get unitsNote => 'Thay đổi đơn vị không làm thay đổi dữ liệu đã lưu.';

  @override
  String get unitsSave => 'Lưu thay đổi';

  @override
  String get onboardingNext => 'Tiếp tục';

  @override
  String get onboardingSkip => 'Bỏ qua';

  @override
  String get onboardingStart => 'Bắt đầu';

  @override
  String get onboarding1Title => 'Ghi lại mọi chuyển động';

  @override
  String get onboarding1Body =>
      'Ghi chạy bộ, đi bộ và đạp xe chỉ với một chạm.';

  @override
  String get onboarding2Title => 'Dữ liệu luôn ở bên bạn';

  @override
  String get onboarding2Body =>
      'Hoạt động được lưu trên thiết bị và dùng được khi không có Internet.';

  @override
  String get onboarding3Title => 'Sẵn sàng khi bạn sẵn sàng';

  @override
  String get onboarding3Body =>
      'Không cần tài khoản. Bắt đầu hoạt động đầu tiên ngay.';

  @override
  String homeDateHeading(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }
}
