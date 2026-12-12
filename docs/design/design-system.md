# Design System – Sport Running (phân tích từ ảnh hiện tại)

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Draft; **không phải thiết kế chính thức** |
| Cách đọc | **[Quan sát]** = lấy từ ảnh (màu: đo điểm ảnh; còn lại: nhìn trực tiếp, có thể sai lệch). **[Đề xuất AI]** = giá trị AI đề xuất, chưa duyệt. Kích thước dp là **ước lượng** (ảnh 819×1920 px; giả định chiều rộng thiết bị 360 dp, tức ~2,28 px/dp) |
| Phạm vi ảnh | 35 ảnh màn hình, chỉ **Light**; không ảnh Dark; không ảnh iOS; chỉ tiếng Việt |
| Lưu ý | Chưa chọn công nghệ; token ở đây là tên khái niệm, không gắn framework |

## 1. Màu sắc
| Vai trò | Giá trị | Nguồn | Ghi chú |
|---|---|---|---|
| Primary (nút chính, mục chọn, tab) | **#127043** | [Quan sát] điểm ảnh nút/segmented | Xanh lá đậm |
| Primary đậm (thẻ nổi bật Home, banner) | **#175E37** | [Quan sát] điểm ảnh thẻ 'Sẵn sàng chạy bộ?' | Thẻ nền xanh đậm chữ trắng |
| Nền tint (thẻ, ô số liệu) | **#E9F2EB** | [Quan sát] | Xanh rất nhạt |
| Nền màn | **#FDFDFC – #FEFEFE** (trắng); màn đếm ngược nền xanh phủ bản đồ | [Quan sát] | |
| Accent chọn (hàng đang chọn, tab 'Chạy') | **#E1F8A2** | [Quan sát] | Xanh chanh |
| Cảnh báo/tạm dừng (chip 'Đã tạm dừng') | ≈ **#F7C55D** | [Quan sát] (lượng tử hóa màu) | Vàng hổ phách |
| Nguy hiểm (viền nút 'Giữ để kết thúc', icon dừng) | đỏ (chưa đo) | [Quan sát bằng mắt] | Viền đỏ, nền trắng |
| Bản đồ | nền trắng/xanh rất nhạt; hồ xanh dương; tuyến xanh lá đậm; chấm vị trí xanh dương, chấm tạm dừng xám | [Quan sát bằng mắt] | |
| Chữ chính, chữ phụ | gần đen / xám | [Quan sát bằng mắt] | Độ tương phản chưa đo |
| Tên token | `color.primary`, `color.primary-strong`, `color.surface-tint`, `color.accent`, `color.warning`, `color.danger`, `color.map-route` | [Đề xuất AI] | Chỉ là tên khái niệm |

## 2. Typography
| Vai trò | Quan sát | Đề xuất AI |
|---|---|---|
| Họ chữ | Sans-serif hình học, chữ số đậm lớn [Quan sát bằng mắt]; chưa biết font | Chọn font hỗ trợ 9 ngôn ngữ (Latin, Việt, Nhật, Hàn, Trung) ở bước sau |
| Số liệu chính (quãng đường khi chạy) | Rất lớn, đậm (UI-04: '2,40 km') | ~48 sp đậm |
| Số liệu phụ (thời gian, pace) | Lớn, đậm | ~28 sp |
| Tiêu đề màn | Đậm, ~20–24 | 22 sp |
| Nội dung / nhãn | Thường | 14–16 sp |
| Chú thích | Nhỏ, xám | 12 sp |
| Cỡ chữ lớn của hệ thống | Chưa có ảnh | Bố cục phải cuộn được và không vỡ (NFR-AX-02) |

## 3. Khoảng cách và lưới
| Mục | Quan sát (ước lượng) | Đề xuất AI |
|---|---|---|
| Lề trái/phải màn | ~16 dp | 16 dp |
| Khoảng giữa thẻ | ~12 dp | thang 4/8/12/16/24 dp |
| Đệm trong thẻ | ~12–16 dp | 16 dp |
| Chiều cao nút chính | ~48–52 dp | ≥ 48 dp |
| Vùng chạm tối thiểu | Chưa đo | 48 dp (NFR-AX-04) |
| Thanh điều hướng dưới | 5 mục, mục giữa nổi hình tròn | ~64 dp; 4 mục ở GĐ1 |

## 4. Bo góc và đổ bóng
Thẻ bo ~16–20 dp [Quan sát bằng mắt]; nút chính bo lớn (gần dạng viên thuốc/12–16 dp); chip bo tròn hoàn toàn; ô nhập bo ~12 dp. Bóng nhẹ cho nút nổi và bảng dưới. **[Đề xuất AI]:** thẻ 16, nút 14, chip 999, bottom sheet góc trên 24 dp.

## 5. Thành phần
| Thành phần | Quan sát (ảnh) | Ghi chú / Đề xuất AI |
|---|---|---|
| **Button – Primary** | Nền xanh đậm, chữ trắng, rộng toàn chiều ngang, có icon dẫn đầu (UI-01 'Bắt đầu chạy', UI-04 'Tiếp tục') | Trạng thái disabled/loading chưa có ảnh |
| **Button – Secondary** | Viền xanh, nền trắng ('Cho phép định vị' dạng đặc nhỏ; 'Mở cài đặt thiết bị' viền) | |
| **Button – Destructive** | Viền đỏ + icon dừng ('Giữ để kết thúc', UI-05) kèm ghi chú 'Giữ 2 giây để tránh kết thúc nhầm' | Dùng cho xóa: **[Đề xuất AI]** |
| **Button – Tạm dừng / Khóa (tròn)** | Nút tròn xanh đậm lớn 'Tạm dừng'; nút tròn viền 'Khóa' (UI-04) | |
| **Segmented / Chips** | 'Ngoài trời / Trong nhà' (nền xanh khi chọn); 'Nhẹ nhàng / Ổn định / Nặng'; lọc tuần/tháng/năm | |
| **Card** | Nền tint hoặc trắng viền mờ; số liệu 3 cột (quãng đường, thời gian, pace) | |
| **List row + switch/radio** | Hàng có icon trái, tiêu đề, mô tả, mũi tên; radio chọn nền xanh chanh (UI-10, UI-11); công tắc xanh | |
| **Icon** | Nét outline bo tròn, xanh lá; icon hoạt động (đi bộ, chạy, xe đạp) | Minh họa người chạy ở đầu màn Cài đặt (UI-10…12, 24, 26) |
| **Dialog** | Hộp giữa màn có nút X, ngôi sao đánh giá, nút Tiếp tục + 'Để sau' (UI-35) | Hộp xác nhận xóa/hủy: **chưa có ảnh** |
| **Bottom sheet** | Có thanh kéo và nút X, tiêu đề, chọn Tuần/Tháng/Năm, nút 'Áp dụng' (UI-20); 'Mục tiêu vận động tuần' (UI-22) | Mẫu dùng cho Lọc, Chọn tháng |
| **Navigation – bottom** | 5 mục, mục 'Chạy' nút tròn nổi xanh; nhãn dưới icon; mục đang chọn tô xanh | GĐ1: 4 mục |
| **Navigation – top** | Tiêu đề trái, mũi tên Back, icon phải (chuông, lịch, bánh răng, tìm) | |
| **Form** | Nhãn trên ô; ô bo nhẹ; bộ đếm ký tự '0/500', '0/2000'; trường tùy chọn 'không bắt buộc' | Lỗi validation: **chưa có ảnh** |
| **Map UI** | Bản đồ nền phẳng xanh nhạt, hồ xanh; tuyến xanh đậm; chấm vị trí xanh dương có vòng; nút 'định vị' tròn; nhãn 'Bắt đầu/Kết thúc'; chip 'GPS tốt'/'GPS sẵn sàng'; tuyến tạm dừng chấm xám | Đoạn mất GPS: **chưa có ảnh** |
| **Chart** | Cột xanh (tuần), vòng tròn tiến độ, thanh tiến độ xanh chanh | GĐ2 |
| **Minh họa** | Nhân vật người chạy, giày, huy chương, trophy | Nhất quán phong cách |

## 6. Loading, Empty, Error
| Trạng thái | Có trong ảnh | Ghi chú |
|---|---|---|
| Empty | Có: Lịch sử trống (UI-09: minh họa giày + nút Bắt đầu chạy), Home không dữ liệu (UI-14), Tiến độ trống (UI-19) | Mẫu: minh họa + tiêu đề + mô tả + nút hành động |
| Permission empty | Có: Bản đồ 'Bật vị trí để ghi lộ trình' (UI-02), thẻ 'Bắt đầu theo dõi' (UI-14) | |
| Loading | **Không có** | Skeleton hoặc vòng quay: **[Đề xuất AI]** |
| Error / thử lại | **Không có** | Banner/khối lỗi + nút Thử lại: **[Đề xuất AI]** |
| Validation | **Không có** | Viền đỏ, nhắc dưới ô: **[Đề xuất AI]** |
| Offline / mất GPS | Một phần (chip GPS) | Thiếu trạng thái mất GPS và mất mạng |

## 7. Ngôn ngữ và độ dài chuỗi
Ảnh chỉ có tiếng Việt. Nút ngắn như 'Cấp quyền', 'Tiếp tục'; nhãn tab một từ. **[Đề xuất AI]:** cho phép nhãn xuống hai dòng trên thanh dưới, nút co giãn chiều ngang, không cắt chữ. Màn Ngôn ngữ hiển thị tên ngôn ngữ ở dạng bản ngữ.

## 8. Số liệu và đơn vị hiển thị
Số lớn nhất là quãng đường; tiếp theo thời gian vận động và pace/tốc độ; calo luôn có nhãn 'ước tính'; giá trị không đo được là '--'. Dùng dấu thập phân theo ngôn ngữ.

## 9. Light và Dark (Dark: toàn bộ là Đề xuất AI)
| Token | Light (Quan sát) | Dark (Đề xuất AI, chưa duyệt) |
|---|---|---|
| surface | #FDFDFC | #0F1A14 |
| surface-tint | #E9F2EB | #1A2A21 |
| primary | #127043 | #3FB77A (cần kiểm tra tương phản) |
| primary-strong (thẻ nổi bật) | #175E37 | #1F7A4A |
| accent | #E1F8A2 | #C7E86B (dùng với chữ tối) |
| warning | ≈ #F7C55D | #F2B84A |
| danger | đỏ (chưa đo) | đỏ sáng hơn |
| text | gần đen | gần trắng |
| Bản đồ | nền sáng | cần kiểu bản đồ tối; phụ thuộc nhà cung cấp (Architecture) |
Yêu cầu: mọi màn phải hiển thị đúng ở Light, Dark, System; mặc định System. Ảnh Dark thật sự chưa tồn tại: xem Gap G-01.

## 10. Việc cần xác nhận
1. Font và bộ icon chính thức. 2. Bảng màu chính thức (giá trị trên là đo điểm ảnh, có thể bị nén hình ảnh ảnh hưởng). 3. Kích thước dp chính thức. 4. Trạng thái Loading/Error/Validation/Disabled. 5. Toàn bộ Dark. 6. Kiểm tra độ tương phản.

---
*Hết Design System V0.1.*
