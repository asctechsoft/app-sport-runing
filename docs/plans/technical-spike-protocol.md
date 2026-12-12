# Technical Spike Protocol – Batch 1 (S-01, S-02, S-06)

Phiên bản V0.1 · Trạng thái: **Proposed – chờ PO duyệt** · Nguồn: `docs/plans/core-tracking-task-plan.md` mục 3 (B1-T01…T04), `docs/architecture/activity-tracking-architecture.md`, ADR-008, ADR-009.

Tài liệu này **chỉ bổ sung cách chạy và biểu mẫu**; không thay định nghĩa spike. **Chưa chạy spike nào. Mọi kết quả bên dưới là NOT RUN.** Ngưỡng đạt/không đạt phải được PO chốt **trước** khi chạy (tiêu chí định trước, không đặt sau khi thấy số liệu). Mã spike nằm ở dự án riêng, **không** vào mã sản phẩm; dữ liệu GPS thô của spike không vào Git hay nhật ký chung.

## 1. Quyết định cần PO trước khi chạy (B1-T01)

| # | Quyết định | Trạng thái |
|---|---|---|
| D1 | Cho phép tạo dự án spike riêng (thư mục ngoài cây sản phẩm; hook hiện chặn ghi ngoài dự án) và cho phép cài `geolocator` trong dự án spike | Chưa quyết |
| D2 | Danh sách thiết bị thật (≥ 5) và ngân sách | Chưa quyết |
| D3 | Ngưỡng S-01: tỉ lệ điểm nhận/kỳ vọng tối thiểu, khoảng trống tối đa | Chưa quyết |
| D4 | Ngưỡng S-06: mức mất dữ liệu tối đa cho phép | Chưa quyết |
| D5 | Ngưỡng pin S-02 (nếu không đặt, spike chỉ cung cấp số liệu so sánh) | Chưa quyết |
| D6 | Người thực hiện chạy/đi ngoài trời và lịch | Chưa quyết |

## 2. Ma trận thiết bị (tối thiểu, từ kiến trúc)

| Slot | Loại thiết bị | Android | Model thực tế | Ghi chú |
|---|---|---|---|---|
| A | Samsung | 14 | _(PO điền)_ | |
| B | Xiaomi | 14 hoặc 15 | _(PO điền)_ | Quản lý pin mạnh tay |
| C | OPPO / realme | 14 hoặc 15 | _(PO điền)_ | Quản lý pin mạnh tay |
| D | Pixel | 15/16 | _(PO điền)_ | Hành vi gần AOSP |
| E | Cấp thấp (RAM thấp) | 14 | _(PO điền)_ | |

Yêu cầu: ≥ 5 thiết bị, ≥ 2 phiên bản Android (14 và 15/16). Giả lập **không** dùng để kết luận.

## 3. Điều kiện ghi cho mọi lượt chạy

Ghi: model, phiên bản Android, % pin đầu, tiết kiệm pin bật/tắt, mạng (có/không), có sạc không, nhiệt độ ngoài trời xấp xỉ, cấu hình lấy mẫu, phương án ghi (plugin hay dịch vụ gốc, ADR-008 A/B), ngày giờ, người chạy.

## 4. S-01 – Ghi nền Ngoài trời ≥ 60 phút (B1-T02)

Kịch bản: (a) ≥ 60 phút, màn hình tắt, ứng dụng ở nền; (b) tiết kiệm pin bật; (c) vuốt đóng khỏi gần đây; (d) mất rồi có lại mạng; (e) có/không cắm sạc.

Đo: thời điểm từng mẫu; số điểm nhận so với số điểm kỳ vọng; khoảng trống dài nhất; so tuyến với đồng hồ chuẩn hoặc tuyến đo trước; trạng thái dịch vụ foreground sau 60 phút; sự kiện hệ điều hành kết thúc tiến trình.

Tiêu chí **[Proposed]**: không mất dịch vụ trong 60 phút trên mọi thiết bị; tỉ lệ điểm và khoảng trống theo D3; thiết bị lỗi kèm nguyên nhân và hướng giảm.

| Thiết bị | Kịch bản | Điểm nhận | Điểm kỳ vọng | Khoảng trống dài nhất | Dịch vụ còn sống sau 60 phút | Kết quả |
|---|---|---|---|---|---|---|
| A | a–e | – | – | – | – | NOT RUN |
| B | a–e | – | – | – | – | NOT RUN |
| C | a–e | – | – | – | – | NOT RUN |
| D | a–e | – | – | – | – | NOT RUN |
| E | a–e | – | – | – | – | NOT RUN |

## 5. S-02 – Hao pin 60 phút (B1-T03)

Cùng tuyến/thời lượng, ≥ 2 cấu hình lấy mẫu (cố định so với thích ứng), màn hình tắt; một lượt màn hình sáng có bản đồ để so. Lặp ≥ 2 lần mỗi cấu hình.

Đo: % pin đầu/cuối, thống kê pin của hệ điều hành, `dumpsys batterystats` (chạy bởi người dùng trên máy thật), nhiệt độ. Tiêu chí: theo D5; nếu chưa có ngưỡng chỉ báo số liệu, **không tuyên bố đạt**.

| Thiết bị | Cấu hình lấy mẫu | Lượt | Pin đầu % | Pin cuối % | Hao % | Kết quả |
|---|---|---|---|---|---|---|
| (mỗi thiết bị × cấu hình × lượt) | – | – | – | – | – | NOT RUN |

## 6. S-06 – Khôi phục phiên (B1-T04)

Kịch bản: (a) kết thúc tiến trình bằng công cụ khi đang ghi; (b) Force Stop; (c) cạn pin tắt máy; (d) khởi động lại máy; (e) hệ thống thu hồi bộ nhớ khi ở nền lâu.

Đo: điểm đã ghi bền so với điểm đã nhận trước lúc kết thúc; dịch vụ có tự khởi động lại không; thời gian từ mở lại ứng dụng tới phát hiện phiên dang dở; toàn vẹn bản ghi (đếm/hash); không phụ thuộc mạng. Force Stop: ghi nhận hành vi thật, không giả định hệ điều hành tự chạy lại.

Tiêu chí **[Proposed]**: mất dữ liệu tối đa theo D4; phiên dang dở luôn được phát hiện ở lần mở sau; không hỏng CSDL.

| Thiết bị | Kịch bản | Điểm mất | Phát hiện phiên dang dở | CSDL nguyên vẹn | Kết quả |
|---|---|---|---|---|---|
| (mỗi thiết bị × kịch bản a–e) | – | – | – | – | NOT RUN |

## 7. Quy tắc ghi nhận kết quả

1. Chỉ ghi PASS khi có số liệu thiết bị thật, đối chiếu ngưỡng đã được PO duyệt trước khi chạy.
2. Không bỏ lượt lỗi; lỗi ghi cùng nguyên nhân.
3. Kết luận cập nhật ADR-008/009 do PO quyết; agent chỉ đề xuất.
4. Cho tới khi S-01, S-02, S-06 có kết quả thật và PO duyệt: **không** triển khai chính thức ghi GPS nền hay khôi phục phiên (B3-T03, B3-T09…).

Hết Technical Spike Protocol V0.1
