# Technology Constraints – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.2** (2026-12-11; thêm R10 ở mục 5) |
| Nguồn | Quyết định Human **R9** (Technology Direction) |
| Trạng thái | Các ràng buộc dưới đây là **quyết định của Product Owner** (Accepted). Mọi lựa chọn khác là **Proposed** trong ADR |

## 1. Ràng buộc đã được Product Owner xác nhận
| # | Ràng buộc | Ghi chú |
|---|---|---|
| TC-1 | **Flutter** cho ứng dụng | Phiên bản SDK cài trên máy hiện tại: Flutter 3.50.0 (stable), Dart 3.14.0 |
| TC-2 | **Android First**; **iOS thuộc Future Roadmap** | Không thiết kế riêng cho iOS ở giai đoạn này; kiến trúc không được khóa cứng vào Android khi không cần |
| TC-3 | **Firebase Authentication** | Chỉ dùng từ giai đoạn Account & Cloud; không bắt buộc đăng nhập để ghi hoạt động (CR-04) |
| TC-4 | **Cloud Firestore** | Replica đồng bộ và dữ liệu cộng đồng; nguồn dữ liệu chính của hoạt động nằm ở thiết bị (offline-first) |
| TC-5 | **Offline-first Architecture** | Ghi, lưu, xem, sửa, xóa hoạt động không cần Internet |
| TC-6 | **9 ngôn ngữ** và **Light/Dark/System** | Đã có trong yêu cầu |

## 2. Dịch vụ cần đánh giá (chưa là ràng buộc)
Cloud Storage, FCM, Analytics, Crashlytics, Performance Monitoring, Remote Config, App Check, Cloud Functions, App Distribution, Google Play Billing, AdMob. Đánh giá và đề xuất theo giai đoạn ở `docs/architecture/firebase-architecture.md` và ADR-013. **Không tích hợp tất cả**.

## 3. Hạn chế thực thi (từ chỉ thị R9)
- Không tạo Firebase Project, không deploy, không bật dịch vụ trả phí, không thay đổi Firebase Console.
- Không xóa, sửa, công khai nội dung `google-services.json`; không tự đưa vào Git. Chỉ kiểm tra sự tồn tại: tệp có ở thư mục gốc dự án (2.515 byte); **chưa có `.gitignore`**, tệp **chưa được Git bỏ qua**, hiện hiển thị là tệp chưa theo dõi. Đề xuất cách quản lý ở `docs/architecture/security-privacy.md` mục 7.
- Chưa tạo source code, chưa `flutter create`, chưa cài package, chưa commit hoặc push.

## 4. Điều Product Owner chưa xác nhận
Mọi thư viện, mẫu kiến trúc, nhà cung cấp bản đồ, vị trí Firestore, thời điểm nâng lên gói Blaze đều ở trạng thái **Proposed**.

## 5. Bổ sung R10
Chấp nhận thêm: Dart, feature-first, Riverpod, go_router, Drift/SQLite, Repository Pattern, Google Maps qua abstraction (không bản đồ ngoại tuyến GĐ1), Firebase Storage, Cloud Functions (nghiệp vụ cần backend tin cậy), App Check, Analytics có đồng ý, Crashlytics, FCM khi cần, App Distribution, AdMob và Play Billing (GĐ5); minSdk 28, targetSdk 36 (kiểm tra lại khi phát hành); hoạt động riêng tư mặc định; đăng xuất không xóa dữ liệu local nhưng cách ly theo tài khoản. Hoãn Performance Monitoring. Blaze: định hướng từ GĐ3, **chưa kích hoạt billing**. Region: ưu tiên Singapore, **không tự tạo hoặc đổi**. Chi tiết ở `docs/architecture/architecture.md` mục 5A.
