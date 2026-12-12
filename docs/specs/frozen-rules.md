# Frozen Rules

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** (2026-12-11) |
| Định nghĩa | **Frozen** = đã được Human (PO) xác nhận. Tài liệu này **chỉ liên kết** về nguồn, **không** là bộ quy tắc độc lập. Nội dung đầy đủ nằm ở tài liệu nguồn; nếu khác, **nguồn thắng** |
| Không bao gồm | Mọi mục **Proposed** hoặc **Pending** (xem `spec-index.md` mục 6) |

## 1. Business Rules Approved (nguồn: `docs/business-rules/business-rules.md`)

| ID | Tóm tắt (cắt ngắn) |
|---|---|
| BR-AD-02 | Premium và trải nghiệm miễn phí 1 tháng không thấy quảng cáo. |
| BR-AL-05 | Khi app bị dừng bất thường, hỗ trợ khôi phục từ dữ liệu đã lưu trong giới hạn của hệ điều hành; ngườ |
| BR-AL-07 | Hoạt động dưới 60 giây, hoặc Ngoài trời đo được dưới 100 m, có cảnh báo; người dùng vẫn có thể quyết |
| BR-AL-08 | Người dùng có thể hủy buổi tập sau khi xác nhận; sau hủy không lưu dữ liệu. |
| BR-AL-09 | Hoạt động mặc định riêng tư từ GĐ1. |
| BR-AL-10 | Tự động tạm dừng mặc định tắt. |
| BR-AL-11 | Ghi nhận hoạt động không yêu cầu đăng nhập. |
| BR-AS-01 | Đăng nhập là tùy chọn; không bắt buộc để dùng chức năng cá nhân. |
| BR-AS-04 | Hoạt động vẫn mặc định riêng tư sau khi đăng nhập hoặc đồng bộ. |
| BR-AS-05 | Thông tin cá nhân được thiết lập hoặc chỉnh sửa mà không cần đăng nhập. |
| BR-CAL-01 | Calo luôn là ước tính và được gắn nhãn 'ước tính'. |
| BR-CAL-02 | Calo áp dụng cho chạy bộ, đi bộ, đạp xe. |
| BR-CAL-03 | Khi thiếu thông tin cá nhân cần cho calo: hiển thị '--' và nhắc bổ sung; không dùng giá trị mặc định |
| BR-CM-01 | Chia sẻ lên cộng đồng do người dùng chủ động; không tự động chia sẻ. |
| BR-CM-02 | Chia sẻ chỉ trong ứng dụng; chia sẻ ra mạng xã hội hoặc ứng dụng ngoài thuộc Future Roadmap. |
| BR-CM-06 | Báo cáo nội dung vi phạm chuyển tới quản trị viên. |
| BR-DM-01 | Quãng đường Ngoài trời tính từ lộ trình GPS hợp lệ. |
| BR-DM-02 | Phân biệt tổng thời gian buổi tập, thời gian vận động và thời gian tạm dừng; thời gian tạm dừng khôn |
| BR-DM-03 | Chạy bộ và đi bộ ưu tiên pace; đạp xe ưu tiên tốc độ. |
| BR-DM-05 | Số liệu hiển thị theo đơn vị người dùng chọn; đổi đơn vị không làm thay đổi dữ liệu gốc. |
| BR-FP-01 | Build nội bộ GĐ1–4 mở các tính năng đã triển khai; chưa tích hợp Ads và thanh toán Premium. |
| BR-FP-02 | Từ GĐ5: Free có quảng cáo; Premium không quảng cáo. |
| BR-FP-04 | Giá tháng 39.000đ; giá năm tham chiếu 327.600đ (giảm 30%); giá thực tế theo thị trường. |
| BR-FP-05 | Premium gồm: không quảng cáo, phân tích pace chi tiết, so sánh buổi, xu hướng dài hạn, báo cáo nâng  |
| BR-GM-02 | Khi mất hoặc yếu GPS: giữ thời gian hoạt động, đánh dấu đoạn thiếu dữ liệu, không tự nội suy tuyến đ |
| BR-GM-04 | Đoạn thiếu dữ liệu không cộng quãng đường. |
| BR-GM-05 | Bản đồ nền cần mạng; thiếu mạng vẫn ghi và lưu hoạt động; bản đồ nền có thể không hiển thị. |
| BR-GM-06 | Khi chia sẻ, người dùng có thể ẩn điểm đầu/cuối và bật/tắt hiển thị tuyến đường. |
| BR-GS-01 | Có hai mục tiêu riêng: số ngày vận động và số buổi luyện tập. |
| BR-GS-02 | Mục tiêu của một buổi tập khác mục tiêu ngày, tuần, tháng; GĐ1 chỉ luyện tập tự do. |
| BR-GS-03 | Streak tính theo tuần theo mục tiêu tuần. |
| BR-GS-06 | Sửa hoặc xóa hoạt động làm mục tiêu và Streak được tính lại. |
| BR-HI-03 | Xóa hoạt động phải có xác nhận; sau xóa cập nhật lại thống kê, mục tiêu, Streak và xử lý bài đăng cộ |
| BR-HI-04 | Xóa hoạt động không có thùng rác ở phiên bản đầu (không hoàn tác). |
| BR-HI-07 | Lịch sử hỗ trợ xem chi tiết, lọc, sửa tên, ghi chú và xóa có xác nhận. Tiêu chí lọc đề xuất AI: loại |
| BR-IN-01 | Chế độ Trong nhà không dùng GPS. |
| BR-IN-02 | Ước tính từ cảm biến nếu phù hợp; nếu không đủ dữ liệu thì chỉ ghi nhận thời gian. |
| BR-IN-03 | Không tạo quãng đường hoặc calo giả khi không thể đo hoặc ước tính; hiển thị '--'. |
| BR-IN-06 | Không tạo tuyến đường giả cho hoạt động Trong nhà; chỉ hiển thị chỉ số đo được hoặc ước tính hợp lý. |
| BR-LC-01 | Hỗ trợ 9 ngôn ngữ (Tiếng Việt, English, Español, Français, Deutsch, Português, 日本語, 한국어, 中文) và tùy  |
| BR-LC-02 | Ngôn ngữ dự phòng là English. |
| BR-LC-03 | Português là Português (Brasil); 中文 là Chinese Simplified. |
| BR-LC-04 | Giao diện gồm Light, Dark, System Default; mặc định theo hệ thống. |
| BR-LC-05 | Đơn vị: km/mi, kg/lb, cm và ft/in. |
| BR-PV-01 | Chỉ thu thập dữ liệu tối thiểu cần cho chức năng đã duyệt. |
| BR-PV-02 | Xin quyền theo ngữ cảnh chức năng; không xin tất cả quyền khi không cần. |
| BR-PV-03 | Analytics thu thập dữ liệu tối thiểu; không gửi dữ liệu GPS thô hoặc dữ liệu sức khỏe vào analytics  |
| BR-PV-04 | Không tuyên bố đã tuân thủ pháp lý khi chưa được xác minh. |
| BR-PV-05 | Dữ liệu vị trí và sức khỏe không chia sẻ nếu người dùng không chủ động chọn. |
| BR-ST-01 | Đếm bước hằng ngày là chức năng riêng, tách khỏi ghi nhận hoạt động GPS. |
| BR-WT-01 | Cân nặng có một nguồn dữ liệu thống nhất giữa hồ sơ và theo dõi cân nặng. |
| BR-WT-02 | Cân nặng hiển thị theo kg hoặc lb theo cài đặt; dữ liệu gốc không đổi. |
| BR-WT-03 | Cân nặng là dữ liệu sức khỏe; không gửi vào analytics thông thường. |

## 2. Functional Requirements Confirmed (nguồn: `docs/requirements/functional-requirements.md`)

Chỉ ID; đọc nội dung ở nguồn.

- **M01** (2): M01-02, M01-06
- **M02** (6): M02-01, M02-02, M02-03, M02-04, M02-05, M02-09
- **M03** (19): M03-01, M03-02, M03-04, M03-07, M03-08, M03-09, M03-10, M03-11, M03-14, M03-15, M03-16, M03-17, M03-19, M03-20, M03-23, M03-25, M03-27, M03-28, M03-30
- **M04** (10): M04-01, M04-02, M04-03, M04-04, M04-07, M04-08, M04-09, M04-10, M04-11, M04-12
- **M05** (11): M05-01, M05-02, M05-03, M05-04, M05-06, M05-07, M05-09, M05-10, M05-11, M05-12, M05-14
- **M06** (7): M06-01, M06-02, M06-03, M06-04, M06-05, M06-07, M06-10
- **M07** (5): M07-01, M07-02, M07-05, M07-06, M07-08
- **M08** (5): M08-01, M08-02, M08-03, M08-04, M08-08
- **M09** (4): M09-01, M09-02, M09-03, M09-06
- **M10** (2): M10-01, M10-02
- **M11** (4): M11-01, M11-02, M11-03, M11-06
- **M12** (4): M12-01, M12-02, M12-03, M12-05
- **M13** (2): M13-01, M13-04
- **M14** (10): M14-01, M14-02, M14-03, M14-04, M14-05, M14-06, M14-07, M14-08, M14-10, M14-11
- **M15** (6): M15-01, M15-02, M15-03, M15-05, M15-06, M15-07
- **M16** (3): M16-01, M16-02, M16-03
- **M17** (7): M17-01, M17-03, M17-04, M17-05, M17-06, M17-07, M17-08
- **M18** (1): M18-02
- **M19** (4): M19-01, M19-02, M19-03, M19-04
- **M20** (1): M20-01
- **M21** (5): M21-01, M21-02, M21-03, M21-04, M21-05
- **M22** (2): M22-03, M22-04
- **XM-01** (6): XM01-01, XM01-02, XM01-03, XM01-07, XM01-08, XM01-11
- **XM-02** (6): XM02-01, XM02-02, XM02-03, XM02-04, XM02-06, XM02-08

## 3. Quyết định Human đã ghi (tóm tắt, nguồn ghi bên phải)

| Quyết định | Nguồn |
|---|---|
| Phạm vi 6 giai đoạn, Android First, 9 ngôn ngữ, Light/Dark/System, ghi hoạt động không cần đăng nhập (CR-04), hoạt động riêng tư mặc định | `docs/requirements/PRD.md`, `business-context.md` |
| Auto Pause mặc định tắt; ngưỡng kỹ thuật qua kiểm thử | FR-M03-11 (R7, R9) |
| Hoạt động dưới 60 giây hoặc Ngoài trời đo được dưới 100 m: cảnh báo, vẫn cho lưu; không áp ngưỡng quãng đường cho Trong nhà/thiếu GPS; ngưỡng ban đầu, đánh giá lại khi kiểm thử | FR-M03-15, BR-AL-07 (R9) |
| Xóa hoạt động có xác nhận, cập nhật thống kê, không thùng rác | FR-M04-10, BR-HI-04 (R7, R9) |
| Onboarding 3 video + lớp văn bản đa ngôn ngữ + chỉ báo trang + Tiếp tục/Bỏ qua/Bắt đầu; Splash dùng `img_logo.png` | FR-M01-01/02 (R4, R8, R9) |
| Thông tin cá nhân: chỉ trường cần thiết, bỏ qua được (không phải khoảng giá trị) | FR-M05-11 (R9) |
| Công nghệ: Flutter/Dart, Android First, Riverpod, go_router, Drift/SQLite, Repository, offline-first, Google Maps qua abstraction (không bản đồ ngoại tuyến GĐ1), Firebase Auth/Firestore/Storage/Functions/App Check/Analytics có đồng ý/Crashlytics/FCM, hoãn Performance, App Distribution, AdMob + Play Billing GĐ5; minSdk 28/targetSdk 36 | `docs/decisions/technology-constraints.md`, `docs/architecture/architecture.md` mục 5A (R9, R10) |
| Đăng xuất không xóa dữ liệu local nhưng cách ly theo tài khoản | `architecture.md` mục 5A (D-A14), `sync-strategy.md` |
| GPS ghi local trước; không ghi từng điểm lên Firestore; tuyến bằng tệp nén; lưu đủ dữ liệu cho phân tích và GPX; ảnh cộng đồng thumbnail/nén/phân trang/giới hạn | `architecture.md` 5A (R10) |
| Spike S-01, S-02, S-06 bắt buộc trước triển khai chính thức ghi nền và khôi phục phiên | `architecture-quality-gate.md` mục 7 |
| Blaze: định hướng từ GĐ3, **chưa kích hoạt billing**; region ưu tiên Singapore, **không tự tạo/đổi** | `architecture.md` 5A |

## 4. Ranh giới an toàn bất biến (từ chỉ thị PO)

- Không đưa Proposed/Pending thành Frozen; không tự phê duyệt thay Human.
- Không tạo/sửa Firebase project, không bật dịch vụ trả phí, không deploy, không commit/push khi chưa được yêu cầu.
- Không đọc, sửa, in `google-services.json`; không để tệp này, khóa dịch vụ, keystore, `.env` vào Git.
- Không bịa số liệu: giá trị không đo được hiển thị '--'.
- Analytics và nhật ký không chứa GPS thô, dữ liệu sức khỏe, bí mật.

## 5. Chưa được Frozen (cần Human)

BR-HI-08 (xử lý bài đăng khi xóa); khoảng giá trị và công thức (RE-20, OD-06/RE-4); ngưỡng Auto Pause; region Firebase (chỉ ưu tiên); mô hình nhiều project/flavor; mô hình đồng ý Analytics; nội dung video onboarding.
