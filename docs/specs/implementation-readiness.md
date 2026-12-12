# Implementation Readiness – GĐ1 Core Tracking

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** (2026-12-11) — đánh giá của AI, **không phải phê duyệt của Product Owner** |
| Phân loại | **Ready** · **Ready with Conditions** · **Blocked** · **Technical Spike Required** |
| Quy tắc | Không đánh dấu Ready nếu nghiệp vụ bắt buộc chưa chốt. Hướng kiến trúc đã chấp nhận **không** làm module thành Ready |

## 1. Theo module (chi tiết ở `core-tracking/`)
| Module | Phân loại | Lý do chính | Điều kiện mở khóa |
|---|---|---|---|
| Splash & Onboarding | Ready with Conditions | FR-M01-01/03/04/07 Proposed; video chưa xác nhận; lớp phủ chưa thiết kế | PO chốt OD-10 bố cục; xem và xác nhận video (RE-13) |
| Permissions | **Technical Spike Required** | Quyền vị trí nền (FR-M02-07 Pending) phụ thuộc S-01 | S-01; cập nhật FR-M02-07 |
| Home | Ready with Conditions | Thiết kế một phần; cờ ẩn mục GĐ2 | Chốt SCR-05 hoặc chấp nhận đặc tả văn bản |
| Outdoor Tracking | **Technical Spike Required** | Ghi nền chưa kiểm chứng; FR-M03-29 Pending | **S-01, S-02** (bắt buộc), S-04, S-07, S-08 |
| Indoor Tracking | **Technical Spike Required** | Không có thiết kế SCR-10; điều kiện đo và calo Trong nhà (RE-7, RE-4) chưa chốt | S-03; PO chốt RE-7; thiết kế SCR-10 |
| Activity Lifecycle | Ready with Conditions | Ngưỡng ngắn đã chốt (R9); một số FR Proposed; hộp thoại chỉ có văn bản | PO chấp nhận đặc tả văn bản cho hộp thoại; chốt FR-M03-12/18/24/32 |
| GPS & Map | **Technical Spike Required** | SKU và điều khoản Google chưa xác minh; hiệu năng polyline | S-08, S-09; xác minh Google trước phát hành |
| Activity Metrics | Ready with Conditions | Thời gian/quãng đường/pace OK; **calo bị chặn** (công thức chưa có nguồn) | OD-06/RE-4 chốt; unit test bằng tuyến mẫu |
| Session Recovery | **Technical Spike Required** | Hành vi Force Stop/OS kill chưa xác nhận | **S-06 (bắt buộc)** cùng S-01 |
| History | Ready with Conditions | Xóa GĐ1 chỉ cục bộ; một số màn chưa có ảnh | Chấp nhận đặc tả văn bản; BR-HI-08 chỉ cần cho GĐ3–4 |
| Personal Information | **Blocked** | Trường và khoảng giá trị chưa duyệt (RE-20, D-A13); chưa có thiết kế SCR-31 | PO duyệt RE-20 và công thức |
| Settings | Ready with Conditions | FR-M05-15 Proposed | — |
| Localization | Ready with Conditions | Bản dịch 9 ngôn ngữ chưa có quy trình; FR-M01-05 Pending | PO chốt nguồn bản dịch |
| Theme | Ready with Conditions | Token Dark chưa duyệt; không có ảnh Dark (G-01) | PO duyệt bảng màu Dark |
| Privacy | **Blocked** | FR-XM01-04, FR-XM01-09 Pending; chưa xác minh pháp lý; Auto Backup chưa quyết | PO/pháp lý chốt; mô hình đồng ý |

## 2. Phạm vi con có thể xem là Ready (ví dụ)
| Phạm vi | Lý do |
|---|---|
| Đơn vị đo (FR-M05-02/03/04, SCR-27) | FR Confirmed; có thiết kế; không phụ thuộc spike |
| Chọn ngôn ngữ (FR-M05-06/07, SCR-28) — **phần chọn/lưu, không gồm bản dịch** | FR Confirmed; có thiết kế |
| Khung kỹ thuật: bootstrap, Drift schema nền, go_router, Riverpod, l10n gen, theme | ADR 004–007 Accepted |
Kiểm tra lại khi có Task Plan; **Ready ở đây không có nghĩa PO đã phê duyệt Gate**.

## 3. Technical Spike (bắt buộc và đề xuất)
| Spike | Nội dung | Mức | Chặn |
|---|---|---|---|
| **S-01** | Ghi Ngoài trời ≥ 60 phút, tắt màn hình, ≥ 5 thiết bị, ≥ 2 phiên bản Android | **Bắt buộc** | Outdoor Tracking, Permissions, Session Recovery |
| **S-02** | Đo pin 60 phút theo cấu hình lấy mẫu | **Bắt buộc** | Outdoor Tracking |
| **S-06** | Khôi phục: kill tiến trình, Force Stop, cạn pin, khởi động lại | **Bắt buộc** | Session Recovery |
| S-03 | Trong nhà: độ lệch quãng đường | Đề xuất | Indoor |
| S-04 | Tự tạm dừng | Đề xuất | Auto Pause |
| S-05 | Health Connect | Đề xuất (GĐ2) | Daily Steps |
| S-07 | Chất lượng GPS và ngưỡng lọc | Đề xuất | Bộ lọc |
| S-08 | Mất mạng/nền bản đồ khi ghi | Đề xuất | GPS & Map |
| S-09 | Polyline 20.000 điểm | Đề xuất | GPS & Map |
Spike **không** là code sản phẩm; chỉ chạy khi PO cho phép tạo dự án Flutter thử nghiệm riêng.

## 4. Blocker toàn cục trước Task Planning
1. Chưa có dự án Flutter, chưa có kết quả spike S-01/S-02/S-06.
2. PO chưa duyệt: RE-20 và công thức chỉ số; BR-HI-08; region Firebase; nhiều project/flavor; mô hình đồng ý.
3. Chưa xác minh điều khoản Google Maps, chính sách Play, pháp lý.
4. 16 gap UI P0 GĐ1 còn mở; Dark chưa có.
