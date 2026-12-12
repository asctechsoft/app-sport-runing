# Architecture Quality Gate

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.2** (V0.1 giữ nguyên mục 1–6; **R10 ở mục 7**) |
| Người đánh giá | AI (đề xuất). **Không có Human Approval nào được ghi nhận** cho kiến trúc này |
| Đối tượng | Toàn bộ `docs/architecture/` và `docs/decisions/` |
| Kết luận | **PASS WITH CONDITIONS – sẵn sàng làm tài liệu kiến trúc để Review; CHƯA sẵn sàng thực thi** |

## 1. Hai mức sẵn sàng (phân biệt)
| Mức | Kết luận | Nghĩa |
|---|---|---|
| **Sẵn sàng như thiết kế kiến trúc** | **Có điều kiện** | Đủ để PO/kiến trúc sư xem xét, phản biện, chốt các quyết định ở bảng D-A trong `architecture.md` |
| **Sẵn sàng thực thi (bắt đầu code)** | **Chưa** | Chưa có prototype, chưa đo GPS/nền/pin, nhiều quyết định Proposed, nhiều FR/BR/AC còn Pending/Proposed, chưa có xác minh pháp lý và giá bản đồ |

## 2. Đánh giá theo tiêu chí
| # | Tiêu chí | Đánh giá | Bằng chứng | Điều kiện/rủi ro còn lại |
|---|---|---|---|---|
| 1 | Đáp ứng Requirement Package | **Đạt có điều kiện** | Mọi phase và module được ánh xạ ở `architecture.md` mục 3; CR-01…04 phản ánh ở nguyên tắc P1–P7 | Chưa có ma trận truy vết FR → thành phần kiến trúc; chỉ ở mức giai đoạn/nhóm. Đề xuất bổ sung ở bước AI-Ready Specification |
| 2 | Core Tracking offline-first | **Đạt (thiết kế)** | P1, P2; ghi SQLite độc lập mạng/bản đồ; ADR-002 | Hiệu năng ghi lô, độ bền khi bị kill: **chưa đo** (S-01, S-06) |
| 3 | GPS và nền | **Chưa kiểm chứng** | Chỉ dựa tài liệu Android đã đọc; hai phương án (A/B) | **Không được coi là chạy được** cho tới khi S-01/S-02/S-06 đạt trên thiết bị thật; hành vi Force Stop và báo thức chưa xác nhận |
| 4 | Data model hỗ trợ roadmap | **Đạt có điều kiện** | Điểm thô đầy đủ cờ + UTC + mốc đơn điệu; `metrics_version`; GPX cần dữ liệu đã có (CR-02) | Nhịp tim/cadence chưa có nguồn; công thức tính lại cần kiểm thử |
| 5 | Bảo mật Firebase | **Đạt có điều kiện (thiết kế)** | Rules mặc định từ chối, Premium do máy chủ, App Check | Rules **chưa viết, chưa kiểm thử bằng Emulator**; moderation chưa quyết |
| 6 | Đồng bộ và phục hồi | **Đạt có điều kiện** | Outbox, idempotent, tombstone, quy tắc đăng nhập lần đầu | Đa thiết bị không cam kết; hành vi khi đăng xuất cần PO; chưa kiểm thử mạng chập chờn |
| 7 | Chi phí vận hành | **Đạt có điều kiện** | `cost-estimation.md` với giả định; chi phí chính là tải ảnh | Giả định DAU/MAU, sử dụng chưa có số liệu; đơn giá một số mục chưa gắn vị trí; Blaze bắt buộc từ GĐ3 |
| 8 | Khả năng kiểm thử | **Đạt (thiết kế)** | Domain thuần, ghi đè provider, tuyến mẫu, kế hoạch S-01…S-09 | Chưa có hạ tầng test thiết bị thật |
| 9 | Bảo mật/quyền riêng tư | **Đạt có điều kiện** | Phân loại dữ liệu, danh sách trắng analytics, lọc nhật ký, vùng riêng tư | **Không tuyên bố tuân thủ**; mục 9 của `security-privacy.md` cần xác minh pháp lý; Auto Backup chưa quyết |
| 10 | Rủi ro kỹ thuật | **Cao ở ghi nền** | Mục 3 dưới đây | Cần giảm bằng prototype trước cam kết GĐ1 |
| 11 | Khả năng bảo trì | **Đạt có điều kiện** | Feature-first, giao diện nền tảng, MapView trung lập | Phụ thuộc nhiều plugin; maplibre_gl, google_sign_in có thay đổi lớn phiên bản |
| 12 | Quyết định cần Human | **Có** | Bảng D-A1…D-A14 ở `architecture.md` mục 5 | Chưa có quyết định nào được xác nhận |

## 3. Rủi ro kỹ thuật chính
| Mã | Rủi ro | Mức | Giảm thiểu |
|---|---|---|---|
| RK-1 | Ghi GPS bị gián đoạn trên thiết bị tiết kiệm pin mạnh (một số hãng) | Cao | S-01; hướng dẫn người dùng; phương án B (Kotlin gốc); phục hồi |
| RK-2 | Hệ điều hành kết thúc tiến trình hoặc Force Stop | Cao | Lô ghi + heartbeat + phục hồi; **không hứa liên tục** |
| RK-3 | Sai số GPS gây quãng đường sai | Trung bình | Bộ lọc, giữ điểm thô, kiểm thử S-07 |
| RK-4 | Tiêu hao pin cao | Trung bình | Lấy mẫu thích ứng, đo S-02 |
| RK-5 | Điều khoản/giá bản đồ thay đổi hoặc không cho ngoại tuyến | Trung bình | MapView trung lập, dự phòng MapLibre |
| RK-6 | Chi phí đột biến (tải ảnh, truy vấn) | Trung bình | Thumbnail, ngân sách, Rules |
| RK-7 | Bị từ chối trên Play (dịch vụ foreground, vị trí, dữ liệu sức khỏe, xóa tài khoản) | Trung bình | Khai báo đúng; xác minh chính sách khi nộp |
| RK-8 | Phụ thuộc plugin chưa 1.0 hoặc thay đổi lớn | Trung bình | Cố định phiên bản; đóng gói sau giao diện |
| RK-9 | Dữ liệu vị trí/sức khỏe bị lộ qua nhật ký, analytics, sao lưu | Cao nếu sai | `security-privacy.md` mục 5–7 |
| RK-10 | `google-services.json` bị đưa vào Git | Trung bình | Chưa có `.gitignore`; đề xuất mục 7 |
| RK-11 | Giới hạn Health Connect khác dự kiến | Thấp–trung bình | S-05 |

## 4. Điều kiện trước khi bắt đầu thực thi (execution-ready)
1. PO xác nhận hoặc điều chỉnh bảng D-A1…D-A14.
2. Spike S-01, S-02, S-06 (ghi nền, pin, phục hồi) đạt tiêu chí đã thống nhất; cập nhật ADR-008/009.
3. Xác minh giá/điều khoản bản đồ (SKU, caching) và quyết nhà cung cấp.
4. Xác nhận vị trí Firestore/Storage; chấp nhận Blaze và ngân sách.
5. Xác minh pháp lý (mục 9 `security-privacy.md`) trước khi thu thập dữ liệu thật.
6. Các FR/BR/AC/NFR Pending/Proposed liên quan GĐ1 được Human quyết (Requirement Gate V0.3 mục 9.3).
7. Tạo `.gitignore` và quy trình cấu hình môi trường (D-A12) trước commit mã nguồn đầu tiên.
8. UI: giải quyết các gap P0 GĐ1 còn mở (Design Quality Gate V0.2).

## 5. Việc kiểm chứng chưa làm (nêu rõ)
Không chạy prototype; không `flutter pub get`; không đọc `google-services.json`; không truy cập Firebase Console; không đo hiệu năng/pin; không kiểm thử Security Rules; không xác minh điều khoản Google Maps về caching/ngoại tuyến (trang không đọc được); không xác minh chính sách Play bằng trang chính thức ngoài những gì ghi trong tài liệu; giá chỉ là con số đã đọc.

## 6. Kết quả
**PASS WITH CONDITIONS** (đề xuất AI). Dừng tại **Architecture Review**; **không** chuyển sang AI-Ready Specification hay Harness Engineering khi chưa có xác nhận của PO.

---
*Hết Architecture Quality Gate V0.1.*

## 7. Cập nhật V0.2 – R10: Approved Architecture Direction vs Implementation Readiness
| Khía cạnh | Trạng thái |
|---|---|
| **Approved Architecture Direction** | PO chấp nhận định hướng ở `architecture.md` mục 5A (Flutter/Dart, Android First, feature-first, Riverpod, go_router, Drift, Repository, offline-first, Google Maps qua abstraction, không bản đồ ngoại tuyến GĐ1, Firebase theo danh sách R10). Các ADR 004–007 Accepted; ADR 008, 010, 011, 013, 014, 018 là **Accepted Direction** còn điều kiện |
| **Implementation Readiness** | **Chưa sẵn sàng cho phần GPS nền và khôi phục phiên**: **S-01, S-02, S-06 bắt buộc** trước triển khai chính thức. Các phần khác xem `docs/specs/implementation-readiness.md` |
| Quyết định chưa đóng | D-A8 (region: ưu tiên Singapore, chưa chốt; ảnh hưởng chi phí), D-A9 (xử lý bài đăng khi xóa: chi tiết chưa chốt), D-A12 (mô hình nhiều project/flavor), D-A13 (khoảng giá trị, công thức) |
| Hành động bị cấm tiếp tục | Không kích hoạt billing/Blaze, không tạo hoặc đổi region Firebase, không tạo project |
Kết quả: **PASS WITH CONDITIONS** (đề xuất AI; không đổi). Không ghi nhận Human Approval cho Gate cuối cùng.
