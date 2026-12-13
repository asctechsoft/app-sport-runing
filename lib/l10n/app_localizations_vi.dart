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

  @override
  String get runTitle => 'Bắt đầu hoạt động';

  @override
  String get typeRun => 'Chạy bộ';

  @override
  String get typeWalk => 'Đi bộ';

  @override
  String get typeCycle => 'Đạp xe';

  @override
  String get envOutdoor => 'Ngoài trời';

  @override
  String get envIndoor => 'Trong nhà';

  @override
  String get envOutdoorHint => 'Dùng GPS để đo quãng đường.';

  @override
  String get envIndoorHint =>
      'Không dùng GPS. Chỉ ghi thời gian; quãng đường hiển thị --.';

  @override
  String get permLocationTitle => 'Cần quyền vị trí';

  @override
  String get permLocationBody =>
      'Sport Running dùng vị trí của bạn khi ứng dụng đang mở để đo quãng đường. Dữ liệu chỉ lưu trên thiết bị.';

  @override
  String get permAllow => 'Cho phép vị trí';

  @override
  String get permDeniedBody =>
      'Quyền vị trí đang tắt. Không có quyền này thì không đo được quãng đường ngoài trời.';

  @override
  String get permBlockedBody =>
      'Quyền vị trí đã bị từ chối vĩnh viễn. Hãy bật trong cài đặt hệ thống.';

  @override
  String get permOpenSettings => 'Mở cài đặt';

  @override
  String get gpsUnavailableBody =>
      'Bản này chưa hỗ trợ ghi GPS. Chế độ Trong nhà vẫn dùng được.';

  @override
  String get simulatedBanner => 'DỮ LIỆU GIẢ LẬP – không lưu vào lịch sử';

  @override
  String get startActivity => 'Bắt đầu';

  @override
  String get liveTime => 'Thời gian';

  @override
  String get liveDistance => 'Quãng đường';

  @override
  String get livePace => 'Pace';

  @override
  String get liveSpeed => 'Tốc độ';

  @override
  String get statusRecording => 'Đang ghi';

  @override
  String get statusPaused => 'Đã tạm dừng';

  @override
  String get actionPause => 'Tạm dừng';

  @override
  String get actionResume => 'Tiếp tục';

  @override
  String get actionFinish => 'Kết thúc';

  @override
  String get actionDiscard => 'Hủy bỏ';

  @override
  String get gapNotice =>
      'Tín hiệu GPS bị mất một lúc. Thời gian vẫn chạy; đoạn thiếu không được ước tính.';

  @override
  String get discardDialogTitle => 'Hủy hoạt động này?';

  @override
  String get discardDialogBody => 'Sẽ không có gì được lưu.';

  @override
  String get keepGoing => 'Tiếp tục ghi';

  @override
  String get resultTitle => 'Tóm tắt hoạt động';

  @override
  String get shortWarningTitle => 'Hoạt động rất ngắn';

  @override
  String get shortWarningBody =>
      'Hoạt động này dưới 1 phút hoặc, ngoài trời, dưới 100 m. Bạn vẫn có thể lưu.';

  @override
  String get saveActivity => 'Lưu';

  @override
  String get saveNameHint => 'Tên (không bắt buộc)';

  @override
  String get saveFailedTitle => 'Không lưu được';

  @override
  String get saveFailedBody => 'Hoạt động của bạn vẫn còn đây. Hãy thử lại.';

  @override
  String get retry => 'Thử lại';

  @override
  String get savedSimulated => 'Hoạt động giả lập – không lưu vào lịch sử.';

  @override
  String get savedDone => 'Đã lưu hoạt động';

  @override
  String get done => 'Xong';

  @override
  String get totalTime => 'Tổng thời gian';

  @override
  String get movingTime => 'Thời gian vận động';

  @override
  String get pausedTime => 'Thời gian tạm dừng';

  @override
  String get historyEmptyTitle => 'Chưa có hoạt động nào';

  @override
  String get historyEmptyBody =>
      'Các hoạt động đã hoàn thành sẽ hiển thị ở đây.';

  @override
  String get historyLoadError => 'Không tải được lịch sử';

  @override
  String get loadMore => 'Tải thêm';

  @override
  String get statsCountLabel => 'Hoạt động';

  @override
  String get statsDistanceLabel => 'Quãng đường';

  @override
  String get statsTimeLabel => 'Thời gian vận động';

  @override
  String get detailTitle => 'Chi tiết hoạt động';

  @override
  String get editDetails => 'Sửa tên và ghi chú';

  @override
  String get fieldName => 'Tên';

  @override
  String get fieldNote => 'Ghi chú';

  @override
  String get actionCancel => 'Hủy';

  @override
  String get deleteActivity => 'Xóa';

  @override
  String get deleteTitle => 'Xóa hoạt động này?';

  @override
  String get deleteBody =>
      'Thao tác này xóa vĩnh viễn hoạt động và lộ trình của nó. Không thể hoàn tác.';

  @override
  String get homeRecentOpen => 'Xem chi tiết';

  @override
  String get mapSimulatedLabel => 'Xem trước lộ trình (ngoại tuyến)';

  @override
  String get noRoutePoints => 'Không có lộ trình được ghi';

  @override
  String get onboardingVideoFallback => 'Không phát được video';

  @override
  String get countdownGetReady => 'Chuẩn bị';

  @override
  String get settingsPrivacy => 'Quyền riêng tư';

  @override
  String get privacyLocalOnly =>
      'Hoạt động, lộ trình và cài đặt của bạn chỉ được lưu trên thiết bị này.';

  @override
  String get privacyPrivateDefault =>
      'Hoạt động mặc định ở chế độ riêng tư. Không có gì được chia sẻ.';

  @override
  String get privacyNoAnalytics =>
      'Phiên bản này không có phân tích dữ liệu và không tải hoạt động, lộ trình hay thông tin cá nhân của bạn lên. Nếu bật bản đồ Google, ứng dụng sẽ tải ô bản đồ từ Google.';

  @override
  String get privacyMoreLater =>
      'Các tùy chọn quyền riêng tư khác sẽ được bổ sung ở phiên bản sau.';

  @override
  String get settingsPersonal => 'Thông tin cá nhân';

  @override
  String get personalIntro =>
      'Không bắt buộc. Chỉ dùng để ước tính chỉ số sau này và được lưu trên thiết bị. Bạn có thể bỏ qua và bổ sung bất cứ lúc nào.';

  @override
  String get personalWeight => 'Cân nặng';

  @override
  String get personalHeight => 'Chiều cao';

  @override
  String get personalFeet => 'Feet';

  @override
  String get personalInches => 'Inch';

  @override
  String personalRangeHint(String min, String max, String unit) {
    return 'Cho phép: $min–$max $unit';
  }

  @override
  String get personalOutOfRange => 'Giá trị này nằm ngoài khoảng cho phép.';

  @override
  String get personalHeightUnusual =>
      'Chiều cao này khác thường. Hãy kiểm tra lại; bạn vẫn có thể lưu.';

  @override
  String get personalSaved => 'Đã lưu';

  @override
  String get settingsDeleteData => 'Xóa toàn bộ dữ liệu của tôi';

  @override
  String get deleteDataIntro =>
      'Thao tác này xóa vĩnh viễn mọi hoạt động và lộ trình đã lưu, thông tin cá nhân và cài đặt khỏi thiết bị này. Không thể hoàn tác.';

  @override
  String get deleteDataButton => 'Xóa tất cả';

  @override
  String get deleteDataConfirmTitle => 'Xóa toàn bộ dữ liệu?';

  @override
  String get deleteDataConfirmBody =>
      'Mọi thứ trên thiết bị này sẽ bị xóa và ứng dụng trở về trạng thái ban đầu.';

  @override
  String get deleteDataBusy =>
      'Hãy kết thúc hoặc hủy hoạt động hiện tại trước.';

  @override
  String get deleteDataFailed =>
      'Không xóa được. Chưa có gì bị thay đổi. Vui lòng thử lại.';
}
