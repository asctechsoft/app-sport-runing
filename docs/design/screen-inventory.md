# Screen Inventory – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** |
| Trạng thái | **Draft – Pending Product Owner Review** |
| Đầu vào | `docs/design/` (35 ảnh màn hình, 1 logo, 3 video onboarding), PRD Phụ lục A (UI-01…UI-39), FR V0.3, User Stories, Acceptance Criteria |

## 1. Quy ước
- **Screen ID:** `SCR-nn`. GĐ1 dùng SCR-01…33; GĐ2 SCR-40…54; GĐ3 SCR-60…63; GĐ4 SCR-70…78; GĐ5 SCR-80…85; GĐ6 SCR-90…92. Mã UI-xx là mã ảnh gốc (PRD Phụ lục A).
- **Trạng thái thiết kế:** *Đã có thiết kế* = ảnh hiện tại đủ để mô tả màn trong phạm vi hiện hành (không yêu cầu thiết kế lại); *Thiết kế một phần* = có ảnh nhưng thiếu trạng thái, biến thể hoặc không khớp quyết định; *Chưa có thiết kế* = chưa có ảnh.
- Cột User Story và AC lấy từ FR liên kết (tra từ `user-stories.md`, `acceptance-criteria.md`).
- Màn bị ảnh hưởng bởi quyết định còn mở chỉ được coi là **bản nháp** trong `screen-specifications.md` (xem `ui-gap-report.md`).

## 2. Tổng hợp

| Giai đoạn | Số màn | Đã có | Một phần | Chưa có |
|---|---|---|---|---|
| 1 Core Tracking | 33 | 10 | 10 | 13 |
| 2 Fitness & Health | 15 | 12 | 1 | 2 |
| 3 Account & Cloud | 4 | 1 | 1 | 2 |
| 4 Community | 9 | 5 | 0 | 4 |
| 5 Monetization | 6 | 0 | 1 | 5 |
| 6 Release | 3 | 2 | 0 | 1 |
| **Tổng** | **70** | **30** | **13** | **27** |

Ghi chú: 35 ảnh PNG đều được gán cho ít nhất một màn; một ảnh có thể phục vụ nhiều màn (ví dụ UI-22) và UI-27 phục vụ cả Cài đặt GĐ1 lẫn Hồ sơ GĐ3.


## 3. 1 Core Tracking

| Screen ID | Tên màn | Module | Ảnh / video tham chiếu | FR | US | AC | Trạng thái thiết kế | Màn liên quan | Ghi chú |
|---|---|---|---|---|---|---|---|---|---|
| SCR-01 | Splash | M01 | UI-36 `img_logo.png` | FR-M01-01 | US-M01-01 | AC-01 | Thiết kế một phần | SCR-02, SCR-05 | Chỉ có logo; bố cục, thời lượng chưa có |
| SCR-02 | Onboarding 1 | M01 | UI-37 `onboarding_1.mp4` | FR-M01-02, FR-M01-03, FR-M01-04 … (+2) | US-M01-01, US-M01-02, US-M01-03 | AC-02, AC-03, AC-04, AC-05, AC-06 | Thiết kế một phần | SCR-03, SCR-05 | Chỉ video 6 giây 1080×1920; thiếu nút Tiếp tục/Bỏ qua, chấm trang |
| SCR-03 | Onboarding 2 | M01 | UI-38 `onboarding_2.mp4` | FR-M01-02, FR-M01-05 | US-M01-01, US-M01-03 | AC-02, AC-04, AC-06 | Thiết kế một phần | SCR-02, SCR-04 | Như trên |
| SCR-04 | Onboarding 3 (Bắt đầu) | M01 | UI-39 `onboarding_3.mp4` | FR-M01-02, FR-M01-05, FR-M01-07 | US-M01-01, US-M01-03 | AC-02, AC-03, AC-04, AC-06, AC-08 | Thiết kế một phần | SCR-03, SCR-05 | Như trên; nút Bắt đầu |
| SCR-05 | Trang chủ GĐ1 (tối thiểu) | M06 | UI-13, UI-14 (nền, cần lược bỏ) | FR-M06-01, FR-M06-02, FR-M06-03 … (+6) | US-M06-01, US-M06-02, US-M06-03, US-M06-04 | AC-41, AC-61, AC-62, AC-63, AC-64 … (+1) | Thiết kế một phần | SCR-06, SCR-19, SCR-26, SCR-18 | Thiết kế hiện là Home GĐ2 đầy đủ; GĐ1 chỉ cần thẻ bắt đầu và hoạt động gần nhất |
| SCR-06 | Chọn hoạt động | M03 | UI-02 | FR-M03-01, FR-M03-02, FR-M03-31, FR-M03-26 | US-M03-01, US-M03-15 | AC-14, AC-15, AC-40, AC-63 | Thiết kế một phần | SCR-07, SCR-32 | UI-02 có Đi bộ/Chạy bộ/Đạp xe; chưa có công tắc Ngoài trời/Trong nhà (U-3, U-5) |
| SCR-07 | Chuẩn bị ghi | M03 | UI-01 | FR-M03-02, FR-M03-03, FR-M03-04 … (+2) | US-M03-01, US-M03-02, US-M03-03, US-M03-04 | AC-15, AC-16, AC-17, AC-18, AC-25 | Thiết kế một phần | SCR-06, SCR-08, SCR-32 | Có Ngoài trời/Trong nhà, trạng thái GPS. Công tắc Auto Pause đang BẬT, sai so với mặc định tắt; thẻ bước/mục tiêu ngày thuộc GĐ2 |
| SCR-08 | Đếm ngược | M03 | UI-03 | FR-M03-06 | US-M03-05 | AC-19 | Đã có thiết kế | SCR-07, SCR-09 | Có nút Hủy |
| SCR-09 | Đang ghi Ngoài trời | M03 | UI-04 | FR-M03-07, FR-M03-08, FR-M03-09 … (+10) | US-M03-06, US-M03-07, US-M03-08, US-M03-09 … (+3) | AC-20, AC-21, AC-22, AC-23, AC-24 … (+4) | Đã có thiết kế | SCR-11, SCR-12, SCR-13 | Thiết kế cho chạy bộ (pace); đi bộ/đạp xe dùng cùng mẫu, đạp xe hiển thị tốc độ (U-4) |
| SCR-10 | Đang ghi Trong nhà | M03 | (không có) | FR-M03-19, FR-M03-30, FR-M03-09 … (+2) | US-M03-08, US-M03-09, US-M03-12, US-XM02-02 | AC-24, AC-27, AC-33, AC-34, AC-35 | Chưa có thiết kế | SCR-11, SCR-13 | U-3: chưa có màn |
| SCR-11 | Tạm dừng | M03 | UI-05 | FR-M03-09, FR-M03-10, FR-M03-12, FR-M03-14 | US-M03-08, US-M03-09, US-M03-10 | AC-24, AC-26, AC-28 | Đã có thiết kế | SCR-09, SCR-13, SCR-16 | Có Tiếp tục, Giữ để kết thúc; Trong nhà không có bản đồ |
| SCR-12 | Mất GPS khi đang ghi (trạng thái) | M03 | (không có) | FR-M03-20, FR-M03-29, FR-M02-07, FR-M02-08 | US-M02-05, US-M02-06, US-M03-13 | AC-12, AC-13, AC-36, AC-37 | Chưa có thiết kế | SCR-09, SCR-11 | Chỉ có nhãn 'GPS tốt'; thiếu trạng thái mất/yếu GPS và đánh dấu đoạn thiếu |
| SCR-13 | Hoàn thành buổi chạy (tóm tắt) | M03 | UI-06 | FR-M03-12, FR-M03-16, FR-M03-14 … (+2) | US-M03-09, US-M03-10, US-M03-11, US-XM02-02 | AC-26, AC-28, AC-34, AC-59 | Đã có thiết kế | SCR-14, SCR-15, SCR-16 | Có Tiếp tục để lưu, Hủy bỏ; có Thời gian di chuyển/Tổng thời gian. Thiếu biến thể Trong nhà và ô '--' |
| SCR-14 | Lưu hoạt động | M03 | UI-07 | FR-M03-17, FR-M03-18, FR-M03-32, FR-XM01-03 | US-M03-11, US-XM01-02 | AC-30, AC-31, AC-66, AC-76 | Đã có thiết kế | SCR-13, SCR-17, SCR-19 | Có tên, cảm nhận, ghi chú 0/500, Thêm ảnh, riêng tư; thiếu lỗi validation và lỗi lưu |
| SCR-15 | Hộp thoại hoạt động quá ngắn | M03 | (không có) | FR-M03-15 | US-M03-10 | AC-29 | Chưa có thiết kế | SCR-13, SCR-14 | Mới theo R8 |
| SCR-16 | Hộp thoại xác nhận hủy hoạt động | M03 | (không có; nút Hủy bỏ ở UI-06) | FR-M03-14 | US-M03-10 | AC-28 | Chưa có thiết kế | SCR-11, SCR-13 | Mới theo R8 |
| SCR-17 | Lỗi lưu hoạt động | M03 | (không có) | FR-M03-24 | US-M03-17 | AC-32 | Chưa có thiết kế | SCR-14 | Thử lại, không mất dữ liệu |
| SCR-18 | Khôi phục hoạt động dở dang | M03 | (không có) | FR-M03-23, FR-M06-09 | US-M03-16, US-M06-04 | AC-41, AC-42 | Chưa có thiết kế | SCR-05, SCR-14 | Tiếp tục/Lưu/Bỏ [R7] |
| SCR-19 | Lịch sử | M04 | UI-08 | FR-M04-01, FR-M04-02, FR-M04-06, FR-M04-05 | US-M04-01, US-M04-02 | AC-43, AC-45 | Đã có thiết kế | SCR-20, SCR-21, SCR-22, SCR-23 | Có chọn tháng, Bộ lọc, tổng hợp, thẻ hoạt động |
| SCR-20 | Lịch sử – trống | M04 | UI-09 | FR-M04-04 | US-M04-02 | AC-45 | Đã có thiết kế | SCR-19, SCR-06 | Có nút Bắt đầu chạy |
| SCR-21 | Bộ lọc lịch sử | M04 | (không có; nút Bộ lọc ở UI-08) | FR-M04-03 | US-M04-02 | AC-44 | Chưa có thiết kế | SCR-19 | Tiêu chí đề xuất: loại hoạt động, khoảng thời gian |
| SCR-22 | Chọn tháng | M04 | UI-20 (mẫu bottom sheet tuần/tháng/năm) | FR-M04-03, FR-M04-06 | US-M04-01, US-M04-02 | AC-43, AC-44 | Thiết kế một phần | SCR-19 | Tái dùng mẫu 'Chọn thời gian' |
| SCR-23 | Chi tiết hoạt động | M04 | (không có; U-21) | FR-M04-07, FR-M04-12, FR-M04-13, FR-XM02-04 | US-M04-03, US-M04-06, US-XM02-02 | AC-35, AC-46, AC-50, AC-51, AC-74 | Chưa có thiết kế | SCR-19, SCR-24, SCR-25 | Có thể dựa bố cục UI-06 và UI-07 |
| SCR-24 | Sửa tên và ghi chú | M04 | (không có; dựa UI-07) | FR-M04-08, FR-M04-09, FR-M03-32 | US-M03-11, US-M04-04 | AC-31, AC-47 | Chưa có thiết kế | SCR-23 | — |
| SCR-25 | Hộp thoại xác nhận xóa | M04 | (không có) | FR-M04-10, FR-M04-11 | US-M04-05 | AC-48, AC-49, AC-81, AC-85 | Chưa có thiết kế | SCR-23 | Nêu hệ quả, không hoàn tác (đề xuất) |
| SCR-26 | Cài đặt GĐ1 | M05 | UI-27 (nền, cần tách theo U-22) | FR-M05-01, FR-M05-14, FR-M05-15 | US-M05-01, US-M05-06 | AC-52, AC-57, AC-60 | Thiết kế một phần | SCR-27, SCR-28, SCR-29, SCR-30, SCR-31, SCR-33 | UI-27 trộn Premium, tài khoản, cộng đồng; GĐ1 chỉ giữ Ngôn ngữ, Đơn vị, Giao diện, Quyền, Thông tin cá nhân |
| SCR-27 | Đơn vị đo | M05 | UI-10 | FR-M05-02, FR-M05-03, FR-M05-04, FR-M05-05 | US-M05-02 | AC-51, AC-53 | Đã có thiết kế | SCR-26 | Có km/mi, kg/lb, cm/ft-in |
| SCR-28 | Ngôn ngữ | M05 | UI-11 | FR-M05-06, FR-M05-07, FR-M05-08 | US-M05-03 | AC-54, AC-55 | Đã có thiết kế | SCR-26 | Có 'Theo thiết bị' + 9 ngôn ngữ; nhãn Português/中文 cần ghi Brasil/giản thể |
| SCR-29 | Giao diện Light/Dark/System | M05 | (không có; hàng 'Giao diện: Sáng' ở UI-27) | FR-M05-09, FR-M05-10 | US-M05-04 | AC-56 | Chưa có thiết kế | SCR-26 | Mặc định System |
| SCR-30 | Quyền truy cập | M02 | UI-12 | FR-M02-05, FR-M02-06 | US-M02-02, US-M02-04 | AC-09, AC-11 | Đã có thiết kế | SCR-26 | Có Hoạt động thể chất, Vị trí, Thông báo, Mở cài đặt thiết bị |
| SCR-31 | Thông tin cá nhân | M05 | (không có; hàng ở UI-27) | FR-M05-11, FR-M05-12, FR-M05-14 | US-M05-01, US-M05-05 | AC-52, AC-57, AC-58, AC-59 | Chưa có thiết kế | SCR-26, SCR-13 | Cân nặng, chiều cao (+ trường tùy chọn đề xuất) |
| SCR-32 | Giải thích quyền theo ngữ cảnh | M02 | UI-02 (thẻ 'Bật vị trí' là mẫu một phần) | FR-M02-01, FR-M02-02, FR-M02-03 … (+3) | US-M02-01, US-M02-02, US-M02-03 | AC-07, AC-08, AC-10, AC-71 | Thiết kế một phần | SCR-06, SCR-07, SCR-30 | Thiếu biến thể Hoạt động thể chất, Thông báo, thu hồi quyền |
| SCR-33 | Xóa dữ liệu trên thiết bị | XM-01 | (không có) | FR-XM01-06 | US-XM01-04 | AC-69 | Chưa có thiết kế | SCR-26 | Đề xuất, chưa duyệt (OD-13) |

## 4. 2 Fitness & Health

| Screen ID | Tên màn | Module | Ảnh / video tham chiếu | FR | US | AC | Trạng thái thiết kế | Màn liên quan | Ghi chú |
|---|---|---|---|---|---|---|---|---|---|
| SCR-40 | Trang chủ đầy đủ (có dữ liệu) | M06 | UI-13 | FR-M06-10, FR-M07-01, FR-M07-02 | US-M06-05, US-M07-01 | AC-77, AC-78 | Đã có thiết kế | SCR-41, SCR-42 | — |
| SCR-41 | Trang chủ (chưa có dữ liệu) | M06 | UI-14 | FR-M06-10, FR-M07-08 | US-M06-05, US-M07-01 | AC-77, AC-79 | Đã có thiết kế | SCR-40 | — |
| SCR-42 | Quãng đường hôm nay | M07 | UI-15 | FR-M07-03, FR-XM02-09 | US-M07-02, US-XM02-04 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-40 | — |
| SCR-43 | Thời gian vận động hôm nay | M07 | UI-16 | FR-M07-04, FR-M07-05 | US-M07-02 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-40 | — |
| SCR-44 | Hoạt động trong tuần | M07 | UI-17 | FR-M07-06, FR-M07-07 | US-M07-02 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-40 | — |
| SCR-45 | Tiến độ (có dữ liệu) | M08 | UI-18 | FR-M08-01, FR-M08-02, FR-M08-03 | US-M08-01 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-46, SCR-47 | — |
| SCR-46 | Tiến độ (chưa có dữ liệu) | M08 | UI-19 | FR-M08-01, FR-M08-04 | US-M08-01 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-45 | — |
| SCR-47 | Chọn thời gian | M08 | UI-20 | FR-M08-05, FR-M08-06 | US-M08-01 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-45 | — |
| SCR-48 | Kỷ lục cá nhân | M08 | UI-21 | FR-M08-07, FR-M08-08 | US-M08-01 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-45 | — |
| SCR-49 | Mục tiêu tuần (sheet) | M09 | UI-22 | FR-M09-01, FR-M09-02, FR-M09-03 | US-M09-01 | Chưa có AC (mức tổng thể) | Thiết kế một phần | SCR-45, SCR-50 | UI-22 có tab Dinh dưỡng thuộc Future Roadmap |
| SCR-50 | Mục tiêu vận động | M09 | UI-23 | FR-M09-01, FR-M09-02, FR-M09-03, FR-M09-04 | US-M09-01 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-49 | — |
| SCR-51 | Nhắc nhở vận động | M09 | UI-24 | FR-M09-06, FR-M09-07 | US-M09-02 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-50 | — |
| SCR-52 | Streak | M09 | (không có; U-6) | FR-M09-05 | US-M09-02 | AC-81 | Chưa có thiết kế | SCR-45 | — |
| SCR-53 | Nguồn dữ liệu | M10 | UI-25 | FR-M10-01, FR-M10-02, FR-M10-03 … (+2) | US-M10-01 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-26 | — |
| SCR-54 | Theo dõi cân nặng | M11 | UI-22 (tab Cân nặng chỉ thấy tiêu đề) | FR-M11-01, FR-M11-02, FR-M11-03 … (+3) | US-M11-01 | AC-80 | Chưa có thiết kế | SCR-31, SCR-45 | Chưa có nội dung màn |

## 5. 3 Account & Cloud

| Screen ID | Tên màn | Module | Ảnh / video tham chiếu | FR | US | AC | Trạng thái thiết kế | Màn liên quan | Ghi chú |
|---|---|---|---|---|---|---|---|---|---|
| SCR-60 | Đăng nhập Google | M12 | UI-26 | FR-M12-01, FR-M12-02 | US-M12-01 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-61 | Có Để sau |
| SCR-61 | Hồ sơ và tài khoản | M12 | UI-27 | FR-M12-03, FR-M12-04 | US-M12-01 | Chưa có AC (mức tổng thể) | Thiết kế một phần | SCR-60, SCR-62 | Cần tách theo U-22 |
| SCR-62 | Xóa tài khoản | M12 | (không có) | FR-M12-05 | US-M12-01 | Chưa có AC (mức tổng thể) | Chưa có thiết kế | SCR-61 | — |
| SCR-63 | Sao lưu và đồng bộ (trạng thái, khôi phục, hợp nhất) | M13 | (không có) | FR-M13-01, FR-M13-02, FR-M13-03 … (+2) | US-M13-01 | AC-82 | Chưa có thiết kế | SCR-61 | — |

## 6. 4 Community

| Screen ID | Tên màn | Module | Ảnh / video tham chiếu | FR | US | AC | Trạng thái thiết kế | Màn liên quan | Ghi chú |
|---|---|---|---|---|---|---|---|---|---|
| SCR-70 | Cộng đồng – Khám phá | M14 | UI-28 | FR-M14-03, FR-M14-04, FR-M14-05 | US-M14-02 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-71, SCR-73 | — |
| SCR-71 | Cộng đồng – Đang theo dõi | M14 | UI-29 | FR-M14-03, FR-M14-06 | US-M14-02 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-70 | — |
| SCR-72 | Chọn buổi chạy để chia sẻ | M14 | UI-30 | FR-M14-01, FR-M14-02 | US-M14-01 | AC-83 | Đã có thiết kế | SCR-73 | — |
| SCR-73 | Chia sẻ buổi chạy | M14 | UI-31 | FR-M14-01, FR-M15-05, FR-M15-06, FR-M15-07 | US-M14-01, US-M15-01 | AC-83, AC-84 | Đã có thiết kế | SCR-72, SCR-70 | — |
| SCR-74 | Hồ sơ người chạy (công khai) | M14 | UI-32 | FR-M14-07, FR-M14-08, FR-M14-09 | US-M14-02 | Chưa có AC (mức tổng thể) | Đã có thiết kế | SCR-70 | — |
| SCR-75 | Báo cáo và chặn | M15 | (không có; menu ⋮ ở UI-28, UI-32) | FR-M15-01, FR-M15-02, FR-M15-03, FR-M15-04 | US-M15-01 | AC-86 | Chưa có thiết kế | SCR-70, SCR-74 | U-10 |
| SCR-76 | Tìm người dùng | M14 | (không có; icon tìm ở UI-28) | FR-M14-07 | US-M14-02 | Chưa có AC (mức tổng thể) | Chưa có thiết kế | SCR-70 | — |
| SCR-77 | Quản lý bài đăng của tôi | M14 | (không có) | FR-M14-10, FR-M14-11 | US-M14-01 | AC-85 | Chưa có thiết kế | SCR-70 | — |
| SCR-78 | Công cụ quản trị (nội dung) | M16 | (không có; U-9) | FR-M16-01, FR-M16-02, FR-M16-03 … (+2) | US-M16-01 | AC-86 | Chưa có thiết kế | — | Công cụ nội bộ |

## 7. 5 Monetization

| Screen ID | Tên màn | Module | Ảnh / video tham chiếu | FR | US | AC | Trạng thái thiết kế | Màn liên quan | Ghi chú |
|---|---|---|---|---|---|---|---|---|---|
| SCR-80 | Gói Premium | M17 | UI-33 | FR-M17-01, FR-M17-02, FR-M17-03 | US-M17-01 | Chưa có AC (mức tổng thể) | Thiết kế một phần | SCR-81 | Chỉ liệt kê 3 quyền lợi (U-8); hết trial chưa có |
| SCR-81 | Quản lý đăng ký và khôi phục gói | M17 | (không có) | FR-M17-04, FR-M17-05, FR-M17-08, FR-M17-09 | US-M17-01 | Chưa có AC (mức tổng thể) | Chưa có thiết kế | SCR-80 | — |
| SCR-82 | Hết thời gian dùng thử / Free | M17 | (không có) | FR-M17-06, FR-M17-07 | US-M17-01 | AC-87, AC-88 | Chưa có thiết kế | SCR-80 | U-7 |
| SCR-83 | Vị trí quảng cáo | M18 | (không có) | FR-M18-01, FR-M18-02, FR-M18-03 | US-M18-01 | AC-87 | Chưa có thiết kế | — | U-7 |
| SCR-84 | Phân tích nâng cao (Premium, trạng thái khóa) | M19 | (không có) | FR-M19-01, FR-M19-02, FR-M19-03 … (+2) | US-M19-01 | Chưa có AC (mức tổng thể) | Chưa có thiết kế | SCR-80 | U-13 |
| SCR-85 | Xuất GPX | M20 | (không có) | FR-M20-01, FR-M20-02, FR-M20-03 | US-M20-01 | AC-89 | Chưa có thiết kế | SCR-80 | — |

## 8. 6 Release

| Screen ID | Tên màn | Module | Ảnh / video tham chiếu | FR | US | AC | Trạng thái thiết kế | Màn liên quan | Ghi chú |
|---|---|---|---|---|---|---|---|---|---|
| SCR-90 | Góp ý và hỗ trợ | M21 | UI-34 | FR-M21-01, FR-M21-02 | US-M21-01 | Chưa có AC (mức tổng thể) | Đã có thiết kế | — | — |
| SCR-91 | Đánh giá ứng dụng | M21 | UI-35 | FR-M21-03 | US-M21-01 | Chưa có AC (mức tổng thể) | Đã có thiết kế | — | — |
| SCR-92 | Trợ giúp, Điều khoản, Chính sách | M21 | (không có; U-23) | FR-M21-04, FR-M21-05 | US-M21-01 | AC-90 | Chưa có thiết kế | SCR-26 | — |

## 8. Tệp thiết kế chưa gán màn riêng
Không có. 39 tệp (35 PNG + `img_logo.png` + 3 video) đều được gán ở trên; xem bảng ánh xạ UI-xx tại PRD Phụ lục A.

## 9. Điều hướng chính trong ảnh hiện tại
Ảnh hiện tại dùng thanh điều hướng 5 tab: **Trang chủ, Tiến độ, Chạy, Lịch sử, Hồ sơ**. Build GĐ1 theo quyết định R5 chỉ có **Trang chủ, Chạy, Lịch sử, Cài đặt** (không hiển thị tính năng chưa triển khai). Chi tiết xem `navigation-map.md`.

---
*Hết Screen Inventory V0.1.*
