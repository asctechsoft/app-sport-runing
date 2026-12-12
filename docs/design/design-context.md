# Design Context – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.2** (cập nhật R9) |
| Trạng thái | **Draft – Pending Product Owner Review** (đề xuất AI; chưa Human Approved) |
| Đầu vào | PRD V1.1, FR V0.3, NFR V0.1, User Stories V0.1, Business Rules V0.2, AC V0.2, Traceability Matrix, Open Questions V1.3, `docs/design/` (39 tệp) |
| Tài liệu đi kèm | `screen-inventory.md`, `user-flow.md`, `navigation-map.md`, `design-system.md`, `screen-specifications.md`, `ui-gap-report.md`, `design-quality-gate.md` |

Tên "STRIDE" xuất hiện trong ảnh chỉ là tên minh họa; tên dự án tạm thời là **Sport Running** (tên thương mại quyết định sau, trước phát hành).

## 1. Định hướng thiết kế sản phẩm

| Nguyên tắc | Nội dung | Nguồn |
|---|---|---|
| Ghi nhận trước, mọi thứ khác sau | Luồng chọn hoạt động → ghi → lưu → xem lại phải hoàn chỉnh và nhanh trước mọi tính năng khác | PRD, R5 |
| Trung thực với dữ liệu | Không số liệu, tuyến đường hay calo giả; không đo được thì '--' | R7, R8 |
| Không cần tài khoản | Mọi màn GĐ1 dùng được khi chưa đăng nhập | R5 HR-4 |
| Riêng tư mặc định | Hoạt động mới riêng tư; không có điều gì tự công khai | R5 HR-6 |
| Không hiển thị cái chưa có | Build GĐ1–4 chỉ có tính năng đã triển khai; không có khóa Premium hay quảng cáo trước GĐ5 | R5 HR-5, R6 PRD-04 |
| Một tay, ngoài trời | Số liệu lớn, nút chính lớn, thao tác kết thúc có chủ ý (giữ 2 giây), khóa màn hình | Quan sát UI-04…06 |
| Xanh lá chủ đạo | Ngôn ngữ thị giác lấy từ ảnh hiện tại: xanh lá đậm, nền sáng, nhấn xanh chanh, minh họa người chạy | Quan sát |
| Quyết định tạo nhãn | Mọi giá trị do AI đề xuất được ghi **[Đề xuất AI]**; giá trị quan sát từ ảnh ghi **[Quan sát]** | Quy ước tài liệu này |

## 2. Cấu trúc điều hướng tổng thể
Chi tiết ở `navigation-map.md`. Tóm tắt:
- **GĐ1:** thanh điều hướng 4 mục: **Trang chủ, Chạy, Lịch sử, Cài đặt** [Quyết định R5 HR-3, R6 PRD-04]. Luồng ghi (chuẩn bị → đếm ngược → ghi → tạm dừng → tóm tắt → lưu) chạy toàn màn hình, ẩn thanh điều hướng.
- **GĐ2:** thêm **Tiến độ** (ảnh hiện tại có sẵn tab này); Home đầy đủ.
- **GĐ3:** Cài đặt tách khỏi **Hồ sơ/Tài khoản**.
- **GĐ4:** thêm **Cộng đồng**. **GĐ5:** Premium. **GĐ6:** Góp ý, Trợ giúp.
- Ảnh hiện tại dùng 5 tab (Trang chủ, Tiến độ, Chạy, Lịch sử, Hồ sơ): là thiết kế đích của GĐ2 trở đi, **không** phải GĐ1.

## 3. Nhóm màn hình
| Nhóm | Số màn (xem `screen-inventory.md`) | Giai đoạn |
|---|---|---|
| Khởi động: Splash, Onboarding, giải thích quyền | 5 | 1 |
| Trang chủ | 1 (GĐ1), 2 (GĐ2) | 1–2 |
| Ghi hoạt động: chọn, chuẩn bị, đếm ngược, ghi, tạm dừng, tóm tắt, lưu, ngoại lệ | 13 | 1 |
| Lịch sử và chi tiết: danh sách, lọc, chi tiết, sửa, xóa | 7 | 1 |
| Cài đặt: đơn vị, ngôn ngữ, giao diện, quyền, thông tin cá nhân, xóa dữ liệu | 7 | 1 |
| Fitness & Health: bước, tiến độ, mục tiêu, nhắc nhở, nguồn dữ liệu, cân nặng | 15 | 2 |
| Account & Cloud | 4 | 3 |
| Community và quản trị | 9 | 4 |
| Premium, quảng cáo, nâng cao | 6 | 5 |
| Góp ý, trợ giúp | 3 | 6 |

## 4. Ngôn ngữ và đơn vị đo
- 9 ngôn ngữ: Tiếng Việt, English, Español, Français, Deutsch, Português (Brasil), 日本語, 한국어, 中文 (giản thể), cộng tùy chọn **Theo thiết bị**; ngôn ngữ dự phòng English [R4, R7].
- Ảnh hiện tại chỉ có tiếng Việt. Mọi bố cục phải chịu được chuỗi dài (Deutsch, Français) và ký tự rộng (日本語, 한국어, 中文). Đây là yêu cầu thiết kế, chưa được kiểm tra trên ảnh nào (U-12).
- Đơn vị: km/mi, kg/lb, cm và ft/in [R2, R3]; đổi đơn vị không đổi dữ liệu gốc (UI-10 có câu thông báo này).
- Số thập phân theo ngôn ngữ (ảnh dùng dấu phẩy: 2,40 km, 7.420 bước). Định dạng ngày/giờ/số theo khu vực: [Đề xuất AI] (BR-LC-06 Proposed).
- Pace (phút/km hoặc phút/mi) cho chạy bộ, đi bộ; tốc độ cho đạp xe [R7].

## 5. Light / Dark / System
- Ba lựa chọn: Light, Dark, System Default; **mặc định System** [R4, R7].
- **Ảnh hiện tại chỉ có Light.** Không có ảnh Dark nào (ảnh có lớp phủ tối chỉ là scrim của hộp thoại). Dark Mode phải được đặc tả bằng văn bản và token đề xuất (`design-system.md` mục 9), **chưa phải thiết kế chính thức**.

## 6. Nguyên tắc sử dụng ảnh thiết kế hiện tại
1. **Nguồn tham chiếu hình ảnh chính** cho bố cục, ngôn ngữ thị giác và thông điệp của màn đã có; không chỉnh sửa tệp gốc.
2. **Quyết định nghiệp vụ thắng ảnh** khi mâu thuẫn. Mâu thuẫn đã phát hiện: công tắc Auto Pause BẬT (UI-01) so với mặc định TẮT; tab Dinh dưỡng (UI-22) thuộc Future Roadmap; Home có Streak/Tiến độ (UI-13) thuộc GĐ2; thanh nav 5 tab (GĐ1 chỉ 4).
3. Không yêu cầu thiết kế lại màn mà ảnh hiện tại đã đủ thông tin; chỉ bổ sung màn/trạng thái còn thiếu ở `ui-gap-report.md` và đặc tả bằng văn bản khi đủ.
4. Ảnh minh họa dữ liệu mẫu (tên, số) không phải dữ liệu thật hay yêu cầu nội dung.
5. Hai nhóm thông số: **[Quan sát]** (đo được từ ảnh) và **[Đề xuất AI]**; không coi giá trị ước lượng là thiết kế chính thức.
6. Ảnh nền bản đồ chỉ minh họa; nhà cung cấp bản đồ chưa chọn (không thuộc phạm vi tài liệu này).

## 7. Tài nguyên cố định
| Tài nguyên | Dùng cho | Ghi chú đo được |
|---|---|---|
| `img_logo.png` | Splash [R8] | 832×832, RGBA |
| `onboarding_1/2/3.mp4` | Onboarding 3 trang [R8] | Mỗi video 6 giây, 1080×1920 (đọc từ siêu dữ liệu tệp). **Nội dung hình/chữ trong video chưa được xem trong phiên này** |

## 8. Những nội dung chưa được xác nhận
| # | Nội dung | Tình trạng |
|---|---|---|
| 1 | Ngưỡng hoạt động quá ngắn (đề xuất 60 giây hoặc 100 m) | Đề xuất AI, chưa duyệt |
| 2 | Nội dung và ngôn ngữ chữ trong 3 video onboarding | Cần PO xác nhận |
| 3 | Thời lượng Splash, bố cục Splash và Onboarding | Đề xuất AI |
| 4 | Ngưỡng Auto Pause, điều kiện Trong nhà ước tính hợp lý | Mở |
| 5 | Trường thông tin cá nhân ngoài cân nặng, chiều cao; khoảng hợp lệ | Đề xuất AI |
| 6 | Tiêu chí lọc lịch sử; giới hạn ký tự/ảnh | Đề xuất AI |
| 7 | Xóa vĩnh viễn hay khôi phục; xóa toàn bộ dữ liệu cục bộ | Đề xuất AI |
| 8 | Toàn bộ Dark Mode | Chưa có ảnh; token đề xuất |
| 9 | Danh mục sự kiện đo lường, đồng ý, thời gian lưu | Chờ pháp lý |
| 10 | Giả định H-1…H-7 | Chưa kiểm chứng |

---
*Hết Design Context V0.1.*

## 9. Cập nhật V0.2 – R9
Mục 8 mục 1 (ngưỡng hoạt động quá ngắn) và mục 7 (xóa) nay đã chốt ban đầu [R9]: dưới 60 giây hoặc Ngoài trời đo được dưới 100 m có cảnh báo, vẫn cho lưu; xóa không thùng rác. Onboarding giữ 3 video kèm lớp văn bản đa ngôn ngữ, chỉ báo trang, nút Tiếp tục/Bỏ qua/Bắt đầu; nội dung video chưa xác nhận. Không bắt buộc ảnh UI riêng cho Loading/Empty/Error/Validation/Dialog; gap chưa giải quyết **không** được coi là hoàn thành. Technology Direction ở `docs/decisions/technology-constraints.md`.
