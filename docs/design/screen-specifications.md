# Screen Specifications – Core Tracking (Giai đoạn 1)

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Draft; chưa Human Approved |
| Phạm vi | 33 màn GĐ1 (SCR-01…33). GĐ2–6 chỉ ở `screen-inventory.md` |
| Đầu vào | `screen-inventory.md`, `user-flow.md`, `navigation-map.md`, `design-system.md`, FR V0.3, BR V0.2, AC V0.2 |

## Quy ước
- **Đặc tả bám ảnh**: mô tả dựa trên ảnh hiện tại (UI-xx) cộng quyết định R7, R8.
- **Bản nháp – không chốt**: màn bị ảnh hưởng bởi quyết định nghiệp vụ còn mở; nội dung đề xuất AI được ghi rõ; **không chốt thiết kế** của màn này khi quyết định chưa có. Không màn nào bị chặn làm dừng toàn bộ.
- Mọi hành vi có nhãn "(đề xuất)" hoặc "[Đề xuất AI]" **chưa được Human duyệt**.
- Số liệu ví dụ trong ảnh không phải dữ liệu thật.
- Xác nhận hủy/xóa, ba loại thời gian, '--' cho dữ liệu thiếu, mặc định riêng tư áp dụng cho mọi màn liên quan.


## SCR-01 – Splash

| Mục | Nội dung |
|---|---|
| Mục đích | Nhận diện thương hiệu khi mở ứng dụng. |
| Module / Trạng thái thiết kế | M01 · Thiết kế một phần · Ảnh: UI-36 `img_logo.png` |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Logo `img_logo.png` (832×832) ở giữa; nền theo giao diện; không nút. |
| Dữ liệu hiển thị | Không có. |
| Thao tác người dùng | Không (tự chuyển). |
| Điều hướng | → SCR-02 (lần đầu) / SCR-18 (có phiên dở dang) / SCR-05. |
| Trạng thái giao diện | Chỉ một trạng thái. Không hiển thị chặn quá lâu. |
| Validation | — |
| Ngoại lệ | Khởi động chậm: vẫn hiển thị logo, không treo. |
| FR | FR-M01-01 |
| BR | — |
| AC | AC-01 |
| US | US-M01-01 |
| Ghi chú thiết kế | Thời lượng ≤ 2 giây không chặn [Đề xuất AI]; nền Dark chưa có ảnh. |

## SCR-02 – Onboarding 1

| Mục | Nội dung |
|---|---|
| Mục đích | Giới thiệu ứng dụng lần đầu (trang 1/3). |
| Module / Trạng thái thiết kế | M01 · Thiết kế một phần · Ảnh: UI-37 `onboarding_1.mp4` |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Nội dung video chưa xác nhận (Gap G-22) |
| Thành phần giao diện | Video `onboarding_1.mp4` toàn màn (6 giây, 1080×1920) cộng **lớp văn bản đa ngôn ngữ do ứng dụng cung cấp** [R9]; **chỉ báo trang** 1/3; nút **Tiếp tục**; nút **Bỏ qua**. |
| Dữ liệu hiển thị | Không có. |
| Thao tác người dùng | Tiếp tục; Bỏ qua; vuốt trang [Đề xuất AI]. |
| Điều hướng | Tiếp tục → SCR-03; Bỏ qua → SCR-05. |
| Trạng thái giao diện | Đang tải video; video lỗi → nội dung thay thế (hình tĩnh/tiêu đề) và vẫn có nút. |
| Validation | — |
| Ngoại lệ | Không đăng nhập, không xin quyền. |
| FR | FR-M01-02, FR-M01-03, FR-M01-04, FR-M01-05, FR-M01-06 |
| BR | BR-AL-11, BR-LC-02, BR-LC-07 |
| AC | AC-02, AC-03, AC-04, AC-05, AC-06 |
| US | US-M01-01, US-M01-02, US-M01-03 |
| Ghi chú thiết kế | Quyết định R8: video + nút. Bố cục, văn bản chồng lên video, thời gian tự chạy: Đề xuất AI. Nội dung video chưa được xem. |

## SCR-03 – Onboarding 2

| Mục | Nội dung |
|---|---|
| Mục đích | Trang 2/3. |
| Module / Trạng thái thiết kế | M01 · Thiết kế một phần · Ảnh: UI-38 `onboarding_2.mp4` |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Như SCR-02 |
| Thành phần giao diện | Video `onboarding_2.mp4`; chấm trang 2/3; **Tiếp tục**, **Bỏ qua**. |
| Dữ liệu hiển thị | Không có. |
| Thao tác người dùng | Như SCR-02. |
| Điều hướng | Tiếp tục → SCR-04; Bỏ qua → SCR-05; Back → SCR-02. |
| Trạng thái giao diện | Như SCR-02. |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M01-02, FR-M01-05 |
| BR | BR-LC-07 |
| AC | AC-02, AC-04, AC-06 |
| US | US-M01-01, US-M01-03 |
| Ghi chú thiết kế | Như SCR-02. |

## SCR-04 – Onboarding 3 (Bắt đầu)

| Mục | Nội dung |
|---|---|
| Mục đích | Trang cuối, bắt đầu dùng. |
| Module / Trạng thái thiết kế | M01 · Thiết kế một phần · Ảnh: UI-39 `onboarding_3.mp4` |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Như SCR-02 |
| Thành phần giao diện | Video `onboarding_3.mp4`; chấm trang 3/3; nút **Bắt đầu**. |
| Dữ liệu hiển thị | Không có. |
| Thao tác người dùng | Bắt đầu. |
| Điều hướng | → SCR-05; Back → SCR-03. |
| Trạng thái giao diện | Như SCR-02. |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M01-02, FR-M01-05, FR-M01-07 |
| BR | BR-AL-11 |
| AC | AC-02, AC-03, AC-04, AC-06, AC-08 |
| US | US-M01-01, US-M01-03 |
| Ghi chú thiết kế | Như SCR-02. Không hiển thị lại sau khi hoàn tất (AC-03). |

## SCR-05 – Trang chủ GĐ1 (tối thiểu)

| Mục | Nội dung |
|---|---|
| Mục đích | Điểm vào chính; bắt đầu nhanh và xem hoạt động gần nhất (GĐ1 tối thiểu). |
| Module / Trạng thái thiết kế | M06 · Thiết kế một phần · Ảnh: UI-13, UI-14 (nền, cần lược bỏ) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Tiêu đề 'Hôm nay' + ngày; thẻ nổi bật 'Sẵn sàng chạy bộ?' + nút Bắt đầu chạy (mẫu UI-13); mục 'Buổi chạy gần nhất' với thẻ hoạt động hoặc trạng thái trống; thanh điều hướng 4 mục. **Không** có thẻ bước chân, hoạt động tuần, chuông nhắc nhở, Streak (thuộc GĐ2). |
| Dữ liệu hiển thị | Hoạt động gần nhất: tên, giờ, quãng đường, thời gian, pace. |
| Thao tác người dùng | Bắt đầu chạy; chạm thẻ gần nhất; 'Xem tất cả' → Lịch sử; chuyển tab. |
| Điều hướng | → SCR-06; SCR-23; SCR-19; các tab. |
| Trạng thái giao diện | Có dữ liệu; chưa có dữ liệu (nhắn 'Chưa có buổi chạy nào' + nút); loading; lỗi đọc + Thử lại; có phiên dở dang → SCR-18 trước. |
| Validation | — |
| Ngoại lệ | Phiên dở dang phải hiện trước (AC-41). |
| FR | FR-M06-01, FR-M06-02, FR-M06-03, FR-M06-04, FR-M06-05, FR-M06-06, FR-M06-07, FR-M06-08, FR-M06-09 |
| BR | BR-AL-05, BR-AL-11 |
| AC | AC-41, AC-61, AC-62, AC-63, AC-64, AC-65 |
| US | US-M06-01, US-M06-02, US-M06-03, US-M06-04 |
| Ghi chú thiết kế | Dựa UI-13/14 (đã có) nhưng cần lược bỏ nội dung GĐ2 (Gap G-03). |

## SCR-06 – Chọn hoạt động

| Mục | Nội dung |
|---|---|
| Mục đích | Chọn loại hoạt động và chế độ. |
| Module / Trạng thái thiết kế | M03 · Thiết kế một phần · Ảnh: UI-02 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Ba lựa chọn Đi bộ / Chạy bộ / Đạp xe (UI-02); chuyển Ngoài trời/Trong nhà; nút Bắt đầu; bản đồ nền hoặc khối 'Bật vị trí' nếu chưa có quyền. Mục 'Mục tiêu, âm thanh và thêm' chỉ giữ phần GĐ1 (luyện tập tự do). |
| Dữ liệu hiển thị | Loại hoạt động đã chọn (ghi nhớ lần trước: Đề xuất AI). |
| Thao tác người dùng | Chọn loại; chọn chế độ; Bắt đầu; 'Cho phép định vị'. |
| Điều hướng | → SCR-07; thiếu quyền vị trí → SCR-32. |
| Trạng thái giao diện | Đã có quyền; chưa có quyền (thẻ 'Bật vị trí'); thiết bị thiếu GPS/cảm biến (chế độ bị vô hiệu + giải thích); đã có phiên → đưa về phiên. |
| Validation | Không bắt đầu phiên thứ hai. |
| Ngoại lệ | Thiết bị thiếu GPS. |
| FR | FR-M03-01, FR-M03-02, FR-M03-31, FR-M03-26 |
| BR | BR-AL-02, BR-GM-01, BR-IN-01 |
| AC | AC-14, AC-15, AC-40, AC-63 |
| US | US-M03-01, US-M03-15 |
| Ghi chú thiết kế | UI-02 có 3 hoạt động nhưng chưa có công tắc Ngoài trời/Trong nhà (U-3, U-5) – công tắc nằm ở UI-01 (Gap G-05). |

## SCR-07 – Chuẩn bị ghi

| Mục | Nội dung |
|---|---|
| Mục đích | Xác nhận sẵn sàng trước khi ghi. |
| Module / Trạng thái thiết kế | M03 · Thiết kế một phần · Ảnh: UI-01 |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Ngưỡng Auto Pause chưa quyết (OD-03) |
| Thành phần giao diện | Tiêu đề 'Chuẩn bị chạy'; chip trạng thái GPS ('GPS sẵn sàng'); bản đồ với vị trí; chuyển Ngoài trời/Trong nhà; hàng 'Mục tiêu: Chạy tự do'; công tắc **Hướng dẫn giọng nói**; công tắc **Tự động tạm dừng**; nút **Bắt đầu chạy**. Bỏ thẻ 'Hôm nay… bước/mục tiêu 10.000' (GĐ2). |
| Dữ liệu hiển thị | Trạng thái GPS; loại hoạt động. |
| Thao tác người dùng | Đổi chế độ; bật/tắt giọng nói và Auto Pause; Bắt đầu. |
| Điều hướng | → SCR-08; Back → SCR-06. |
| Trạng thái giao diện | GPS đang định vị (chờ); GPS sẵn sàng; GPS yếu/tắt (nhắc bật); Trong nhà (không GPS). |
| Validation | — |
| Ngoại lệ | GPS tắt: nhắc bật hoặc chọn Trong nhà. |
| FR | FR-M03-02, FR-M03-03, FR-M03-04, FR-M03-05, FR-M03-11 |
| BR | BR-AL-10, BR-GM-01, BR-IN-01 |
| AC | AC-15, AC-16, AC-17, AC-18, AC-25 |
| US | US-M03-01, US-M03-02, US-M03-03, US-M03-04 |
| Ghi chú thiết kế | **Mâu thuẫn:** ảnh có Auto Pause BẬT, quyết định mặc định TẮT (Gap G-04). Ngôn ngữ giọng nói chưa quyết (RE-13). |

## SCR-08 – Đếm ngược

| Mục | Nội dung |
|---|---|
| Mục đích | Đếm ngược 3-2-1 trước khi ghi. |
| Module / Trạng thái thiết kế | M03 · Đã có thiết kế · Ảnh: UI-03 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Vòng tiến trình + số lớn; dòng 'Bắt đầu hành trình của bạn.'; nút **Hủy**; nền xanh phủ bản đồ. |
| Dữ liệu hiển thị | Số đếm. |
| Thao tác người dùng | Hủy. |
| Điều hướng | Hủy → SCR-07; hết → SCR-09/10. |
| Trạng thái giao diện | Một trạng thái. |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M03-06 |
| BR | — |
| AC | AC-19 |
| US | US-M03-05 |
| Ghi chú thiết kế | Đã có thiết kế (UI-03). |

## SCR-09 – Đang ghi Ngoài trời

| Mục | Nội dung |
|---|---|
| Mục đích | Theo dõi buổi ghi Ngoài trời theo thời gian thực. |
| Module / Trạng thái thiết kế | M03 · Đã có thiết kế · Ảnh: UI-04 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Chip 'GPS tốt'; bản đồ + tuyến + chấm vị trí + nút định vị; **quãng đường** rất lớn; **thời gian vận động**; **pace TB** (chạy bộ, đi bộ) hoặc **tốc độ** (đạp xe); nhãn 'Chạy tự do'; nút tròn **Tạm dừng**; nút **Khóa**. |
| Dữ liệu hiển thị | Quãng đường, thời gian vận động, pace/tốc độ (đơn vị theo cài đặt). |
| Thao tác người dùng | Tạm dừng; Khóa/mở khóa; định vị lại bản đồ. |
| Điều hướng | → SCR-11; Back hệ thống: không thoát phiên. |
| Trạng thái giao diện | Đang ghi; GPS yếu/mất → SCR-12; mạng mất (bản đồ nền trống); màn hình khóa app (chạm không tác dụng). |
| Validation | Pace '--' khi quãng đường = 0 (AC-23). |
| Ngoại lệ | Mất GPS, thu hồi quyền, ghi nền. |
| FR | FR-M03-07, FR-M03-08, FR-M03-09, FR-M03-13, FR-M03-21, FR-M03-22, FR-M03-27, FR-M03-28, FR-M03-25, FR-XM02-01, FR-XM02-02, FR-XM02-03, FR-XM02-07 |
| BR | BR-DM-01…06, BR-GM-02…05, BR-AL-01, 02 |
| AC | AC-20, AC-21, AC-22, AC-23, AC-24, AC-27, AC-38, AC-39, AC-73 |
| US | US-M03-06, US-M03-07, US-M03-08, US-M03-09, US-M03-14, US-M03-15, US-XM02-01 |
| Ghi chú thiết kế | Ảnh UI-04 là chạy bộ; đi bộ/đạp xe cần biến thể nhãn (Gap G-06). |

## SCR-10 – Đang ghi Trong nhà

| Mục | Nội dung |
|---|---|
| Mục đích | Ghi Trong nhà không GPS. |
| Module / Trạng thái thiết kế | M03 · Chưa có thiết kế · Ảnh: (không có) |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Điều kiện Trong nhà ước tính hợp lý chưa quyết (RE-7) |
| Thành phần giao diện | Không bản đồ, không tuyến. Hiển thị **thời gian vận động** lớn; ô quãng đường/calo/pace chỉ hiện khi có ước tính hợp lý, nếu không là '--'; nút Tạm dừng, Khóa. |
| Dữ liệu hiển thị | Thời gian; chỉ số ước tính nếu có. |
| Thao tác người dùng | Như SCR-09. |
| Điều hướng | → SCR-11. |
| Trạng thái giao diện | Đang ghi; thiếu cảm biến/quyền (giải thích, chỉ thời gian). |
| Validation | Không tạo số liệu giả. |
| Ngoại lệ | Cảm biến không đủ. |
| FR | FR-M03-19, FR-M03-30, FR-M03-09, FR-M03-13, FR-XM02-05 |
| BR | BR-IN-01…06, BR-DM-06 |
| AC | AC-24, AC-27, AC-33, AC-34, AC-35 |
| US | US-M03-08, US-M03-09, US-M03-12, US-XM02-02 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-07). Điều kiện 'ước tính hợp lý' chưa quyết (RE-7) nên chỉ là bản nháp. |

## SCR-11 – Tạm dừng

| Mục | Nội dung |
|---|---|
| Mục đích | Tạm dừng và quyết định tiếp theo. |
| Module / Trạng thái thiết kế | M03 · Đã có thiết kế · Ảnh: UI-05 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Chip vàng 'Đã tạm dừng'; bản đồ (Ngoài trời) tuyến hiện tại; dòng 'Nghỉ một chút nhé'; 3 chỉ số (quãng đường, thời gian, nhịp độ); nút **Tiếp tục**; nút viền đỏ **Giữ để kết thúc** (giữ 2 giây); ghi chú chống chạm nhầm. |
| Dữ liệu hiển thị | Quãng đường, thời gian vận động, nhịp độ; (thêm) thời gian tạm dừng [Đề xuất AI]. |
| Thao tác người dùng | Tiếp tục; giữ để kết thúc; Hủy buổi tập (qua menu hoặc nút, có xác nhận) [Đề xuất AI vị trí]. |
| Điều hướng | → SCR-09/10; → SCR-15/13; → SCR-16. |
| Trạng thái giao diện | Tạm dừng tay; tạm dừng tự động (nếu bật); Trong nhà (không bản đồ). |
| Validation | — |
| Ngoại lệ | Hủy cần xác nhận. |
| FR | FR-M03-09, FR-M03-10, FR-M03-12, FR-M03-14 |
| BR | BR-AL-04, BR-AL-08, BR-DM-02 |
| AC | AC-24, AC-26, AC-28 |
| US | US-M03-08, US-M03-09, US-M03-10 |
| Ghi chú thiết kế | Đã có thiết kế (UI-05). Nút Hủy trong lúc tạm dừng và hiển thị thời gian tạm dừng: bổ sung. |

## SCR-12 – Mất GPS khi đang ghi (trạng thái)

| Mục | Nội dung |
|---|---|
| Mục đích | Báo mất hoặc yếu GPS khi đang ghi. |
| Module / Trạng thái thiết kế | M03 · Chưa có thiết kế · Ảnh: (không có) |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Ngưỡng GPS nhiễu chưa quyết (BR-GM-03); khung hiển thị chốt được |
| Thành phần giao diện | Banner/chip trên SCR-09: 'Tín hiệu GPS yếu/mất'; thời gian vẫn chạy; đoạn thiếu đánh dấu trên tuyến (nét đứt) [Đề xuất AI]; nút ẩn. |
| Dữ liệu hiển thị | Trạng thái GPS. |
| Thao tác người dùng | Không bắt buộc. |
| Điều hướng | Tự biến mất khi GPS trở lại. |
| Trạng thái giao diện | GPS yếu; GPS mất; phục hồi. |
| Validation | — |
| Ngoại lệ | Không nội suy tuyến; không cộng quãng đường đoạn thiếu. |
| FR | FR-M03-20, FR-M03-29, FR-M02-07, FR-M02-08 |
| BR | BR-GM-02…04 |
| AC | AC-12, AC-13, AC-36, AC-37 |
| US | US-M02-05, US-M02-06, US-M03-13 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-08). Chỉ có chip 'GPS tốt'. |

## SCR-13 – Hoàn thành buổi chạy (tóm tắt)

| Mục | Nội dung |
|---|---|
| Mục đích | Tóm tắt sau khi kết thúc. |
| Module / Trạng thái thiết kế | M03 · Đã có thiết kế · Ảnh: UI-06 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Cúp + 'Hoàn thành buổi chạy' + ngày giờ; bản đồ tuyến có nhãn Bắt đầu/Kết thúc; 3 chỉ số (quãng đường; **thời gian di chuyển**; pace TB), và **tổng thời gian**; thẻ động viên; nút **Tiếp tục để lưu**; nút **Hủy bỏ**. |
| Dữ liệu hiển thị | Quãng đường, thời gian vận động, tổng thời gian, pace/tốc độ, calo ước tính (hoặc '--'). |
| Thao tác người dùng | Tiếp tục để lưu; Hủy bỏ. |
| Điều hướng | → SCR-14; → SCR-16; quá ngắn → SCR-15. |
| Trạng thái giao diện | Ngoài trời; Trong nhà (không bản đồ, ô '--'); thiếu thông tin cá nhân (calo '--' + nhắc bổ sung → SCR-31). |
| Validation | — |
| Ngoại lệ | Dữ liệu thiếu hiển thị '--'. |
| FR | FR-M03-12, FR-M03-16, FR-M03-14, FR-XM02-05, FR-XM02-06 |
| BR | BR-DM-02, BR-DM-06, BR-CAL-01, 03, 05, BR-IN-03 |
| AC | AC-26, AC-28, AC-34, AC-59 |
| US | US-M03-09, US-M03-10, US-M03-11, US-XM02-02 |
| Ghi chú thiết kế | UI-06 đủ cho Ngoài trời. Biến thể Trong nhà và calo '--' chưa có ảnh (Gap G-09). Hiện chưa có calo trong ảnh. |

## SCR-14 – Lưu hoạt động

| Mục | Nội dung |
|---|---|
| Mục đích | Đặt tên, cảm nhận, ghi chú, ảnh và lưu. |
| Module / Trạng thái thiết kế | M03 · Đã có thiết kế · Ảnh: UI-07 |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Giới hạn ký tự/ảnh chưa duyệt (OD-14); phần còn lại chốt được |
| Thành phần giao diện | Bản đồ thu nhỏ; 3 chỉ số; ô **Tên hoạt động**; ngày giờ; cảm nhận (Nhẹ nhàng/Ổn định/Nặng); **Ghi chú** (bộ đếm 0/500); **Thêm ảnh**; hàng quyền riêng tư (mặc định 'Chỉ mình tôi'); nút **Lưu hoạt động**; dòng 'Bạn có thể chia sẻ sau khi lưu.' |
| Dữ liệu hiển thị | Tên mặc định đề xuất (loại + buổi trong ngày); số liệu. |
| Thao tác người dùng | Sửa tên/ghi chú; chọn cảm nhận; thêm ảnh; đổi quyền riêng tư; Lưu. |
| Điều hướng | → SCR-19 hoặc SCR-23; lỗi → SCR-17; Back → SCR-13. |
| Trạng thái giao diện | Bình thường; đang lưu (nút loading); lỗi validation; lỗi lưu. |
| Validation | Tên và ghi chú: độ dài/ký tự hợp lệ; đề xuất tên ≤ 60, ghi chú ≤ 500, ảnh ≤ 1 (chưa duyệt). |
| Ngoại lệ | Lỗi lưu không mất dữ liệu. |
| FR | FR-M03-17, FR-M03-18, FR-M03-32, FR-XM01-03 |
| BR | BR-AL-03, BR-AL-06, BR-AL-09 |
| AC | AC-30, AC-31, AC-66, AC-76 |
| US | US-M03-11, US-XM01-02 |
| Ghi chú thiết kế | UI-07 đủ bố cục. Trạng thái lỗi/validation chưa có ảnh (Gap G-10). Hàng 'Chỉ mình tôi': ở GĐ1 chỉ thông báo, chưa có tùy chọn khác. |

## SCR-15 – Hộp thoại hoạt động quá ngắn

| Mục | Nội dung |
|---|---|
| Mục đích | Cảnh báo hoạt động quá ngắn. |
| Module / Trạng thái thiết kế | M03 · Chưa có thiết kế · Ảnh: (không có) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Hộp thoại cảnh báo: tiêu đề, giải thích (dưới 60 giây hoặc Ngoài trời đo được dưới 100 m), nút **Bỏ** và **Vẫn lưu** (bố cục nút: Đề xuất AI). |
| Dữ liệu hiển thị | Số liệu buổi ngắn. |
| Thao tác người dùng | Bỏ; Vẫn lưu. |
| Điều hướng | Vẫn lưu → SCR-14; Bỏ → SCR-05. |
| Trạng thái giao diện | — |
| Validation | Ngưỡng ban đầu đã chốt [R9]: dưới 60 giây hoặc Ngoài trời đo được dưới 100 m; Trong nhà hoặc thiếu GPS chỉ xét thời gian; đánh giá lại khi kiểm thử. |
| Ngoại lệ | — |
| FR | FR-M03-15 |
| BR | BR-AL-07 |
| AC | AC-29 |
| US | US-M03-10 |
| Ghi chú thiết kế | Chưa có ảnh (Gap G-11): đặc tả văn bản được chấp nhận thay ảnh [R9]; gap chưa đóng cho tới khi thiết kế được duyệt. |

## SCR-16 – Hộp thoại xác nhận hủy hoạt động

| Mục | Nội dung |
|---|---|
| Mục đích | Xác nhận hủy buổi tập. |
| Module / Trạng thái thiết kế | M03 · Chưa có thiết kế · Ảnh: (không có; nút Hủy bỏ ở UI-06) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Hộp thoại: 'Hủy buổi tập?', nêu dữ liệu sẽ không được lưu; nút **Hủy buổi tập** (nguy hiểm) và **Tiếp tục**. |
| Dữ liệu hiển thị | — |
| Thao tác người dùng | Xác nhận hủy; Không hủy. |
| Điều hướng | Xác nhận → SCR-05; không → màn trước. |
| Trạng thái giao diện | — |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M03-14 |
| BR | BR-AL-08 |
| AC | AC-28 |
| US | US-M03-10 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-12). Quyết định R8: có xác nhận. |

## SCR-17 – Lỗi lưu hoạt động

| Mục | Nội dung |
|---|---|
| Mục đích | Báo lỗi khi lưu. |
| Module / Trạng thái thiết kế | M03 · Chưa có thiết kế · Ảnh: (không có) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Khối lỗi trên SCR-14: thông báo, nút **Thử lại**; dữ liệu giữ nguyên. |
| Dữ liệu hiển thị | — |
| Thao tác người dùng | Thử lại; Bỏ. |
| Điều hướng | Quay lại SCR-14. |
| Trạng thái giao diện | Lỗi lưu; thử lại đang chạy. |
| Validation | — |
| Ngoại lệ | Bộ nhớ đầy [Đề xuất AI]. |
| FR | FR-M03-24 |
| BR | BR-AL-06 |
| AC | AC-32 |
| US | US-M03-17 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-10). |

## SCR-18 – Khôi phục hoạt động dở dang

| Mục | Nội dung |
|---|---|
| Mục đích | Khôi phục hoạt động dở dang. |
| Module / Trạng thái thiết kế | M03 · Chưa có thiết kế · Ảnh: (không có) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Hộp thoại hoặc màn: 'Bạn có hoạt động chưa hoàn tất' kèm thời gian, quãng đường đã ghi; ba nút **Tiếp tục**, **Lưu**, **Bỏ**. |
| Dữ liệu hiển thị | Tóm tắt phiên dở dang. |
| Thao tác người dùng | Tiếp tục; Lưu; Bỏ (xác nhận). |
| Điều hướng | Tiếp tục → SCR-09/10; Lưu → SCR-14; Bỏ → SCR-05. |
| Trạng thái giao diện | Khôi phục đủ; khôi phục một phần (báo rõ). |
| Validation | — |
| Ngoại lệ | Dữ liệu hỏng một phần: lưu phần hợp lệ. |
| FR | FR-M03-23, FR-M06-09 |
| BR | BR-AL-05 |
| AC | AC-41, AC-42 |
| US | US-M03-16, US-M06-04 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-13). Quyết định R7. |

## SCR-19 – Lịch sử

| Mục | Nội dung |
|---|---|
| Mục đích | Xem lại hoạt động theo tháng. |
| Module / Trạng thái thiết kế | M04 · Đã có thiết kế · Ảnh: UI-08 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Tiêu đề 'Lịch sử'; **chọn tháng**; nút **Bộ lọc**; 3 ô tổng hợp tháng (buổi, quãng đường, thời gian); danh sách nhóm theo ngày; thẻ: tên, giờ, 'Ngoài trời/Trong nhà', bản đồ mini, quãng đường, thời gian, pace. |
| Dữ liệu hiển thị | Tổng hợp tháng; danh sách hoạt động. |
| Thao tác người dùng | Chọn tháng; mở bộ lọc; chạm thẻ. |
| Điều hướng | → SCR-22; SCR-21; SCR-23. |
| Trạng thái giao diện | Có dữ liệu; loading; lỗi; trống → SCR-20; lọc không kết quả. |
| Validation | — |
| Ngoại lệ | Hoạt động Trong nhà không có bản đồ mini. |
| FR | FR-M04-01, FR-M04-02, FR-M04-06, FR-M04-05 |
| BR | BR-HI-01, BR-HI-06, BR-HI-07 |
| AC | AC-43, AC-45 |
| US | US-M04-01, US-M04-02 |
| Ghi chú thiết kế | UI-08 đủ; thẻ Trong nhà và thẻ đạp xe (tốc độ) cần biến thể. |

## SCR-20 – Lịch sử – trống

| Mục | Nội dung |
|---|---|
| Mục đích | Trạng thái chưa có hoạt động. |
| Module / Trạng thái thiết kế | M04 · Đã có thiết kế · Ảnh: UI-09 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Minh họa giày; 'Chưa có buổi chạy nào'; mô tả; nút **Bắt đầu chạy**; tổng hợp 0. |
| Dữ liệu hiển thị | — |
| Thao tác người dùng | Bắt đầu chạy. |
| Điều hướng | → SCR-06. |
| Trạng thái giao diện | Một trạng thái. |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M04-04 |
| BR | — |
| AC | AC-45 |
| US | US-M04-02 |
| Ghi chú thiết kế | Đã có thiết kế (UI-09). Cần phân biệt 'lọc không có kết quả' (Gap G-14). |

## SCR-21 – Bộ lọc lịch sử

| Mục | Nội dung |
|---|---|
| Mục đích | Lọc lịch sử. |
| Module / Trạng thái thiết kế | M04 · Chưa có thiết kế · Ảnh: (không có; nút Bộ lọc ở UI-08) |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Tiêu chí lọc chưa duyệt (OD-18) |
| Thành phần giao diện | Bottom sheet: chọn **loại hoạt động** (Tất cả, Đi bộ, Chạy bộ, Đạp xe, [Trong nhà/Ngoài trời]); nút **Áp dụng**, **Xóa bộ lọc**. |
| Dữ liệu hiển thị | Bộ lọc hiện hành. |
| Thao tác người dùng | Chọn; Áp dụng; Xóa. |
| Điều hướng | → SCR-19. |
| Trạng thái giao diện | Có/không có bộ lọc. |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M04-03 |
| BR | BR-HI-07 |
| AC | AC-44 |
| US | US-M04-02 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-15). Tiêu chí đề xuất AI (OD-18). |

## SCR-22 – Chọn tháng

| Mục | Nội dung |
|---|---|
| Mục đích | Chọn tháng. |
| Module / Trạng thái thiết kế | M04 · Thiết kế một phần · Ảnh: UI-20 (mẫu bottom sheet tuần/tháng/năm) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Bottom sheet theo mẫu 'Chọn thời gian' (UI-20): thanh kéo, X, lưới tháng, nút Áp dụng. |
| Dữ liệu hiển thị | Tháng đang chọn. |
| Thao tác người dùng | Chọn; Áp dụng. |
| Điều hướng | → SCR-19. |
| Trạng thái giao diện | — |
| Validation | Không chọn tương lai [Đề xuất AI]. |
| Ngoại lệ | — |
| FR | FR-M04-03, FR-M04-06 |
| BR | — |
| AC | AC-43, AC-44 |
| US | US-M04-01, US-M04-02 |
| Ghi chú thiết kế | Tái dùng mẫu UI-20 (đã có); chỉ cần nhãn tháng/năm. |

## SCR-23 – Chi tiết hoạt động

| Mục | Nội dung |
|---|---|
| Mục đích | Xem chi tiết một hoạt động. |
| Module / Trạng thái thiết kế | M04 · Chưa có thiết kế · Ảnh: (không có; U-21) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Bản đồ/tuyến (Ngoài trời); tên; ngày giờ; chỉ số: quãng đường, thời gian vận động, tổng thời gian, pace/tốc độ, calo ước tính hoặc '--'; cảm nhận; ghi chú; ảnh; quyền riêng tư; menu **Sửa**, **Xóa**. |
| Dữ liệu hiển thị | Toàn bộ dữ liệu hoạt động. |
| Thao tác người dùng | Sửa; Xóa; Back. |
| Điều hướng | → SCR-24; SCR-25; SCR-19. |
| Trạng thái giao diện | Có tuyến; không tuyến (Trong nhà); có đoạn thiếu GPS đánh dấu. |
| Validation | — |
| Ngoại lệ | Dữ liệu thiếu '--'. |
| FR | FR-M04-07, FR-M04-12, FR-M04-13, FR-XM02-04 |
| BR | BR-HI-02, 03, 06; BR-DM-02, 06; BR-IN-04 |
| AC | AC-35, AC-46, AC-50, AC-51, AC-74 |
| US | US-M04-03, US-M04-06, US-XM02-02 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-16, U-21). Dựng từ bố cục SCR-13 và SCR-14. |

## SCR-24 – Sửa tên và ghi chú

| Mục | Nội dung |
|---|---|
| Mục đích | Sửa tên và ghi chú. |
| Module / Trạng thái thiết kế | M04 · Chưa có thiết kế · Ảnh: (không có; dựa UI-07) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Form như SCR-14 (chỉ tên, ghi chú); nút **Lưu**, **Hủy**. |
| Dữ liệu hiển thị | Tên, ghi chú hiện có. |
| Thao tác người dùng | Sửa; Lưu; Hủy. |
| Điều hướng | → SCR-23. |
| Trạng thái giao diện | Bình thường; lỗi validation; lưu. |
| Validation | Như SCR-14. |
| Ngoại lệ | Số liệu không đổi. |
| FR | FR-M04-08, FR-M04-09, FR-M03-32 |
| BR | BR-HI-02 |
| AC | AC-31, AC-47 |
| US | US-M03-11, US-M04-04 |
| Ghi chú thiết kế | Chưa có ảnh; bố cục tái dùng SCR-14. |

## SCR-25 – Hộp thoại xác nhận xóa

| Mục | Nội dung |
|---|---|
| Mục đích | Xác nhận xóa hoạt động. |
| Module / Trạng thái thiết kế | M04 · Chưa có thiết kế · Ảnh: (không có) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Hộp thoại: 'Xóa hoạt động?'; nêu hệ quả (cập nhật thống kê và dữ liệu liên quan; không khôi phục được); nút **Xóa** (nguy hiểm), **Hủy**. |
| Dữ liệu hiển thị | Tên hoạt động. |
| Thao tác người dùng | Xóa; Hủy. |
| Điều hướng | Xóa → SCR-19; Hủy → SCR-23. |
| Trạng thái giao diện | — |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M04-10, FR-M04-11 |
| BR | BR-HI-03, BR-HI-04 |
| AC | AC-48, AC-49, AC-81, AC-85 |
| US | US-M04-05 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-17). Không thùng rác ở phiên bản đầu [R9]; chi tiết xóa đồng bộ/bản sao/bài đăng ở `sync-strategy.md`. |

## SCR-26 – Cài đặt GĐ1

| Mục | Nội dung |
|---|---|
| Mục đích | Cài đặt ứng dụng GĐ1 (rút gọn). |
| Module / Trạng thái thiết kế | M05 · Thiết kế một phần · Ảnh: UI-27 (nền, cần tách theo U-22) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Danh sách nhóm: **Thông tin cá nhân**, **Ngôn ngữ**, **Đơn vị đo**, **Giao diện**, **Quyền truy cập**, (đề xuất) **Xóa dữ liệu**, **Xem lại giới thiệu**; phiên bản ứng dụng. Không có Premium, đăng nhập, cộng đồng, mục tiêu, nhắc nhở. |
| Dữ liệu hiển thị | Giá trị hiện hành mỗi mục (ví dụ 'Tiếng Việt', 'km - kg'). |
| Thao tác người dùng | Chạm mục. |
| Điều hướng | → SCR-27…33. |
| Trạng thái giao diện | — |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M05-01, FR-M05-14, FR-M05-15 |
| BR | BR-LC-01…05 |
| AC | AC-52, AC-57, AC-60 |
| US | US-M05-01, US-M05-06 |
| Ghi chú thiết kế | UI-27 là nền nhưng trộn nhiều mục GĐ3–6 (U-22; Gap G-18). |

## SCR-27 – Đơn vị đo

| Mục | Nội dung |
|---|---|
| Mục đích | Chọn đơn vị đo. |
| Module / Trạng thái thiết kế | M05 · Đã có thiết kế · Ảnh: UI-10 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Minh họa; 3 nhóm radio: Quãng đường (km/mi), Cân nặng (kg/lb), Chiều cao (cm / ft và in); câu 'Thay đổi đơn vị không làm thay đổi dữ liệu đã lưu'; nút **Lưu thay đổi**. |
| Dữ liệu hiển thị | Đơn vị hiện hành. |
| Thao tác người dùng | Chọn; Lưu thay đổi. |
| Điều hướng | → SCR-26. |
| Trạng thái giao diện | Chưa thay đổi (nút disabled [Đề xuất AI]); đã thay đổi. |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M05-02, FR-M05-03, FR-M05-04, FR-M05-05 |
| BR | BR-DM-05, BR-LC-05 |
| AC | AC-51, AC-53 |
| US | US-M05-02 |
| Ghi chú thiết kế | Đã có thiết kế (UI-10). |

## SCR-28 – Ngôn ngữ

| Mục | Nội dung |
|---|---|
| Mục đích | Chọn ngôn ngữ. |
| Module / Trạng thái thiết kế | M05 · Đã có thiết kế · Ảnh: UI-11 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Ô tìm; danh sách radio: Theo thiết bị, Tiếng Việt, English, Español, Français, Deutsch, Português (Brasil), 日本語, 한국어, 中文 (giản thể); nút **Áp dụng**. |
| Dữ liệu hiển thị | Ngôn ngữ hiện hành. |
| Thao tác người dùng | Tìm; chọn; Áp dụng. |
| Điều hướng | → SCR-26; áp dụng ngay. |
| Trạng thái giao diện | Bình thường; không có kết quả tìm. |
| Validation | — |
| Ngoại lệ | Ngôn ngữ hệ thống ngoài 9 → English. |
| FR | FR-M05-06, FR-M05-07, FR-M05-08 |
| BR | BR-LC-01…03 |
| AC | AC-54, AC-55 |
| US | US-M05-03 |
| Ghi chú thiết kế | Đã có thiết kế (UI-11). Nhãn Português và 中文 cần ghi rõ biến thể (Brasil, giản thể). |

## SCR-29 – Giao diện Light/Dark/System

| Mục | Nội dung |
|---|---|
| Mục đích | Chọn Light/Dark/System. |
| Module / Trạng thái thiết kế | M05 · Chưa có thiết kế · Ảnh: (không có; hàng 'Giao diện: Sáng' ở UI-27) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Danh sách radio: **Theo hệ thống** (mặc định), Sáng, Tối; nút Áp dụng hoặc áp dụng ngay. |
| Dữ liệu hiển thị | Giao diện hiện hành. |
| Thao tác người dùng | Chọn. |
| Điều hướng | → SCR-26. |
| Trạng thái giao diện | 3 trạng thái; áp dụng không chớp. |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M05-09, FR-M05-10 |
| BR | BR-LC-04 |
| AC | AC-56 |
| US | US-M05-04 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-19); mẫu theo SCR-28. |

## SCR-30 – Quyền truy cập

| Mục | Nội dung |
|---|---|
| Mục đích | Xem và quản lý quyền. |
| Module / Trạng thái thiết kế | M02 · Đã có thiết kế · Ảnh: UI-12 |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Ba thẻ: Hoạt động thể chất, Vị trí, Thông báo; mỗi thẻ có mô tả, trạng thái ('Chưa cấp quyền'/'Đã cấp') và nút **Cấp quyền**; ghi chú; nút **Mở cài đặt thiết bị**. |
| Dữ liệu hiển thị | Trạng thái từng quyền. |
| Thao tác người dùng | Cấp quyền; Mở cài đặt thiết bị. |
| Điều hướng | → hộp quyền hệ thống / cài đặt hệ thống. |
| Trạng thái giao diện | Đã cấp; chưa cấp; bị từ chối vĩnh viễn (chỉ mở cài đặt). |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-M02-05, FR-M02-06 |
| BR | BR-PV-02 |
| AC | AC-09, AC-11 |
| US | US-M02-02, US-M02-04 |
| Ghi chú thiết kế | Đã có thiết kế (UI-12). Trạng thái 'Đã cấp' và 'Từ chối vĩnh viễn' chưa có ảnh. |

## SCR-31 – Thông tin cá nhân

| Mục | Nội dung |
|---|---|
| Mục đích | Thiết lập hoặc sửa thông tin cá nhân (không cần đăng nhập). |
| Module / Trạng thái thiết kế | M05 · Chưa có thiết kế · Ảnh: (không có; hàng ở UI-27) |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Trường dữ liệu và khoảng hợp lệ chưa duyệt (RE-20) |
| Thành phần giao diện | Form chỉ gồm trường **cần thiết để tính chỉ số**: **Cân nặng**, **Chiều cao** (đơn vị theo cài đặt); (đề xuất) năm sinh, giới tính (tùy chọn); **cho phép Bỏ qua và bổ sung sau** [R9]; câu giải thích 'dùng để ước tính calo'; nút **Lưu**. |
| Dữ liệu hiển thị | Giá trị đã lưu. |
| Thao tác người dùng | Nhập; Lưu; Bỏ qua. |
| Điều hướng | → SCR-26; từ nhắc calo ở SCR-13/23. |
| Trạng thái giao diện | Chưa nhập; đã nhập; lỗi. |
| Validation | Giá trị trong khoảng hợp lệ (chưa duyệt). |
| Ngoại lệ | Thiếu thông tin → calo '--'. |
| FR | FR-M05-11, FR-M05-12, FR-M05-14 |
| BR | BR-AS-05, BR-WT-01, BR-WT-04, BR-CAL-03 |
| AC | AC-52, AC-57, AC-58, AC-59 |
| US | US-M05-01, US-M05-05 |
| Ghi chú thiết kế | **Chưa có ảnh** (Gap G-20). Nguồn cân nặng thống nhất với Theo dõi cân nặng GĐ2 (R7). |

## SCR-32 – Giải thích quyền theo ngữ cảnh

| Mục | Nội dung |
|---|---|
| Mục đích | Giải thích rồi xin quyền theo ngữ cảnh. |
| Module / Trạng thái thiết kế | M02 · Thiết kế một phần · Ảnh: UI-02 (thẻ 'Bật vị trí' là mẫu một phần) |
| Trạng thái đặc tả | Đặc tả bám ảnh/quyết định đã chốt |
| Thành phần giao diện | Khối/hộp: icon, lý do cần quyền, nút **Cho phép** (mở hộp hệ thống), **Để sau**; mẫu: thẻ 'Bật vị trí để ghi lộ trình' (UI-02). |
| Dữ liệu hiển thị | Loại quyền. |
| Thao tác người dùng | Cho phép; Để sau. |
| Điều hướng | Cho phép → hộp hệ thống; Để sau → màn trước. |
| Trạng thái giao diện | Chưa có quyền; bị từ chối; từ chối vĩnh viễn (dẫn tới cài đặt). |
| Validation | — |
| Ngoại lệ | Từ chối: chức năng liên quan hạn chế, phần khác vẫn dùng. |
| FR | FR-M02-01, FR-M02-02, FR-M02-03, FR-M02-04, FR-M02-09, FR-XM01-05 |
| BR | BR-PV-02, BR-GM-01 |
| AC | AC-07, AC-08, AC-10, AC-71 |
| US | US-M02-01, US-M02-02, US-M02-03 |
| Ghi chú thiết kế | Một phần (UI-02): chỉ vị trí. Thiếu hoạt động thể chất và thông báo (Gap G-21). |

## SCR-33 – Xóa dữ liệu trên thiết bị

| Mục | Nội dung |
|---|---|
| Mục đích | Xóa toàn bộ dữ liệu trên thiết bị (đề xuất). |
| Module / Trạng thái thiết kế | XM-01 · Chưa có thiết kế · Ảnh: (không có) |
| Trạng thái đặc tả | **Bản nháp – không chốt:** Đề xuất AI chưa duyệt (OD-13) |
| Thành phần giao diện | Hàng trong Cài đặt; hộp thoại xác nhận nêu rõ không hoàn tác; nút **Xóa tất cả**, **Hủy**. |
| Dữ liệu hiển thị | — |
| Thao tác người dùng | Xác nhận. |
| Điều hướng | → SCR-26 / SCR-01. |
| Trạng thái giao diện | — |
| Validation | — |
| Ngoại lệ | — |
| FR | FR-XM01-06 |
| BR | BR-PV-08 |
| AC | AC-69 |
| US | US-XM01-04 |
| Ghi chú thiết kế | **Chưa có ảnh**, đề xuất AI chưa duyệt (OD-13); có thể bỏ khỏi GĐ1 mà không ảnh hưởng luồng chính. |

---
*Hết Screen Specifications V0.1.*
