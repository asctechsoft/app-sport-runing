# Design Quality Gate – UI/UX Design Context

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.2** (V0.1 giữ nguyên mục 1–5; cập nhật R9 ở mục 6) |
| Người đánh giá | AI (Senior BA / UI/UX Architect). **Đề xuất; chưa có xác nhận Human.** Không ghi nhận Human Approval |
| Đầu vào | `design-context.md`, `screen-inventory.md`, `user-flow.md`, `navigation-map.md`, `design-system.md`, `screen-specifications.md`, `ui-gap-report.md`; Requirement Package; `docs/design/` |
| Phạm vi đánh giá | Bộ tài liệu thiết kế GĐ1 chi tiết; GĐ2–6 mức tổng thể |

## 1. Kết quả

# **PASS WITH CONDITIONS**

Không PASS vì: chỉ 10 trong 33 màn GĐ1 đã có thiết kế đầy đủ; không có ảnh Dark; thiếu trạng thái Loading/Error/Validation; 12 màn GĐ1 chỉ là bản nháp do quyết định mở; một số mâu thuẫn ảnh–quyết định phải xử lý khi thiết kế. Không FAIL vì: mọi luồng GĐ1 có sơ đồ, màn và đặc tả; mọi thiếu sót có Gap ID và cách xử lý; không có Real Blocker; truy vết FR/AC phủ gần hết.

## 2. Bằng chứng theo tiêu chí

| # | Tiêu chí | Kết quả | Bằng chứng |
|---|---|---|---|
| 1 | Độ phủ màn hình theo yêu cầu | ⚠️ | 70 màn: GĐ1 33, GĐ2 15, GĐ3 4, GĐ4 9, GĐ5 6, GĐ6 3. GĐ1: 10 đã có, 10 một phần, 13 chưa có (`screen-inventory.md`). 94/102 FR GĐ1 gắn ít nhất một màn; 8 FR còn lại là ràng buộc dữ liệu/riêng tư không có màn (FR-XM01-01, 02, 04, 07, 08, 09, 11; FR-XM02-08). 71/76 AC GĐ1 gắn màn; 5 AC không có màn (dữ liệu, analytics, pháp lý, bảo vệ) |
| 2 | Tính nhất quán nghiệp vụ | ⚠️ | 4 mâu thuẫn ảnh–quyết định đã nêu và có hướng xử lý: Auto Pause BẬT (G-04); nav 5 tab (G-02); Home GĐ2 dùng cho GĐ1 (G-03); tab Dinh dưỡng (G-29). Ba loại thời gian khớp UI-06 (Thời gian di chuyển/Tổng thời gian). Không có mâu thuẫn mới giữa tài liệu thiết kế và BR/FR |
| 3 | Tính đầy đủ của điều hướng | ✅ | `navigation-map.md`: sơ đồ GĐ1, bảng 22 dòng, quy tắc truy cập, quay lại. Hạn chế: vị trí Cộng đồng ở GĐ4 chưa có ảnh/đề xuất vị trí tab |
| 4 | Các trạng thái UI | ⚠️ | Có Empty (UI-09, 14, 19), permission empty (UI-02). **Không có** Loading, Error, Validation, Disabled, mất GPS, offline (G-08, G-10, G-24). Đã đặc tả trạng thái bằng văn bản cho từng màn GĐ1 |
| 5 | Truy vết FR, BR, AC | ✅ | Mỗi đặc tả màn nêu FR, BR, AC, US; BR được kiểm tra tồn tại trong `business-rules.md`; FR tồn tại trong FR V0.3 |
| 6 | Đa ngôn ngữ | ⚠️ | 9 ngôn ngữ và Theo thiết bị được đặc tả; ảnh chỉ tiếng Việt; chưa kiểm tra bố cục các ngôn ngữ dài (G-25); nội dung và ngôn ngữ chữ trong video chưa rõ (G-22) |
| 7 | Light/Dark/System | ⚠️ | Có đặc tả System là mặc định; **0 ảnh Dark**; token Dark là đề xuất AI (G-01) |
| 8 | Quyền riêng tư | ✅/⚠️ | Mặc định riêng tư hiển thị ở UI-07; quyền theo ngữ cảnh có luồng F10; analytics không GPS thô/sức khỏe nằm ở ràng buộc; chưa có chỗ cho thông điệp quyền riêng tư (G-37); không tuyên bố tuân thủ pháp lý |
| 9 | Quyết định còn mở | ⚠️ | 12 màn GĐ1 là bản nháp (SCR-02, 03, 04, 07, 10, 12, 14, 15, 21, 25, 31, 33). 16 gap P0 GĐ1. Không màn nào bị chặn làm dừng cả công việc |
| 10 | Sẵn sàng chuyển sang Architecture | ✅ có điều kiện | Ràng buộc kiến trúc đủ rõ (mục 4); không có điều gì trong thiết kế buộc chọn công nghệ |

## 3. Điều kiện (conditions)
1. Xử lý 16 gap **P0** GĐ1 (`ui-gap-report.md`): đa số chỉ cần đặc tả văn bản; cần ảnh mới tối thiểu cho lớp nút/chấm trang onboarding sau khi PO xác nhận nội dung video (G-22).
2. PO xác nhận hoặc đổi: ngưỡng hoạt động quá ngắn, tập trường thông tin cá nhân, điều kiện Trong nhà, ngưỡng Auto Pause, xóa vĩnh viễn (xem báo cáo cuối và `requirement-quality-gate.md` mục 8.5).
3. Duyệt bảng màu và token (kể cả Dark) trước khi dựng thiết kế chính thức; các giá trị hiện tại là quan sát điểm ảnh hoặc đề xuất AI.
4. Mọi nội dung "Đề xuất AI" chưa phải Human Approved cho tới khi PO xác nhận.
5. Kiểm tra bố cục 9 ngôn ngữ trước khi chốt màn dày chữ.

Các điều kiện **không** chặn Architecture bắt đầu (xem mục 4), nhưng chặn việc "chốt thiết kế" của các màn nháp.

## 4. Ràng buộc bàn giao sang Architecture (từ thiết kế)
| # | Ràng buộc | Nguồn |
|---|---|---|
| 1 | Ghi, lưu, xem lịch sử, sửa, xóa hoạt động hoàn toàn hoạt động khi không có Internet; bản đồ nền là phụ | R7, SCR-09, 19, 23 |
| 2 | Ghi tiếp khi tắt màn hình; có chỉ báo phiên đang ghi; khôi phục sau khi bị dừng (Tiếp tục/Lưu/Bỏ) | R7, SCR-18 |
| 3 | Ba loại thời gian được lưu hoặc tính được: tổng, vận động, tạm dừng | R8 |
| 4 | Đoạn thiếu GPS phải được đánh dấu trong dữ liệu để hiển thị và xuất sau; không nội suy | R7, SCR-12 |
| 5 | Phân biệt "không đo/ước tính được" ('--') với giá trị 0 trong dữ liệu | R7, BR-DM-06 |
| 6 | Hoạt động Trong nhà không có tuyến; có thể chỉ có thời gian | R8 |
| 7 | Một phiên tại một thời điểm | AL-02 |
| 8 | Một nguồn cân nặng cho hồ sơ và theo dõi cân nặng | R7 |
| 9 | Mặc định riêng tư cho mọi hoạt động | R5 |
| 10 | Dữ liệu GĐ1 đủ cho phân tích nâng cao và GPX ở GĐ5 | CR-02 |
| 11 | Analytics không nhận GPS thô và dữ liệu sức khỏe | R7 |
| 12 | Chuỗi giao diện 9 ngôn ngữ, định dạng số/ngày theo khu vực; giao diện Light/Dark/System áp dụng không chớp | R4, R7 |
| 13 | Quyền xin theo ngữ cảnh; xử lý thu hồi quyền khi đang ghi | R7 |
| 14 | Pace cho chạy bộ/đi bộ, tốc độ cho đạp xe; đổi đơn vị không đổi dữ liệu gốc | R7 |
| 15 | Giá trị cấu hình được: ngưỡng quá ngắn, ngưỡng Auto Pause, giới hạn ký tự/ảnh | Đề xuất |
| 16 | Chưa quyết (Architecture hoặc RE trả lời): giới hạn nền của hệ điều hành, lọc GPS nhiễu, công thức calo, đồng ý/lưu trữ analytics, mức bảo vệ dữ liệu | OQ |

## 5. Giới hạn của đánh giá này
- Không đọc được nội dung của 3 video (không có công cụ giải mã video); chỉ biết thời lượng 6 giây và độ phân giải 1080×1920 từ siêu dữ liệu tệp.
- Màu đo từ điểm ảnh ảnh PNG có thể lệch do nén; kích thước dp là ước lượng; không đo độ tương phản.
- Ảnh được xem qua bản thu nhỏ ghép; chi tiết nhỏ có thể sót.
- Tài liệu thiết kế do AI soạn; chưa có Human Review.

---
*Hết Design Quality Gate V0.1. Dừng chờ Product Owner review trước khi chuyển sang Architecture.*

## 6. Cập nhật V0.2 – quyết định R9
- Product Owner chấp nhận chuyển sang Architecture với **PASS WITH CONDITIONS**; chỉ cho phép thiết kế kiến trúc, **không** cho phép code và không phê duyệt các yêu cầu Proposed/Pending.
- R9 chốt: lớp văn bản đa ngôn ngữ, nút và chỉ báo trang cho onboarding (nội dung video vẫn chưa xác nhận); ngưỡng cảnh báo hoạt động ngắn ban đầu; thông tin cá nhân chỉ trường cần thiết, cho bỏ qua; xóa hoạt động không thùng rác.
- **Không bắt buộc ảnh riêng** cho Loading, Empty, Error, Validation, Dialog khi đã có đặc tả. `ui-gap-report.md` thêm cột trạng thái: các gap chỉ cần văn bản ghi "chấp nhận đặc tả văn bản thay ảnh"; **không gap nào được coi là hoàn thành**.
- Số màn bản nháp GĐ1 giảm từ 12 xuống **10** (SCR-15 và SCR-25 đã có đủ quyết định nghiệp vụ; còn SCR-02, 03, 04, 07, 10, 12, 14, 21, 31, 33). 16 gap P0 GĐ1 vẫn mở.
- Kết quả: **PASS WITH CONDITIONS** (đề xuất AI; không đổi). Điều kiện mục 3 còn nguyên.
- Mức sẵn sàng: **sẵn sàng bắt đầu thiết kế kiến trúc**; **chưa sẵn sàng chốt UI** các màn nháp.
