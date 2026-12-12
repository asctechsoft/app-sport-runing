# Functional Requirements – Sport Running

## 1. Document Information

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.4** (kế thừa V0.3, V0.2, V0.1; ID giữ nguyên; thêm quyết định R9) |
| Trạng thái | **Draft – đầu vào được Human chấp nhận; chưa tự động phê duyệt các yêu cầu Proposed và Pending** |
| Đầu vào | `PRD.md` V1.1, `business-context.md` V1.3, `open-questions.md` V1.3, quyết định Human R7, R8 và R9 |
| Product Owner | Human |
| Ưu tiên làm rõ | **Giai đoạn 1 – Core Tracking**; giai đoạn 2–6 giữ mức tổng thể |
| Thay đổi V0.4 | Áp dụng R9: ngưỡng cảnh báo hoạt động ngắn (60 giây / 100 m ngoài trời, ban đầu), không ngưỡng quãng đường cho Trong nhà/thiếu GPS; onboarding có lớp văn bản đa ngôn ngữ và chỉ báo trang; thông tin cá nhân chỉ trường cần thiết, cho phép bỏ qua; Auto Pause ngưỡng qua kiểm thử; xóa hoạt động không thùng rác. Không thêm FR mới |
| Thay đổi V0.3 | Áp dụng R8 (hủy sau xác nhận, hoạt động quá ngắn, ba loại thời gian, onboarding Tiếp tục/Bỏ qua/Bắt đầu, lọc lịch sử, thông tin cá nhân không cần đăng nhập, Trong nhà không tuyến đường giả). Đối chiếu 28 vấn đề tại `requirement-quality-gate.md` mục 8. Không thêm FR mới |
| Thay đổi V0.2 | Áp dụng quyết định R7; đóng OD đã được trả lời; thêm 7 FR mới (FR-M02-09, FR-M03-29…32, FR-M04-13, FR-XM01-11); hợp nhất 2 FR trùng (FR-M05-13, FR-XM01-10, giữ ID); thêm mục 2.6 (phạm vi Core Tracking) |

> Tài liệu **không** chứa công nghệ, thiết kế CSDL/API hay code. Ngưỡng và hành vi chưa được Human quyết định là Proposed hoặc Pending.

## 2. Quy ước

### 2.1 Trạng thái yêu cầu
| Trạng thái | Ý nghĩa |
|---|---|
| **Confirmed** | Có căn cứ trực tiếp từ quyết định Human (R1–R7, HR-1…HR-10), PRD hoặc Business Context. Chi tiết còn mở được nêu trong dòng đó. |
| **Proposed** | Đề xuất AI kèm lý do; **chưa phải yêu cầu chính thức**. |
| **Pending** | Cần Human hoặc bước sau quyết định. |
| **Merged** | Trùng với yêu cầu khác; giữ ID để truy vết, không tính là yêu cầu độc lập. |

### 2.2 Cấu trúc
Mỗi dòng: ID (`FR-<Module>-<nn>`), tên, Actor, mô tả và hành vi, điều kiện bắt đầu, dữ liệu/kết quả, ngoại lệ và lỗi, ưu tiên (P0/P1/P2, sơ bộ), giai đoạn, phụ thuộc, nguồn, Open Question, trạng thái.

### 2.3 Actor
ND = Người dùng (gồm khách chưa đăng nhập); HT = Hệ thống; QTV = Quản trị viên nội dung; PO = Product Owner / người chịu trách nhiệm phát hành.

### 2.4 Mã nguồn
`R1…R7`: quyết định Human; `HR-x`: Human Review PRD; `PRD-xx`; `UI-xx`; `U-x`: UI Gap; `RE-x`, `L-x`, `OD-xx`, `D-x`; `BR-…`: Business Rules; `[AI]`: đề xuất AI.

### 2.5 Tài liệu liên quan
`non-functional-requirements.md`, `user-stories.md`, `business-rules/business-rules.md`, `acceptance-criteria.md`, `traceability-matrix.md`, `requirement-quality-gate.md`.

### 2.6 Phạm vi Core Tracking (giai đoạn 1) – ranh giới
**Trong phạm vi build GĐ1:** Splash, onboarding (3 video); Home tối thiểu; Cài đặt rút gọn (ngôn ngữ 9 + theo thiết bị, đơn vị, giao diện Light/Dark/System, quyền truy cập, thông tin cá nhân); chọn hoạt động (đi bộ, chạy bộ, đạp xe); ghi Ngoài trời (GPS) và Trong nhà (không GPS); luyện tập tự do; tạm dừng, tiếp tục, kết thúc, hủy; mất GPS, mất mạng, nền, khôi phục; lưu hoạt động (mặc định riêng tư); lịch sử, chi tiết, sửa tên/ghi chú, xóa; quãng đường, thời gian, pace/tốc độ, calo ước tính; yêu cầu quyền riêng tư và dữ liệu; không bắt buộc đăng nhập.
**Không thuộc build GĐ1 (không hiển thị):** đếm bước hằng ngày, Tiến độ, mục tiêu, Streak, nhắc nhở, cân nặng (GĐ2); tài khoản, sao lưu (GĐ3); cộng đồng (GĐ4); Premium, quảng cáo, phân tích nâng cao, GPX (GĐ5); góp ý trong ứng dụng, trợ giúp, điều khoản, chính sách hoàn thiện (GĐ6).
**Dữ liệu GĐ1 phải đủ cho GĐ5:** xem FR-XM02-08.

## 3. Yêu cầu chức năng theo module

### M01 – First-run: Splash & Onboarding

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M01-01 | Hiển thị Splash | ND | Khi mở ứng dụng, hiển thị màn Splash dùng tài nguyên `img_logo.png`. Tài nguyên: Confirmed (R4). Bố cục, hiệu ứng, thời lượng: Proposed (hiển thị ngắn rồi chuyển tiếp, không chặn người dùng khi đã sẵn sàng). | Mở ứng dụng từ trạng thái chưa chạy | Không tạo dữ liệu; chuyển sang onboarding (lần đầu) hoặc Home | Khởi tạo thất bại/chậm: hiện thông báo lỗi và cho thử lại | P1 | 1 | — | R4 OQ-23; BC 8.6 | RE-15, OD-10 | Proposed |
| FR-M01-02 | Onboarding lần đầu | ND | Lần mở đầu tiên hiển thị onboarding gồm **3 video hiện có** kèm **lớp văn bản đa ngôn ngữ do ứng dụng cung cấp**, **chỉ báo trang**, nút **Tiếp tục** (trang 1–2), **Bỏ qua** (trang 1–2) và **Bắt đầu** (trang cuối) [R8, R9]. Nội dung hình/chữ bên trong video chưa được xác nhận. | Lần đầu mở ứng dụng, sau Splash | Ghi nhận đã xem onboarding; không tạo hoạt động | Video không phát được: hiển thị hình/nội dung thay thế và cho tiếp tục | P1 | 1 | FR-M01-01 | R5 HR-7; PRD-05 | OD-10 (bố cục); RE-13 (nội dung video) | Confirmed |
| FR-M01-03 | Không lặp onboarding | ND | Các lần mở sau không hiển thị onboarding; có thể xem lại từ Cài đặt. | Đã hoàn tất hoặc bỏ qua onboarding | Cờ đã xem onboarding | Dữ liệu cờ bị mất: onboarding hiển thị lại, không gây lỗi | P2 | 1 | FR-M01-02 | [AI] | OD-10 | Proposed |
| FR-M01-04 | Nội dung onboarding phù hợp build | ND | Nội dung onboarding trong build GĐ1 không giới thiệu tính năng chưa triển khai (mục tiêu, bước chân thuộc GĐ2). | Onboarding hiển thị | Nội dung đã rà soát | Video có nội dung vượt phạm vi: thay hoặc che phần đó | P1 | 1 | FR-M01-02 | PRD-05; R6 (không hiển thị chức năng chưa triển khai) | RE-15 | Proposed |
| FR-M01-05 | Ngôn ngữ onboarding | ND | Văn bản onboarding hiển thị theo ngôn ngữ đang chọn; video gốc có chữ tiếng Anh. | Onboarding hiển thị | Văn bản đã bản địa hóa | Thiếu bản dịch: dùng English | P1 | 1 | FR-M05-06 | R4 X-1; BC 8.6 | RE-13, OD-09 | Pending |
| FR-M01-06 | Không yêu cầu đăng nhập | ND | Onboarding và luồng khởi đầu không bắt buộc đăng nhập. | Lần đầu mở ứng dụng | Người dùng vào Home ở trạng thái chưa đăng nhập | — | P0 | 1 | — | R5 HR-4; CR-04 | — | Confirmed |
| FR-M01-07 | Điều hướng sau onboarding | ND | Sau onboarding, người dùng tới Home tối thiểu; quyền được xin theo ngữ cảnh khi cần, **không xin tất cả cùng lúc** [R7]. | Kết thúc hoặc bỏ qua onboarding | Màn Home | — | P1 | 1 | FR-M06-02 | R5 HR-3, HR-7 | RE-15 | Proposed |

### M02 – Permissions & Access

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M02-01 | Giải thích trước khi xin quyền | ND | Trước khi hệ điều hành hiển thị hộp xin quyền, ứng dụng nêu rõ mục đích và dữ liệu thu thập. | Chức năng cần quyền được kích hoạt lần đầu | Người dùng hiểu mục đích; không thu dữ liệu trước khi cấp quyền | Người dùng chọn Để sau: giữ trạng thái chưa cấp, không chặn các chức năng khác | P0 | 1 | FR-XM01-01 | R2/R3 C-3; UI-12 | RE-9 | Confirmed |
| FR-M02-02 | Xin quyền vị trí | ND | **Xin quyền vị trí theo ngữ cảnh**: khi người dùng bắt đầu hoạt động Ngoài trời lần đầu [R7]. | Bắt đầu Ngoài trời lần đầu, chưa có quyền | Trạng thái quyền vị trí | Từ chối: xem FR-M02-06 | P0 | 1 | FR-M02-01 | BC 8.3 GĐ1 | — | Confirmed |
| FR-M02-03 | Xin quyền hoạt động thể chất | ND | Xin quyền hoạt động thể chất **theo ngữ cảnh** khi chức năng cần cảm biến này (Trong nhà dùng cảm biến, đếm bước GĐ2) [R7]. | Chức năng cần cảm biến được kích hoạt, chưa có quyền | Trạng thái quyền | Từ chối: chức năng liên quan khả dụng hạn chế, có thông báo | P1 | 1 | FR-M02-01 | BC 8.3 GĐ1; UI-19 | — | Confirmed |
| FR-M02-04 | Xin quyền thông báo | ND | Xin quyền thông báo **theo ngữ cảnh** (thông báo phiên đang ghi; nhắc nhở GĐ2) [R7]. | Chức năng cần thông báo, chưa có quyền | Trạng thái quyền | Từ chối: ghi nhận vẫn hoạt động, không có thông báo | P1 | 1 | FR-M02-01 | BC 8.3 GĐ1; UI-12 | — | Confirmed |
| FR-M02-05 | Xem trạng thái quyền và mở cài đặt hệ thống | ND | Màn Quyền truy cập hiển thị trạng thái từng quyền và đường dẫn mở cài đặt hệ thống để thay đổi. | Mở Cài đặt > Quyền truy cập | Trạng thái hiện hành, cập nhật khi quay lại ứng dụng | Không mở được cài đặt: hiện hướng dẫn thủ công | P0 | 1 | FR-M05-01 | UI-12; BC 8.3 | — | Confirmed |
| FR-M02-06 | Xử lý từ chối quyền vị trí | ND | Khi từ chối, không bắt đầu ghi Ngoài trời; thông báo lý do; gợi ý mở cài đặt hoặc dùng Trong nhà. | Quyền vị trí bị từ chối hoặc 'không hỏi lại' | Không tạo hoạt động | Từ chối vĩnh viễn: dẫn tới cài đặt hệ thống | P0 | 1 | FR-M02-02 | [AI] | OD-11 | Proposed |
| FR-M02-07 | Quyền khi ghi nền | ND | Xác định mức quyền tối thiểu cho ghi nhận khi màn hình tắt hoặc ứng dụng ở nền, và cách thông báo cho người dùng. | Ghi nhận Ngoài trời | Mức quyền được ghi trong đặc tả | Quyền không đủ: cảnh báo và hướng dẫn | P0 | 1 | FR-M02-02 | BC risk; PRD 9.2 | RE-9, OD-12 | Pending |
| FR-M02-08 | Quyền bị thu hồi khi đang ghi | ND | Nếu quyền bị thu hồi khi đang ghi, ứng dụng phát hiện, cảnh báo, giữ dữ liệu đã có và cho phép lưu hoặc bỏ. | Đang ghi, quyền bị thu hồi | Hoạt động có dữ liệu đến thời điểm mất quyền | Mất quyền làm hoạt động trống: cho phép bỏ | P1 | 1 | FR-M03-07 | [AI] | — | Proposed |
| FR-M02-09 | Xin quyền theo ngữ cảnh | HT | Chỉ xin quyền khi chức năng cần dùng; không xin tất cả quyền một cách không cần thiết [R7]. | Chức năng cần quyền được kích hoạt | Quyền được xin tối thiểu | — | P0 | 1 | FR-M02-01 | R7 | — | Confirmed |

### M03 – Activity Recording (GPS & Trong nhà)

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M03-01 | Chọn loại hoạt động | ND | Người dùng chọn đi bộ, chạy bộ hoặc đạp xe. Không hỗ trợ xe máy. | Mở màn chọn hoạt động từ Home hoặc nút Chạy | Loại hoạt động của phiên | Chưa chọn: không cho bắt đầu | P0 | 1 | FR-M06-03 | R2 OQ-04; R3 | — | Confirmed |
| FR-M03-02 | Chọn chế độ Ngoài trời / Trong nhà | ND | Người dùng chọn Ngoài trời (GPS) hoặc Trong nhà (không GPS) trước khi bắt đầu. | Đã chọn loại hoạt động | Chế độ của phiên | Chế độ Ngoài trời mà thiếu quyền: FR-M02-06 | P0 | 1 | FR-M03-01 | R3 Trong nhà; UI-01 | RE-7 | Confirmed |
| FR-M03-03 | Trạng thái GPS trước khi bắt đầu | ND | Chế độ Ngoài trời hiển thị trạng thái tín hiệu GPS (đang định vị, sẵn sàng) trước khi bắt đầu. | Chế độ Ngoài trời, có quyền vị trí | Trạng thái định vị | GPS tắt/yếu: nhắc bật; cho phép bắt đầu khi người dùng chấp nhận chờ | P0 | 1 | FR-M02-02 | UI-01, UI-02 | OD-02 | Proposed |
| FR-M03-04 | Luyện tập tự do | ND | GĐ1 chỉ hỗ trợ luyện tập tự do: không đặt mục tiêu quãng đường, thời gian hoặc calo cho buổi. | Bắt đầu hoạt động | Phiên không có mục tiêu | — | P0 | 1 | FR-M03-01 | R6 PRD-07 | RE-18 | Confirmed |
| FR-M03-05 | Tùy chọn trước khi chạy | ND | Tùy chọn hướng dẫn giọng nói (ngôn ngữ giọng nói: Pending) và tự động tạm dừng. **Tự động tạm dừng mặc định tắt [R7].** | Màn chuẩn bị | Cấu hình của phiên | Giọng nói chưa có cho ngôn ngữ: dùng ngôn ngữ dự phòng | P2 | 1 | FR-M05-06 | UI-01 | RE-13 | Proposed |
| FR-M03-06 | Đếm ngược | ND | Hiển thị đếm ngược 3-2-1 trước khi bắt đầu ghi. | Chọn Bắt đầu | Phiên bắt đầu ghi sau đếm ngược | Hủy khi đang đếm: quay lại màn chuẩn bị | P2 | 1 | FR-M03-03 | UI-03 | — | Proposed |
| FR-M03-07 | Bắt đầu ghi Ngoài trời | ND | Bắt đầu ghi lộ trình, thời gian, quãng đường bằng GPS. | Đã chọn hoạt động, chế độ Ngoài trời, quyền đủ | Phiên đang ghi; mốc thời gian bắt đầu | Chưa có tín hiệu GPS: cho chờ hoặc bắt đầu và cảnh báo | P0 | 1 | FR-M03-02, FR-M02-02 | PROVIDED; R2 | — | Confirmed |
| FR-M03-08 | Hiển thị số liệu trực tiếp | ND | Trong khi ghi, hiển thị quãng đường, thời gian, pace (chạy bộ, đi bộ) hoặc tốc độ (đạp xe), và tuyến đường trên bản đồ (Ngoài trời). | Phiên đang ghi | Số liệu cập nhật liên tục | Bản đồ nền không tải được (mất Internet): vẫn hiển thị số liệu và tuyến | P0 | 1 | FR-M03-07 | PROVIDED; UI-04 | — | Confirmed |
| FR-M03-09 | Tạm dừng | ND | Tạm dừng ghi; thời gian và quãng đường ngừng cộng; ghi mốc tạm dừng. | Phiên đang ghi | Phiên ở trạng thái tạm dừng; mốc tạm dừng | — | P0 | 1 | FR-M03-07 | UI-05 | — | Confirmed |
| FR-M03-10 | Tiếp tục | ND | Tiếp tục ghi sau tạm dừng; ghi mốc tiếp tục; không tính quãng đường trong lúc tạm dừng. | Phiên tạm dừng | Phiên đang ghi | Mất GPS tại thời điểm tiếp tục: xem FR-M03-19 | P0 | 1 | FR-M03-09 | UI-05 | — | Confirmed |
| FR-M03-11 | Tự động tạm dừng | ND | Tự động tạm dừng **mặc định tắt** [R7, R9]; khi người dùng bật, tự tạm dừng nếu đứng yên và tự tiếp tục khi di chuyển. **Ngưỡng kỹ thuật phải xác định qua đánh giá và kiểm thử** (chưa có giá trị). | Tùy chọn bật; đang ghi Ngoài trời | Mốc tạm dừng/tiếp tục tự động | Nhận biết sai: người dùng có thể tiếp tục thủ công | P2 | 1 | FR-M03-07 | UI-01 | OD-03 (ngưỡng, kiểm thử) | Confirmed |
| FR-M03-12 | Kết thúc hoạt động | ND | Kết thúc ghi bằng thao tác giữ nút (theo thiết kế); sau đó hiển thị tóm tắt. | Phiên đang ghi hoặc tạm dừng | Phiên đã kết thúc; mốc kết thúc | Thao tác ngắn không kết thúc: tránh kết thúc nhầm | P0 | 1 | FR-M03-07 | UI-04, UI-05 | — | Proposed |
| FR-M03-13 | Khóa màn hình ứng dụng | ND | Khóa thao tác trên màn hình ghi để tránh chạm nhầm; mở khóa bằng thao tác rõ ràng. | Đang ghi | Trạng thái khóa | — | P2 | 1 | FR-M03-07 | UI-04 | — | Proposed |
| FR-M03-14 | Hủy hoạt động | ND | Người dùng có thể hủy buổi tập **sau khi xác nhận**; sau hủy không lưu dữ liệu [R8]. Thiết kế UI-06 có 'Hủy bỏ'. | Đang ghi, tạm dừng hoặc ở màn kết thúc | Phiên bị bỏ; không lưu dữ liệu | Xác nhận bị hủy: giữ phiên | P1 | 1 | FR-M03-12 | [AI] | — | Confirmed |
| FR-M03-15 | Hoạt động quá ngắn | ND | Hoạt động **dưới 60 giây**, hoặc hoạt động **Ngoài trời đo được dưới 100 m**, phải có **cảnh báo**; người dùng **vẫn có thể quyết định lưu** [R9]. Đây là **ngưỡng nghiệp vụ ban đầu, cần đánh giá lại khi kiểm thử**. **Không áp dụng ngưỡng quãng đường** cho hoạt động Trong nhà hoặc khi không đủ dữ liệu GPS (chỉ xét thời gian). | Kết thúc hoạt động | Quyết định lưu/bỏ | — | P1 | 1 | FR-M03-12 | [AI] | OD-01 (đánh giá lại khi kiểm thử) | Confirmed |
| FR-M03-16 | Màn hoàn thành | ND | Sau khi kết thúc, hiển thị tóm tắt: tuyến đường (Ngoài trời), quãng đường, thời gian, pace/tốc độ, calo ước tính. | Hoạt động đã kết thúc | Số liệu tóm tắt | Calo chưa tính được (thiếu thông tin cá nhân): FR-XM02-06 | P0 | 1 | FR-M03-12, FR-XM02 | UI-06 | RE-4, OD-06 | Confirmed |
| FR-M03-17 | Lưu hoạt động | ND | Lưu hoạt động với tên, cảm nhận (Nhẹ nhàng/Ổn định/Nặng), ghi chú, ảnh và quyền riêng tư. Quyền riêng tư mặc định là riêng tư. | Ở màn lưu | Hoạt động được lưu và hiện trong lịch sử | Lưu lỗi: FR-M03-24 | P0 | 1 | FR-M03-16 | UI-07; R5 HR-6 | OD-14 | Confirmed |
| FR-M03-18 | Tên hoạt động mặc định | ND | Hệ thống đề xuất tên mặc định (ví dụ theo loại và buổi trong ngày); người dùng sửa được. | Ở màn lưu | Tên hiển thị | Tên rỗng: dùng tên mặc định | P2 | 1 | FR-M03-17 | UI-07 | OD-14 | Proposed |
| FR-M03-19 | Ghi nhận Trong nhà | ND | Chế độ Trong nhà **không dùng GPS**. Chỉ hiển thị chỉ số đo được hoặc ước tính hợp lý từ cảm biến; **nếu không đủ dữ liệu chỉ ghi thời gian**; **không tạo tuyến đường, quãng đường hoặc calo giả** [R7, R8]. Loại cảm biến và độ tin cậy tối thiểu: Pending (BR-IN-05). | Chọn chế độ Trong nhà | Phiên Trong nhà, không có tuyến đường | Thiếu cảm biến cần thiết: thông báo, cho dùng thời gian | P0 | 1 | FR-M03-02 | R3 | RE-7 | Confirmed |
| FR-M03-20 | Mất tín hiệu GPS khi đang ghi | ND | Khi mất hoặc yếu GPS: **giữ thời gian hoạt động, đánh dấu đoạn thiếu dữ liệu, không tự nội suy tuyến đường chưa được xác minh** [R7]; cảnh báo người dùng. | Đang ghi Ngoài trời | Phiên giữ dữ liệu hợp lệ; đoạn thiếu được đánh dấu | Mất lâu: gợi ý kết thúc hoặc chờ | P0 | 1 | FR-M03-07 | [AI]; risk GPS | — | Confirmed |
| FR-M03-21 | Tắt màn hình/khóa thiết bị khi đang ghi | ND | Ghi nhận tiếp tục khi màn hình tắt hoặc thiết bị bị khóa. | Đang ghi | Phiên không bị gián đoạn | Hệ điều hành hạn chế: cảnh báo, hướng dẫn cấu hình | P0 | 1 | FR-M02-07 | PRD 9.2 hoạt động nền | RE-9, OD-12 | Proposed |
| FR-M03-22 | Ứng dụng chạy nền hoặc bị hệ điều hành dừng | ND | Khi ở nền, phiên tiếp tục và có chỉ báo phiên đang ghi. Nếu hệ điều hành dừng ứng dụng, dữ liệu đã ghi không bị mất. | Đang ghi | Dữ liệu phiên được giữ định kỳ | Dừng đột ngột: FR-M03-23 | P0 | 1 | FR-M02-07 | PRD 9.2; R-5 | OD-04, OD-12 | Proposed |
| FR-M03-23 | Khôi phục hoạt động chưa hoàn tất | ND | Khi app bị dừng bất thường, khôi phục từ dữ liệu đã lưu **trong giới hạn hệ điều hành**; khi mở lại cho người dùng chọn **Tiếp tục, Lưu hoặc Bỏ** [R7]. | Có phiên dở dang | Hoạt động được lưu hoặc bỏ có chủ ý | Dữ liệu hỏng: lưu phần hợp lệ, báo rõ | P0 | 1 | FR-M03-22 | [AI] | OD-12 (giới hạn nền) | Confirmed |
| FR-M03-24 | Lỗi khi lưu | ND | Nếu lưu lỗi (ví dụ thiếu bộ nhớ), không mất dữ liệu phiên, hiển thị lỗi và cho thử lại. | Lưu hoạt động | Dữ liệu phiên còn nguyên | — | P0 | 1 | FR-M03-17 | [AI] | — | Proposed |
| FR-M03-25 | Mất Internet | ND | **Mất Internet vẫn ghi nhận và lưu hoạt động cục bộ** [R7]; phần cần mạng (bản đồ nền) hiển thị trạng thái phù hợp. | Không có kết nối | Chức năng cốt lõi hoạt động | Bản đồ nền thiếu: hiển thị tuyến trên nền trống | P0 | 1 | — | R5 HR-4 (không cần đăng nhập) | — | Confirmed |
| FR-M03-26 | Một phiên ghi tại một thời điểm | ND | Không cho bắt đầu phiên mới khi đang có phiên đang ghi hoặc dở dang. | Có phiên chưa kết thúc | Chỉ một phiên đang hoạt động | — | P1 | 1 | FR-M03-23 | [AI] | — | Proposed |
| FR-M03-27 | Pace và tốc độ theo hoạt động | ND | **Chạy bộ và đi bộ ưu tiên pace; đạp xe ưu tiên tốc độ** [R7]. | Hiển thị số liệu | Đơn vị theo cài đặt | — | P1 | 1 | FR-XM02-03 | [AI] | — | Confirmed |
| FR-M03-28 | Thời gian di chuyển và tổng thời gian | ND | Phân biệt **tổng thời gian buổi tập, thời gian vận động và thời gian tạm dừng**; **thời gian tạm dừng không tính vào thời gian vận động** [R8]. Thời gian vận động dùng để tính pace trung bình. | Hiển thị số liệu | Hai giá trị thời gian | — | P1 | 1 | FR-M03-08 | UI X-6 | — | Confirmed |
| FR-M03-29 | Điểm GPS không hợp lệ | HT | Điểm GPS bất thường hoặc độ chính xác thấp không đưa vào tính quãng đường; ngưỡng: Pending. | Đang ghi Ngoài trời | Quãng đường không bị sai lệch bởi điểm nhiễu | — | P1 | 1 | FR-M03-07 | R-5; BR-GM-03 | RE-9 | Pending |
| FR-M03-30 | Trong nhà thiếu dữ liệu: chỉ ghi thời gian | HT | Khi không đủ dữ liệu ước tính, hoạt động Trong nhà chỉ có thời gian; quãng đường và calo hiển thị '--' [R7]. | Phiên Trong nhà | Hoạt động chỉ có thời gian | — | P0 | 1 | FR-M03-19 | R7 | — | Confirmed |
| FR-M03-31 | Thiết bị thiếu GPS hoặc cảm biến | ND | Nếu thiết bị thiếu GPS hoặc cảm biến cần thiết, chế độ liên quan bị vô hiệu hóa kèm giải thích. | Mở màn chọn chế độ | — | — | P1 | 1 | FR-M03-02 | [AI] | — | Proposed |
| FR-M03-32 | Kiểm tra dữ liệu khi lưu | ND | Tên và ghi chú được kiểm tra độ dài/ký tự hợp lệ; dữ liệu không hợp lệ không được lưu và có thông báo. | Lưu hoặc sửa | Dữ liệu hợp lệ | Dữ liệu không hợp lệ: báo lỗi tại trường, giữ nội dung đã nhập | P1 | 1 | FR-M03-17 | [AI] | OD-14 | Proposed |

### M04 – Activity History & Session Review

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M04-01 | Danh sách lịch sử theo tháng | ND | Hiển thị các hoạt động theo tháng, kèm tổng số buổi, quãng đường, thời gian của tháng. | Mở tab Lịch sử | Danh sách và tổng hợp tháng | Dữ liệu rất lớn: tải dần | P0 | 1 | FR-M03-17 | UI-08 | — | Confirmed |
| FR-M04-02 | Thẻ hoạt động | ND | Mỗi thẻ gồm tên, giờ, loại, Ngoài trời/Trong nhà, bản đồ thu nhỏ (nếu có), quãng đường, thời gian, pace. | Có hoạt động | Thẻ hiển thị đúng đơn vị | Hoạt động Trong nhà: không có bản đồ | P0 | 1 | FR-M04-01 | UI-08 | — | Confirmed |
| FR-M04-03 | Lọc lịch sử | ND | Lịch sử hỗ trợ lọc [R8]. Tiêu chí lọc **do AI đề xuất, chưa duyệt:** loại hoạt động, khoảng thời gian (tháng). | Có hoạt động | Danh sách đã lọc | Không có kết quả: trạng thái rỗng | P2 | 1 | FR-M04-01 | UI-08 | OD-18 (tiêu chí) | Confirmed |
| FR-M04-04 | Trạng thái chưa có dữ liệu | ND | Khi chưa có hoạt động, hiển thị trạng thái rỗng, hướng dẫn bắt đầu hoạt động. | Chưa có hoạt động | Màn rỗng | — | P0 | 1 | — | UI-09 | — | Confirmed |
| FR-M04-05 | Trạng thái loading và lỗi | ND | Hiển thị loading khi đọc lịch sử; nếu đọc lỗi, hiển thị lỗi và cho thử lại. | Mở Lịch sử | — | Lỗi đọc: không mất dữ liệu | P1 | 1 | FR-M04-01 | [AI] | — | Proposed |
| FR-M04-06 | Sắp xếp | ND | Hoạt động sắp theo thời gian mới nhất trước. | Mở Lịch sử | Thứ tự nhất quán | — | P2 | 1 | FR-M04-01 | [AI] | — | Proposed |
| FR-M04-07 | Xem chi tiết hoạt động | ND | Mở chi tiết: tuyến đường trên bản đồ (Ngoài trời), các chỉ số, loại, thời điểm, tên, ghi chú, quyền riêng tư. | Chọn một hoạt động | Màn chi tiết | Hoạt động Trong nhà: không có tuyến đường | P0 | 1 | FR-M04-02 | R5 HR-8 (PRD-06) | U-21 | Confirmed |
| FR-M04-08 | Sửa tên | ND | Sửa tên hoạt động và lưu. | Ở chi tiết | Tên mới hiển thị mọi nơi | Tên rỗng: dùng tên mặc định | P0 | 1 | FR-M04-07 | R5 HR-8 | — | Confirmed |
| FR-M04-09 | Sửa ghi chú | ND | Sửa hoặc xóa ghi chú. | Ở chi tiết | Ghi chú mới | — | P0 | 1 | FR-M04-07 | R5 HR-8 | — | Confirmed |
| FR-M04-10 | Xóa hoạt động | ND | Xóa hoạt động **phải có xác nhận**; sau xóa **cập nhật thống kê, mục tiêu, Streak và dữ liệu liên quan** [R7, R9]. **Không có thùng rác ở phiên bản đầu** [R9]. Chi tiết xóa dữ liệu đồng bộ, bản sao và bài đăng cộng đồng: phải đặc tả (BR-HI-08, sync-strategy). | Ở chi tiết | Hoạt động bị xóa khỏi lịch sử | Xóa lỗi: giữ nguyên hoạt động | P0 | 1 | FR-M04-07 | R5 HR-8 | RE-19 (xóa đồng bộ/bản sao/bài đăng) | Confirmed |
| FR-M04-11 | Hệ quả của sửa/xóa lên thống kê | HT | Sau sửa/xóa, thống kê, mục tiêu, Streak (GĐ2), bài đăng (GĐ4) phải nhất quán [R7]. Quy tắc chi tiết: Business Rules (BR-HI, BR-GS, BR-CM). | Sau sửa/xóa | Dữ liệu nhất quán | — | P0 | 1 | FR-M04-10 | R5 HR-8; CR-02 | RE-19 | Confirmed |
| FR-M04-12 | Hiển thị đơn vị | ND | Mọi số liệu hiển thị theo đơn vị đã chọn; đổi đơn vị không làm thay đổi dữ liệu gốc. | Hiển thị | Giá trị quy đổi | — | P0 | 1 | FR-M05-02 | R2/R3; CR-02f | — | Confirmed |
| FR-M04-13 | Giá trị không khả dụng | ND | Chỉ số không đo hoặc không ước tính được hiển thị '--', không hiển thị 0 hoặc số giả [R7]. | Hiển thị hoạt động | — | — | P0 | 1 | FR-M03-30 | R7 | — | Proposed |

### M05 – Settings, Localization & Appearance

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M05-01 | Màn Cài đặt rút gọn | ND | Cài đặt GĐ1 gồm: ngôn ngữ, đơn vị, giao diện, quyền truy cập, thông tin cá nhân. Không hiển thị mục chưa triển khai. | Mở tab Cài đặt | Các mục GĐ1 | — | P0 | 1 | FR-M06-01 | R5 HR-3; R6 PRD-04 | U-19, U-22 | Confirmed |
| FR-M05-02 | Đơn vị khoảng cách | ND | Chọn km hoặc mi. | Ở Cài đặt | Cài đặt đơn vị | — | P0 | 1 | FR-M05-01 | R2 OQ-11 | — | Confirmed |
| FR-M05-03 | Đơn vị cân nặng | ND | Chọn kg hoặc lb. | Ở Cài đặt | Cài đặt đơn vị | — | P0 | 1 | FR-M05-01 | R2 OQ-11 | — | Confirmed |
| FR-M05-04 | Đơn vị chiều cao | ND | Chọn cm hoặc ft và in. | Ở Cài đặt | Cài đặt đơn vị | — | P0 | 1 | FR-M05-01 | R3 | — | Confirmed |
| FR-M05-05 | Đơn vị mặc định lần đầu | HT | Lần đầu chọn đơn vị mặc định theo khu vực/thiết bị; người dùng đổi được. | Lần đầu mở | Đơn vị ban đầu | Không xác định: dùng hệ mét | P2 | 1 | FR-M05-02 | [AI] | — | Proposed |
| FR-M05-06 | Chọn ngôn ngữ | ND | Chọn một trong: Theo thiết bị, Tiếng Việt, English, Español, Français, Deutsch, **Português (Brasil)**, 日本語, 한국어, **中文 (giản thể)** [R7]. | Ở Cài đặt | Ngôn ngữ hiện hành | Thiếu bản dịch một chuỗi: dùng English | P0 | 1 | FR-M05-01 | R4 X-1; UI-11 | RE-13 (bản dịch) | Confirmed |
| FR-M05-07 | Theo thiết bị | HT | Tùy chọn 'Theo thiết bị' dùng ngôn ngữ hệ thống; nếu không thuộc 9 ngôn ngữ, dùng **English** [R7]. | Chọn Theo thiết bị | Ngôn ngữ hiện hành | Ngôn ngữ hệ thống thay đổi: cập nhật khi mở lại | P1 | 1 | FR-M05-06 | R4 | — | Confirmed |
| FR-M05-08 | Đổi ngôn ngữ áp dụng ngay | ND | Giao diện đổi ngôn ngữ ngay, không mất dữ liệu hay trạng thái. | Đổi ngôn ngữ | UI mới | — | P1 | 1 | FR-M05-06 | [AI] | — | Proposed |
| FR-M05-09 | Chọn giao diện | ND | Chọn Light, Dark hoặc System Default; áp dụng toàn ứng dụng. | Ở Cài đặt | Giao diện hiện hành | Hệ thống đổi chế độ khi đang dùng System: cập nhật theo | P0 | 1 | FR-M05-01 | R4 X-3 | RE-14, U-14 | Confirmed |
| FR-M05-10 | Giao diện mặc định | HT | Lần đầu dùng **System Default** [R7]. | Lần đầu mở | Giao diện ban đầu | — | P2 | 1 | FR-M05-09 | [AI] | RE-14 | Confirmed |
| FR-M05-11 | Thông tin cá nhân | ND | Nhập hoặc sửa thông tin cá nhân **không cần đăng nhập** [R8]. Chỉ gồm **những trường thực sự cần thiết để tính chỉ số**; **cho phép bỏ qua và bổ sung sau** [R9]. Khoảng giá trị hợp lệ: đề xuất có căn cứ, chưa duyệt (xem BR-WT-04). | Ở Cài đặt | Hồ sơ thông tin cá nhân (cục bộ) | Giá trị không hợp lệ: báo lỗi, không lưu | P0 | 1 | FR-M05-01 | R5 HR-4 | RE-20 (trường, khoảng giá trị) | Confirmed |
| FR-M05-12 | Thiếu thông tin cá nhân | ND | Khi thiếu thông tin cá nhân cần cho calo, **hiển thị '--' và nhắc bổ sung** [R7]. | Cần calo mà thiếu dữ liệu | Calo hiển thị hoặc ẩn theo quyết định | — | P0 | 1 | FR-M05-11 | R5 HR-4 | RE-20 | Confirmed |
| FR-M05-13 | Lối vào Quyền truy cập | ND | Trùng FR-M02-05; hợp nhất. Giữ ID để truy vết. | — | — | — | P1 | 1 | FR-M02-05 | UI-12 | — | Merged |
| FR-M05-14 | Hoạt động không cần đăng nhập | ND | Mọi cài đặt GĐ1 hoạt động không cần tài khoản. | Chưa đăng nhập | Cài đặt lưu cục bộ | — | P0 | 1 | — | R5 HR-4; CR-04 | — | Confirmed |
| FR-M05-15 | Xem lại onboarding | ND | Cho xem lại onboarding từ Cài đặt. | Ở Cài đặt | — | — | P2 | 1 | FR-M01-03 | [AI] | OD-10 | Proposed |

### M06 – App Shell & Home

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M06-01 | Điều hướng chính GĐ1 | ND | Thanh điều hướng: Trang chủ, Chạy, Lịch sử, Cài đặt. Không hiển thị tab Tiến độ và mục chưa triển khai. | Mở ứng dụng | Điều hướng hoạt động | — | P0 | 1 | — | R5 HR-3; R6 PRD-04 | U-19 | Confirmed |
| FR-M06-02 | Home tối thiểu | ND | Home hiển thị tiêu đề 'Hôm nay' và ngày, thẻ bắt đầu hoạt động, hoạt động gần nhất. | Mở Trang chủ | Màn Home | — | P0 | 1 | FR-M06-01 | R5 HR-3; BC 8.5 | U-19 | Confirmed |
| FR-M06-03 | Thẻ bắt đầu hoạt động | ND | Chạm thẻ để mở màn chọn hoạt động. | Ở Home | Mở FR-M03-01 | — | P0 | 1 | FR-M03-01 | BC 8.5 | — | Confirmed |
| FR-M06-04 | Hoạt động gần nhất | ND | Hiển thị hoạt động gần nhất; chưa có thì hiển thị trạng thái rỗng. | Ở Home | Thẻ hoặc trạng thái rỗng | — | P0 | 1 | FR-M04-02 | BC 8.5; UI-14 | — | Confirmed |
| FR-M06-05 | Ẩn mục GĐ2 | ND | Không hiển thị thẻ bước chân, hoạt động tuần, chuông nhắc nhở, tab Tiến độ trong build GĐ1. | Build GĐ1 | — | — | P0 | 1 | — | BC 8.5; R6 | — | Confirmed |
| FR-M06-06 | Nút Chạy trung tâm | ND | Nút Chạy trên thanh điều hướng mở màn chọn hoạt động. | Mọi tab | Mở FR-M03-01 | — | P1 | 1 | FR-M03-01 | UI-02 | — | Proposed |
| FR-M06-07 | Luồng GĐ1 trọn vẹn | ND | Từ Home người dùng bắt đầu, ghi, kết thúc, lưu, xem lại hoạt động mà không cần đăng nhập. | Mở ứng dụng | Hoạt động xuất hiện trong lịch sử | — | P0 | 1 | FR-M03, FR-M04 | R5 HR-3 | — | Confirmed |
| FR-M06-08 | Loading và lỗi Home | ND | Home hiển thị loading và lỗi khi đọc dữ liệu, có thử lại. | Mở Home | — | Lỗi đọc: không chặn bắt đầu hoạt động | P1 | 1 | FR-M06-02 | [AI] | — | Proposed |
| FR-M06-09 | Mở lại ứng dụng khi có phiên dở dang | ND | Khi mở ứng dụng có phiên dở dang, đưa người dùng tới FR-M03-23 trước Home. | Có phiên chưa hoàn tất | — | — | P0 | 1 | FR-M03-23 | [AI] | OD-04 | Proposed |
| FR-M06-10 | Home đầy đủ (GĐ2) | ND | Home bổ sung thẻ bước chân, hoạt động trong tuần, chuông nhắc nhở và tab Tiến độ. | Build GĐ2 | Home đầy đủ | — | P0 | 2 | FR-M07, FR-M08 | R3; UI-13, UI-14 | U-17 | Confirmed |

### M07 – Daily Steps & Daily Activity

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M07-01 | Đếm bước hằng ngày | HT | Tự động đếm bước trong ngày, tách khỏi ghi nhận GPS. | Đã cấp quyền hoạt động thể chất | Số bước theo ngày | Chưa có quyền: FR-M07-08 | P0 | 2 | FR-M02-03 | R2 OQ-05 | RE-2 | Confirmed |
| FR-M07-02 | Mục tiêu bước và tiến độ | ND | Hiển thị tiến độ so với mục tiêu bước/ngày. | Có mục tiêu | Tỷ lệ hoàn thành | — | P0 | 2 | FR-M09-01 | UI-13 | — | Confirmed |
| FR-M07-03 | Quãng đường ước tính từ bước | HT | Hiển thị quãng đường ước tính trong ngày, dùng chiều cao/độ dài bước. | Có bước và thông tin cá nhân | Quãng đường ước tính | Thiếu thông tin cá nhân: ẩn hoặc nhắc nhập | P1 | 2 | FR-XM02-09 | UI-15 | RE-4 | Pending |
| FR-M07-04 | Calo trong ngày | HT | Hiển thị calo ước tính trong ngày. | Có bước | Calo ngày | — | P1 | 2 | FR-XM02-09 | UI-15 | RE-4 | Pending |
| FR-M07-05 | Thời gian vận động hôm nay | ND | Hiển thị tổng thời gian vận động và các khoảng vận động trong ngày; phân bố theo giờ. | Có dữ liệu | Số liệu hôm nay | — | P1 | 2 | FR-M07-01 | UI-16 | RE-2 | Confirmed |
| FR-M07-06 | Hoạt động trong tuần | ND | Hiển thị hoạt động từng ngày của tuần hiện tại. | Có dữ liệu | Biểu đồ tuần | Tuần chưa có dữ liệu: trạng thái rỗng | P1 | 2 | FR-M07-01 | UI-17 | RE-2 | Confirmed |
| FR-M07-07 | Chuyển ngày và múi giờ | HT | Quy tắc chuyển ngày, múi giờ khi di chuyển/đổi múi giờ. | — | Dữ liệu ngày nhất quán | — | P0 | 2 | — | OQ-17 | RE-2 | Pending |
| FR-M07-08 | Trạng thái chưa bật đếm bước | ND | Khi chưa có quyền, hiển thị hướng dẫn bật đếm bước. | Chưa có quyền | — | — | P0 | 2 | FR-M02-03 | UI-14, UI-19 | — | Confirmed |

### M08 – Progress & Personal Records

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M08-01 | Tiến độ Tuần/Tháng/Năm | ND | Xem tiến độ theo Tuần, Tháng, Năm. | Có dữ liệu | Tổng hợp theo kỳ | Không có dữ liệu: trạng thái rỗng | P1 | 2 | FR-M07 | UI-18, UI-19 | U-17 | Confirmed |
| FR-M08-02 | Bộ chọn thời gian | ND | Chọn tuần/tháng/năm cần xem. | Ở Tiến độ | Kỳ được chọn | — | P1 | 2 | FR-M08-01 | UI-20 | — | Confirmed |
| FR-M08-03 | Tổng hợp bước | ND | Tổng, trung bình, ngày cao nhất trong kỳ. | Có dữ liệu | Số liệu bước | — | P1 | 2 | FR-M07-01 | UI-18 | — | Confirmed |
| FR-M08-04 | Tổng hợp hoạt động | ND | Tổng quãng đường, thời gian, số buổi trong kỳ. | Có hoạt động | Số liệu hoạt động | Hoạt động bị sửa/xóa: cập nhật | P1 | 2 | FR-M04 | UI-18 | RE-19 | Confirmed |
| FR-M08-05 | Tiến độ mục tiêu tuần | ND | Hiển thị tiến độ so với mục tiêu tuần; sửa lỗi hiển thị phần trăm. | Có mục tiêu | Tiến độ | — | P1 | 2 | FR-M09-02 | UI-22 (X-4) | RE-2 | Pending |
| FR-M08-06 | Kỷ lục cá nhân | ND | Hiển thị kỷ lục: buổi dài nhất, 5 km, 10 km, bán marathon nhanh nhất; cho đi-bộ/đạp xe: Pending. | Có hoạt động | Danh sách kỷ lục | Chưa có kỷ lục: rỗng | P1 | 2 | FR-M04 | UI-21 | U-4, RE-11 | Pending |
| FR-M08-07 | Xem hoạt động gốc của kỷ lục | ND | Chạm kỷ lục để mở chi tiết hoạt động tạo ra kỷ lục. | Có kỷ lục | Mở FR-M04-07 | Hoạt động gốc đã xóa: kỷ lục tính lại | P2 | 2 | FR-M04-07 | UI-21 | RE-19 | Proposed |
| FR-M08-08 | Không hiển thị dinh dưỡng | ND | Thiết kế Tiến độ không hiển thị tab Dinh dưỡng. | Build GĐ2 | — | — | P0 | 2 | — | R4 X-2 | U-16 | Confirmed |

### M09 – Goals, Streak & Reminders

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M09-01 | Mục tiêu bước/ngày | ND | Đặt mục tiêu số bước mỗi ngày. | Ở Mục tiêu | Mục tiêu bước | Giá trị không hợp lệ: báo lỗi | P1 | 2 | FR-M07 | UI-23 | — | Confirmed |
| FR-M09-02 | Mục tiêu số ngày vận động/tuần | ND | Đặt số ngày vận động mỗi tuần (chỉ số riêng). | Ở Mục tiêu | Mục tiêu ngày vận động | — | P1 | 2 | — | R3 | RE-2 | Confirmed |
| FR-M09-03 | Mục tiêu số buổi luyện tập/tuần | ND | Đặt số buổi luyện tập mỗi tuần (chỉ số riêng, khác ngày vận động). | Ở Mục tiêu | Mục tiêu số buổi | — | P1 | 2 | — | R3 | RE-2 | Confirmed |
| FR-M09-04 | Mục tiêu của một buổi tập | ND | Quãng đường, thời gian, calo, mục tiêu nâng cao cho một buổi; phân biệt với mục tiêu ngày/tuần/tháng. | Trước khi ghi | Mục tiêu buổi | — | P1 | 2 | FR-M03-04 | R6 PRD-07 | RE-18 | Pending |
| FR-M09-05 | Streak | ND | Tính chuỗi tuần đạt mục tiêu tuần; sửa/xóa hoạt động làm Streak được tính lại [R7]. Quy tắc chi tiết: Pending (RE-3). | Có mục tiêu tuần | Giá trị Streak | Sửa/xóa hoạt động làm đổi Streak: tính lại | P1 | 2 | FR-M09-02 | R1 OQ-10 | RE-3, RE-19, U-6 | Pending |
| FR-M09-06 | Nhắc nhở luyện tập | ND | Đặt giờ, ngày lặp và Không làm phiền. | Có quyền thông báo | Lịch nhắc nhở | Thiếu quyền: FR-M02-04 | P1 | 2 | FR-M02-04 | UI-24 | — | Confirmed |
| FR-M09-07 | Nội dung nhắc nhở | HT | Nội dung nhắc cho cả hoạt động và bước (hiện thiết kế chỉ nhắc bước). | Đến giờ nhắc | Thông báo | — | P2 | 2 | FR-M09-06 | UI-24 | — | Proposed |

### M10 – Health Data Sources

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M10-01 | Nguồn: Điện thoại này | ND | Dùng cảm biến của điện thoại cho đếm bước. | Có quyền | Nguồn hiện hành | — | P1 | 2 | FR-M02-03 | UI-25 | — | Confirmed |
| FR-M10-02 | Nguồn: Nền tảng sức khỏe của điện thoại | ND | Kết nối nền tảng sức khỏe của điện thoại (Android trước). | Có quyền và nền tảng khả dụng | Dữ liệu đồng bộ từ nền tảng | Nền tảng không có: ẩn tùy chọn | P1 | 2 | FR-M02 | R1 OQ-14 | RE-10 | Confirmed |
| FR-M10-03 | Thiết bị kết nối | ND | Hiển thị thiết bị đeo kết nối qua nền tảng sức khỏe; loại thiết bị: Pending. | Có thiết bị | Nguồn bổ sung | — | P2 | 2 | FR-M10-02 | UI-25 | RE-10 | Pending |
| FR-M10-04 | Chỉ ghi nhận một lần khi trùng | HT | Khi nhiều nguồn cùng ghi một hoạt động, chỉ tính một lần; quy tắc ưu tiên: Pending. | Nhiều nguồn | Dữ liệu không trùng | — | P0 | 2 | FR-M10-01, FR-M10-02 | R1 OQ-09 | RE-10 | Pending |
| FR-M10-05 | Ngắt kết nối nguồn | ND | Tắt một nguồn dữ liệu. | Nguồn đang bật | Nguồn tắt | — | P2 | 2 | FR-M10-02 | [AI] | — | Proposed |

### M11 – Weight Tracking

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M11-01 | Ghi nhận cân nặng | ND | Nhập cân nặng theo ngày. | Ở Cân nặng | Bản ghi cân nặng | Giá trị không hợp lệ: lỗi | P1 | 2 | FR-M05-03 | R4 X-2 | RE-12 | Confirmed |
| FR-M11-02 | Lịch sử cân nặng | ND | Xem danh sách bản ghi theo thời gian. | Có bản ghi | Danh sách | Rỗng: trạng thái rỗng | P1 | 2 | FR-M11-01 | R4 X-2 | RE-12 | Confirmed |
| FR-M11-03 | Biểu đồ cân nặng | ND | Xem biểu đồ thay đổi theo thời gian. | Có bản ghi | Biểu đồ | — | P1 | 2 | FR-M11-02 | R4 X-2 | RE-12, U-15 | Confirmed |
| FR-M11-04 | Sửa/xóa bản ghi | ND | Sửa hoặc xóa bản ghi cân nặng. | Có bản ghi | Dữ liệu cập nhật | — | P1 | 2 | FR-M11-02 | [AI] | RE-12 | Proposed |
| FR-M11-05 | Nguồn nhập cân nặng | ND | Nhập thủ công; nhập từ nền tảng sức khỏe: Pending. | — | Bản ghi có nguồn | — | P2 | 2 | FR-M10-02 | RE-12 | RE-12 | Pending |
| FR-M11-06 | Quan hệ với cân nặng trong thông tin cá nhân | HT | **Một nguồn cân nặng thống nhất giữa hồ sơ và theo dõi cân nặng** [R7]; calo dùng giá trị này. | — | — | — | P1 | 2 | FR-M05-11 | PRD 6.2 | RE-12, RE-20 | Confirmed |

### M12 – Account & Profile

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M12-01 | Đăng nhập Google | ND | Đăng nhập tùy chọn bằng Google. | Chưa đăng nhập; build GĐ3 | Phiên đăng nhập | Hủy/Lỗi: giữ chế độ không tài khoản | P1 | 3 | — | R1 OQ-06; UI-26 | RE-9 | Confirmed |
| FR-M12-02 | Để sau | ND | Bỏ qua đăng nhập, dùng ứng dụng không tài khoản. | Ở màn đăng nhập | Chế độ khách | — | P0 | 3 | FR-M12-01 | UI-26; R5 HR-4 | — | Confirmed |
| FR-M12-03 | Hồ sơ tài khoản | ND | Xem và sửa hồ sơ tài khoản; tách khỏi Cài đặt. | Đã đăng nhập | Hồ sơ | — | P1 | 3 | FR-M12-01 | R6 PRD-04 | U-22 | Confirmed |
| FR-M12-04 | Đăng xuất | ND | Đăng xuất khỏi tài khoản; dữ liệu cục bộ xử lý theo RE-6. | Đã đăng nhập | Trở về chế độ khách | — | P1 | 3 | FR-M12-01 | [AI] | RE-6 | Proposed |
| FR-M12-05 | Xóa tài khoản và dữ liệu | ND | Xóa tài khoản và dữ liệu liên quan. | Đã đăng nhập | Tài khoản và dữ liệu bị xóa | Xóa lỗi: báo và thử lại | P0 | 3 | FR-M12-01 | C-3 | RE-9, U-11 | Confirmed |

### M13 – Cloud Backup & Sync

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M13-01 | Sao lưu | HT | Sao lưu dữ liệu hoạt động (và dữ liệu GĐ2) lên tài khoản. | Đã đăng nhập | Bản sao lưu | Lỗi mạng: thử lại sau | P1 | 3 | FR-M12-01 | R1 OQ-06 | RE-6 | Confirmed |
| FR-M13-02 | Đồng bộ | HT | Đồng bộ dữ liệu giữa các thiết bị cùng tài khoản. | Đã đăng nhập | Dữ liệu nhất quán | Xung đột: quy tắc Pending | P1 | 3 | FR-M13-01 | R1 OQ-06 | RE-6 | Pending |
| FR-M13-03 | Hợp nhất dữ liệu cục bộ khi đăng nhập | HT | Khi đăng nhập, hợp nhất dữ liệu cục bộ sẵn có với dữ liệu tài khoản. | Có dữ liệu cục bộ | Dữ liệu hợp nhất | Trùng lặp: loại trùng | P0 | 3 | FR-M12-01 | RE-6 | RE-6 | Pending |
| FR-M13-04 | Khôi phục trên thiết bị mới | ND | Đăng nhập trên thiết bị mới khôi phục dữ liệu. | Đăng nhập thiết bị mới | Dữ liệu khôi phục | — | P1 | 3 | FR-M13-01 | P-5 | RE-6 | Confirmed |
| FR-M13-05 | Trạng thái đồng bộ | ND | Hiển thị trạng thái và lỗi đồng bộ. | Đã đăng nhập | — | — | P2 | 3 | FR-M13-02 | [AI] | — | Proposed |

### M14 – Community Sharing & Feed

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M14-01 | Chia sẻ hoạt động đã hoàn thành | ND | Chọn hoạt động đã lưu và chia sẻ lên cộng đồng trong ứng dụng; người dùng chủ động quyết định. | Đã đăng nhập; có hoạt động | Bài đăng | Hoạt động Trong nhà: không có tuyến đường | P1 | 4 | FR-M04-07, FR-M12 | R6 PRD-08; UI-31 | — | Confirmed |
| FR-M14-02 | Soạn bài đăng | ND | Nhập mô tả, ảnh, chọn đối tượng, ẩn điểm đầu/cuối, bật/tắt bản đồ; giới hạn theo thiết kế. | Ở màn chia sẻ | Bài đăng | Quá giới hạn: báo lỗi | P1 | 4 | FR-M14-01 | UI-31 | — | Confirmed |
| FR-M14-03 | Feed Khám phá | ND | Xem bài đăng công khai. | Đã đăng nhập | Feed | Rỗng: trạng thái rỗng | P1 | 4 | FR-M12 | UI-28 | — | Confirmed |
| FR-M14-04 | Feed Đang theo dõi | ND | Xem bài của người đang theo dõi. | Có theo dõi | Feed | Rỗng: trạng thái rỗng | P1 | 4 | FR-M14-05 | UI-29 | — | Confirmed |
| FR-M14-05 | Theo dõi/Bỏ theo dõi | ND | Theo dõi hoặc bỏ theo dõi người dùng. | Xem hồ sơ | Quan hệ theo dõi | — | P1 | 4 | FR-M14-09 | R6 | — | Confirmed |
| FR-M14-06 | Thích | ND | Thích hoặc bỏ thích bài. | Xem bài | Số lượt thích | — | P1 | 4 | FR-M14-03 | R6 | — | Confirmed |
| FR-M14-07 | Bình luận | ND | Bình luận và xem bình luận. | Xem bài | Bình luận | Nội dung vi phạm: FR-M15 | P1 | 4 | FR-M14-03 | R6 | RE-13 | Confirmed |
| FR-M14-08 | Tìm kiếm người dùng theo tên | ND | Tìm người dùng bằng tên. | Đã đăng nhập | Kết quả | Không có kết quả: rỗng | P1 | 4 | FR-M12 | R6 PRD-08 | — | Confirmed |
| FR-M14-09 | Hồ sơ công khai tối thiểu | ND | Hồ sơ công khai **chỉ hiển thị dữ liệu cần thiết** [R7]. Trường cụ thể: Proposed (tên hiển thị, ảnh đại diện, số liệu tổng hợp, bài công khai). | Chọn người dùng | Hồ sơ | Người bị chặn: không hiển thị | P1 | 4 | FR-M14-08 | R6 PRD-08; UI-32 | OD-20 | Proposed |
| FR-M14-10 | Quản lý bài đăng của mình | ND | Xem, đổi quyền riêng tư, xóa bài của chính mình. | Có bài đăng | Bài cập nhật | — | P1 | 4 | FR-M14-01 | R6 PRD-08 | RE-19 | Confirmed |
| FR-M14-11 | Hoạt động gốc bị xóa/sửa | HT | Khi hoạt động gốc bị xóa hoặc sửa, xử lý bài đăng liên quan [R7]. Cách xử lý (gỡ hay cập nhật): Proposed gỡ bài khi xóa (BR-CM-07). | Có bài liên quan | Bài nhất quán | — | P0 | 4 | FR-M04-10 | R5 HR-8 | RE-19 | Confirmed |

### M15 – Community Safety & Privacy

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M15-01 | Báo cáo bài đăng | ND | Báo cáo bài đăng vi phạm kèm lý do. | Xem bài của người khác | Báo cáo đến quản trị | — | P0 | 4 | FR-M16-01 | R2 OQ-08; U-10 | — | Confirmed |
| FR-M15-02 | Báo cáo bình luận | ND | Báo cáo bình luận vi phạm. | Xem bình luận | Báo cáo | — | P0 | 4 | FR-M16-01 | R2 OQ-08 | — | Confirmed |
| FR-M15-03 | Chặn người dùng | ND | Chặn người dùng; không thấy nội dung và tương tác của nhau. | Xem hồ sơ | Quan hệ chặn | — | P0 | 4 | FR-M14-09 | R2 OQ-08 | — | Confirmed |
| FR-M15-04 | Bỏ chặn | ND | Bỏ chặn người dùng. | Có người bị chặn | — | — | P1 | 4 | FR-M15-03 | [AI] | — | Proposed |
| FR-M15-05 | Quyền riêng tư bài đăng | ND | Chọn đối tượng xem bài (công khai/người theo dõi/chỉ mình tôi); mặc định riêng tư. | Soạn bài | Quyền riêng tư | — | P0 | 4 | FR-M14-02 | R5 HR-6; UI-31 | — | Confirmed |
| FR-M15-06 | Ẩn điểm đầu/cuối | ND | Ẩn điểm đầu/cuối của tuyến đường khi chia sẻ. | Soạn bài | Tuyến đường đã ẩn | — | P0 | 4 | FR-M14-02 | R2 OQ-14a | RE-9 | Confirmed |
| FR-M15-07 | Hiển thị tuyến đường | ND | Bật/tắt hiển thị tuyến đường. | Soạn bài | — | — | P0 | 4 | FR-M14-02 | R6 PRD-08 | — | Confirmed |

### M16 – Admin Moderation Tool

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M16-01 | Danh sách báo cáo vi phạm | QTV | Xem và lọc báo cáo. | Quản trị viên đăng nhập | Danh sách | — | P0 | 4 | FR-M15-01 | R3 OQ-18 | RE-8, U-9 | Confirmed |
| FR-M16-02 | Kiểm duyệt nội dung | QTV | Xem bài/bình luận bị báo cáo và quyết định. | Có báo cáo | Quyết định | — | P0 | 4 | FR-M16-01 | R3 OQ-18 | RE-8 | Confirmed |
| FR-M16-03 | Gỡ nội dung vi phạm | QTV | Gỡ bài hoặc bình luận. | Quyết định gỡ | Nội dung bị gỡ | — | P0 | 4 | FR-M16-02 | R3 OQ-18 | RE-8 | Confirmed |
| FR-M16-04 | Quản lý người dùng vi phạm | QTV | Xử lý người dùng vi phạm; mức xử lý: Pending. | Có vi phạm | Trạng thái người dùng | — | P0 | 4 | FR-M16-02 | R3 OQ-18 | RE-8 | Pending |
| FR-M16-05 | Phân quyền quản trị | QTV | Ai được dùng công cụ quản trị, quy trình, nhân sự: Pending. | — | — | — | P0 | 4 | — | R3 OQ-18 | RE-8, D-4 | Pending |

### M17 – Premium & Subscription

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M17-01 | Màn chọn gói | ND | Hiển thị gói: Miễn phí 1 tháng, tháng 39.000đ, năm giảm 30% (tham chiếu 327.600đ); giá theo thị trường. | Build GĐ5 | Gói được chọn | Giá thị trường không có: hiển thị giá theo cửa hàng | P0 | 5 | — | R1, R2; UI-33 | RE-1, X-5 | Confirmed |
| FR-M17-02 | Trải nghiệm Premium 1 tháng | ND | Người dùng mới có 1 tháng Premium miễn phí; điều kiện, hết hạn, hủy: Pending. | Người dùng mới | Quyền Premium có thời hạn | — | P0 | 5 | FR-M17-01 | R1, R2 | RE-1 | Pending |
| FR-M17-03 | Đăng ký gói tháng/năm | ND | Đăng ký gói trả phí. | Chọn gói | Gói đăng ký | Thanh toán lỗi/hủy: giữ trạng thái cũ | P0 | 5 | FR-M17-01 | R1, R2 | RE-1 | Confirmed |
| FR-M17-04 | Quản lý gói đăng ký | ND | Xem trạng thái, gia hạn, hủy gói. | Có gói | Trạng thái gói | — | P0 | 5 | FR-M17-03 | R6 PRD-04 | RE-1 | Confirmed |
| FR-M17-05 | Khôi phục giao dịch | ND | Khôi phục gói đã mua. | Thiết bị mới/cài lại | Quyền được khôi phục | — | P0 | 5 | FR-M17-03 | R1 | RE-1 | Confirmed |
| FR-M17-06 | Quyền lợi Free/Premium | HT | Áp dụng quyền lợi Free/Premium chính thức; Premium không quảng cáo. | Có trạng thái gói | Quyền truy cập tính năng | — | P0 | 5 | FR-M18, FR-M19, FR-M20 | R2; HR-5 | RE-5 | Confirmed |
| FR-M17-07 | Hết trải nghiệm | HT | Hết 1 tháng không đăng ký: chuyển về Free có quảng cáo. | Hết thời hạn | Trạng thái Free | — | P0 | 5 | FR-M17-02 | R2 | RE-1, U-7 | Confirmed |
| FR-M17-08 | Điều khoản và chính sách mua | ND | Hiển thị điều khoản đăng ký, chính sách. | Ở màn gói | — | — | P1 | 5 | FR-M21-04 | R6 PRD-11 | L-4 | Confirmed |
| FR-M17-09 | Trạng thái khóa Premium | ND | Hiển thị tính năng Premium bị khóa cho Free. | Free | — | — | P1 | 5 | FR-M17-06 | UI-33 | U-13 | Proposed |

### M18 – Advertising

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M18-01 | Quảng cáo ở màn được chọn | ND | Hiển thị quảng cáo theo kịch bản trong spec riêng cho bản Free. | Free, build GĐ5 | Quảng cáo | Tải lỗi: không ảnh hưởng chức năng | P1 | 5 | FR-M17-06 | R1; L-5 | L-5, U-7 | Pending |
| FR-M18-02 | Không quảng cáo cho Premium | HT | Premium và trải nghiệm miễn phí 1 tháng không thấy quảng cáo. | Premium/trial | — | — | P0 | 5 | FR-M17-06 | R2 | — | Confirmed |
| FR-M18-03 | Đồng ý dữ liệu quảng cáo | ND | Xử lý đồng ý dữ liệu quảng cáo theo yêu cầu pháp lý. | Trước khi hiển thị | Trạng thái đồng ý | — | P0 | 5 | FR-M18-01 | C-3 | RE-9, L-4 | Pending |

### M19 – Advanced Analytics (Premium)

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M19-01 | Phân tích pace chi tiết | ND | Hiển thị pace chi tiết của hoạt động. | Premium | Phân tích | Hoạt động thiếu dữ liệu: ẩn | P2 | 5 | FR-XM02-08 | R5 HR-2; R2 OQ-07a | RE-5 | Confirmed |
| FR-M19-02 | So sánh buổi luyện tập | ND | So sánh các buổi. | Premium | So sánh | — | P2 | 5 | FR-XM02-08 | R2 OQ-07a | RE-5 | Confirmed |
| FR-M19-03 | Xu hướng dài hạn | ND | Xem xu hướng dài hạn. | Premium | Xu hướng | — | P2 | 5 | FR-XM02-08 | R2 OQ-07a | RE-5 | Confirmed |
| FR-M19-04 | Báo cáo nâng cao | ND | Xem báo cáo nâng cao. | Premium | Báo cáo | — | P2 | 5 | FR-XM02-08 | R2 OQ-07a | RE-5 | Confirmed |
| FR-M19-05 | Khóa với người dùng Free | ND | Free thấy trạng thái khóa. | Free | — | — | P2 | 5 | FR-M17-09 | UI-33 | U-13 | Proposed |

### M20 – GPX Export (Premium)

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M20-01 | Xuất GPX | ND | Xuất lộ trình hoạt động ra tệp GPX. | Premium | Tệp GPX | Hoạt động Trong nhà: không xuất | P2 | 5 | FR-XM02-08 | R5 HR-2; UI-33 | RE-9 | Confirmed |
| FR-M20-02 | Quyền riêng tư khi xuất | ND | Cảnh báo về dữ liệu vị trí khi xuất. | Xuất | — | — | P2 | 5 | FR-M20-01 | C-3 | RE-9 | Proposed |
| FR-M20-03 | Phạm vi xuất | ND | Xuất từng hoạt động; hàng loạt: Pending. | — | — | — | P2 | 5 | FR-M20-01 | [AI] | RE-5 | Pending |

### M21 – Feedback, Support & Rating

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M21-01 | Gửi góp ý/báo lỗi | ND | Gửi góp ý với tiêu đề, nội dung, ảnh, email tùy chọn, thông tin thiết bị. Build nội bộ trước GĐ6 dùng kênh ngoài ứng dụng. | Build GĐ6 | Góp ý đã gửi | Lỗi mạng: lưu thử lại | P2 | 6 | — | R6 PRD-09; UI-34 | — | Confirmed |
| FR-M21-02 | Đánh giá ứng dụng | ND | Hộp thoại đánh giá ứng dụng. | Build GĐ6 | — | — | P2 | 6 | — | UI-35 | — | Confirmed |
| FR-M21-03 | Trung tâm trợ giúp | ND | Nội dung trợ giúp. | Build GĐ6 | — | — | P2 | 6 | — | R6 PRD-11 | U-23 | Confirmed |
| FR-M21-04 | Điều khoản dịch vụ | ND | Hiển thị Terms of Service. | Build GĐ6; cập nhật từ GĐ3 | — | — | P1 | 6 | FR-M22-03 | R6 PRD-11 | L-4 | Confirmed |
| FR-M21-05 | Chính sách quyền riêng tư | ND | Hiển thị Privacy Policy; yêu cầu xác định từ GĐ1. | Build GĐ6 | — | — | P1 | 6 | FR-M22-03 | R6 PRD-11 | L-4, RE-9 | Confirmed |

### M22 – Release Readiness

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-M22-01 | Release Quality Gate | PO | Đánh giá theo tiêu chí Release Quality Gate trước phát hành. | Hết GĐ6 | Kết quả Gate | — | P0 | 6 | Tất cả | R3, R4 | L-3, D-7 | Pending |
| FR-M22-02 | Xác minh pháp lý | PO | Xác minh nghĩa vụ pháp lý; không tuyên bố tuân thủ khi chưa xác minh. | Trước phát hành | Kết luận pháp lý | — | P0 | 6 | — | C-4; R6 | L-4, D-1 | Pending |
| FR-M22-03 | Hoàn thiện Privacy Policy và ToS | PO | Hoàn thiện, cập nhật theo tài khoản, đồng bộ, cộng đồng, thanh toán. | Trước phát hành | Văn bản chính thức | — | P0 | 6 | FR-XM01-08 | R6 PRD-11 | L-4 | Confirmed |
| FR-M22-04 | Chốt tên thương mại | PO | Chốt tên thương mại trước phát hành. | Trước phát hành | Tên chính thức | — | P1 | 6 | — | R4 | L-6, U-20 | Confirmed |
| FR-M22-05 | Kiểm tra bản dịch và phạm vi | PO | Kiểm tra bản dịch 9 ngôn ngữ và toàn bộ phạm vi. | Trước phát hành | Báo cáo kiểm tra | — | P1 | 6 | FR-M05-06 | R4 | RE-13 | Proposed |

### XM-01 – Privacy, Data Protection & Compliance (xuyên suốt)

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-XM01-01 | Thu thập dữ liệu tối thiểu | HT | Chỉ thu thập dữ liệu cần cho chức năng đã duyệt. | Mọi chức năng | Danh mục dữ liệu thu thập | — | P0 | 1 | — | C-3 | RE-9 | Confirmed |
| FR-XM01-02 | Dữ liệu cá nhân lưu cục bộ ở GĐ1 | HT | Ở GĐ1 hoạt động và cài đặt chỉ nằm trên thiết bị, không cần tài khoản. | Chưa đăng nhập | Dữ liệu cục bộ | — | P0 | 1 | — | R5 HR-4; CR-04 | — | Confirmed |
| FR-XM01-03 | Mặc định riêng tư | HT | Mọi hoạt động mặc định riêng tư; chia sẻ công khai chỉ khi người dùng chủ động (từ GĐ4). | Lưu hoạt động | Trạng thái riêng tư | — | P0 | 1 | FR-M03-17 | R5 HR-6; CR-03 | — | Confirmed |
| FR-XM01-04 | Bảo vệ dữ liệu GPS và sức khỏe | HT | Dữ liệu vị trí và sức khỏe (gồm cân nặng) không chia sẻ nếu người dùng không chọn; mức bảo vệ chi tiết: Pending. | Mọi lúc | — | — | P0 | 1 | — | C-3 | RE-9 | Pending |
| FR-XM01-05 | Thông điệp quyền riêng tư tóm tắt | ND | Trước khi xin quyền đầu tiên, hiển thị tóm tắt cách dùng dữ liệu. | Lần đầu | Người dùng được thông tin | — | P1 | 1 | FR-M02-01 | [AI] | RE-9 | Proposed |
| FR-XM01-06 | Xóa dữ liệu trên thiết bị | ND | Cho phép xóa toàn bộ dữ liệu cục bộ từ Cài đặt, có xác nhận. | Ở Cài đặt | Dữ liệu cục bộ bị xóa | Xóa lỗi: báo và thử lại | P1 | 1 | FR-M05-01 | C-3 (hỗ trợ xóa dữ liệu) | RE-9, OD-13 | Proposed |
| FR-XM01-07 | Không tuyên bố tuân thủ pháp lý | HT | Nội dung ứng dụng và tài liệu không tuyên bố đã tuân thủ pháp lý khi chưa được xác minh. | Mọi lúc | — | — | P0 | 1 | — | C-4; R6 PRD-11 | L-4 | Confirmed |
| FR-XM01-08 | Yêu cầu quyền riêng tư xác định từ GĐ1 | — | Yêu cầu quyền riêng tư và dữ liệu được xác định từ GĐ1 và cập nhật khi triển khai tài khoản (GĐ3), đồng bộ (GĐ3), cộng đồng (GĐ4), thanh toán (GĐ5). | Mỗi GĐ | Tài liệu yêu cầu cập nhật | — | P0 | 1 | — | R6 PRD-11 | RE-9, L-4 | Confirmed |
| FR-XM01-09 | Đo lường sản phẩm xuyên suốt | HT | Đo lường sản phẩm **thu thập dữ liệu tối thiểu** [R7]; không đặt KPI; không chọn công nghệ Analytics. Danh mục sự kiện, đồng ý, thời gian lưu: Pending. | Mọi giai đoạn | Dữ liệu đo lường tối thiểu | Người dùng từ chối đồng ý: không thu thập | P1 | 1 | — | R5 HR-9; CR-01 | RE-21, OD-15 | Pending |
| FR-XM01-10 | Xóa tài khoản và dữ liệu | ND | Trùng FR-M12-05; hợp nhất. Giữ ID để truy vết. | — | — | — | P0 | 3 | FR-M12 | C-3 | RE-9 | Merged |
| FR-XM01-11 | Analytics không nhận dữ liệu GPS thô và sức khỏe | HT | Hệ thống phân tích thông thường **không** nhận dữ liệu GPS thô hoặc dữ liệu sức khỏe (gồm cân nặng) [R7]. | Mọi giai đoạn | — | — | P0 | 1 | FR-XM01-09 | R7 | RE-9 | Confirmed |

### XM-02 – Activity Metrics & Estimation (xuyên suốt)

| ID | Tên | Actor | Mô tả và hành vi | Điều kiện bắt đầu | Dữ liệu / kết quả | Ngoại lệ và lỗi | Ưu tiên | GĐ | Phụ thuộc | Nguồn | Open Question | Trạng thái |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| FR-XM02-01 | Quãng đường | HT | Tính quãng đường từ lộ trình GPS; Trong nhà theo FR-M03-19. | Đang ghi/đã ghi | Quãng đường của phiên | Dữ liệu GPS lệch: bỏ điểm không hợp lệ | P0 | 1 | FR-M03-07 | PROVIDED | RE-7 | Confirmed |
| FR-XM02-02 | Thời gian | HT | Ba loại thời gian: tổng thời gian, thời gian vận động, thời gian tạm dừng; tạm dừng không tính vào thời gian vận động [R8]. | Đang ghi | Hai giá trị thời gian | — | P0 | 1 | FR-M03-28 | UI X-6 | D-3 (chỉ cho 'buổi hoàn thành' GĐ2) | Confirmed |
| FR-XM02-03 | Pace và tốc độ | HT | Pace cho chạy bộ, đi bộ; tốc độ cho đạp xe [R7]. | Đang ghi | Pace/tốc độ | Quãng đường = 0: hiển thị '--' | P0 | 1 | FR-XM02-01 | PROVIDED | — | Confirmed |
| FR-XM02-04 | Calo ước tính | HT | Ước tính calo cho chạy bộ, đi bộ, đạp xe; luôn gắn nhãn 'ước tính'. Công thức: Pending. | Phiên kết thúc/đang ghi | Calo ước tính | Thiếu thông tin cá nhân: FR-XM02-06 | P0 | 1 | FR-M05-11 | PROVIDED; R3; C-2 | RE-4, OD-06 | Confirmed |
| FR-XM02-05 | Calo Trong nhà | HT | Chỉ hiển thị calo Trong nhà khi ước tính được từ cảm biến và thông tin cá nhân; nếu không thì '--' [R7, không tạo calo giả]. | Phiên Trong nhà | Calo ước tính | Thiếu dữ liệu: không hiển thị calo | P1 | 1 | FR-M03-19 | R3 | RE-4, RE-7 | Proposed |
| FR-XM02-06 | Calo khi thiếu thông tin cá nhân | HT | Thiếu cân nặng/chiều cao: calo hiển thị '--', nhắc nhập; **không dùng giá trị mặc định** [R7]. | Cần calo | — | — | P0 | 1 | FR-M05-12 | R5 HR-4 | RE-20 | Confirmed |
| FR-XM02-07 | Hiển thị và làm tròn | HT | Số liệu hiển thị nhất quán theo đơn vị, ngôn ngữ và định dạng số. | Hiển thị | — | — | P1 | 1 | FR-M05-02 | [AI] | RE-13 | Proposed |
| FR-XM02-08 | Dữ liệu đủ chi tiết cho phân tích nâng cao | HT | Dữ liệu GĐ1 được giữ đủ chi tiết cho M19, M20 (lộ trình theo thời gian, mốc tạm dừng, phân đoạn, loại hoạt động, nguồn, thông tin cá nhân tại thời điểm buổi) và tương thích khi nâng cấp. | Lưu hoạt động | Dữ liệu đủ dùng GĐ5 | — | P0 | 1 | FR-M03-17 | R5 HR-2; CR-02 | RE-21 | Confirmed |
| FR-XM02-09 | Chỉ số theo ngày từ bước | HT | Ước tính quãng đường, calo, thời gian vận động trong ngày từ bước chân. | Có dữ liệu bước | Chỉ số ngày | Thiếu dữ liệu: ẩn | P1 | 2 | FR-M07 | R3; UI-15 | RE-4, RE-2 | Pending |

## 4. Ghi chú chung về phụ thuộc
- Luồng GĐ1: Home (FR-M06) → chọn hoạt động (FR-M03-01, 02) → quyền theo ngữ cảnh (FR-M02) → ghi (FR-M03-07…) → lưu (FR-M03-17) → lịch sử và chi tiết (FR-M04).
- Dữ liệu GĐ1 đủ cho phân tích nâng cao và GPX ở GĐ5 (FR-XM02-08, CR-02).
- Không FR GĐ1 nào yêu cầu đăng nhập (CR-04).
- Yêu cầu xuyên suốt được phân bổ: CR-01 → FR-XM01-09, FR-XM01-11; CR-02 → FR-XM02-08; CR-03 → FR-XM01-03, FR-M03-17; CR-04 → FR-M01-06, FR-M05-14.

## 5. Quyết định cấp Functional Requirements – đối chiếu với quyết định R7

| ID | Vấn đề | Trạng thái | Kết quả / điều còn lại | FR |
|---|---|---|---|---|
| OD-01 | Ngưỡng hoạt động quá ngắn | **Đã đóng [R9] (ngưỡng ban đầu)** | Dưới 60 giây hoặc Ngoài trời đo được dưới 100 m: cảnh báo, vẫn cho lưu; không áp dụng quãng đường cho Trong nhà/thiếu GPS; **đánh giá lại khi kiểm thử** | FR-M03-15 |
| OD-02 | Mất/yếu GPS | **Đã đóng [R7]** | Giữ thời gian, đánh dấu đoạn thiếu, không nội suy | FR-M03-20 |
| OD-03 | Tự động tạm dừng | **Một phần [R7, R9]** | Mặc định tắt đã chốt; ngưỡng kỹ thuật xác định qua kiểm thử | FR-M03-05, 11 |
| OD-04 | Khôi phục hoạt động dở dang | **Đã đóng [R7]** | Tiếp tục/Lưu/Bỏ, trong giới hạn hệ điều hành | FR-M03-23 |
| OD-05 | Ghi Trong nhà | **Đã đóng [R7]** | Ước tính từ cảm biến nếu phù hợp, nếu không chỉ thời gian; không dữ liệu giả. Loại cảm biến và độ tin cậy: BR-IN-05 Pending | FR-M03-19, 30 |
| OD-06 | Thiếu thông tin cá nhân khi tính calo | **Đã đóng [R7]** | Hiển thị '--' và nhắc bổ sung | FR-M05-12; FR-XM02-06 |
| OD-07 | Hệ quả khi xóa hoạt động | **Đã đóng [R7, R9]** | Có xác nhận; cập nhật thống kê và dữ liệu liên quan; **không thùng rác ở phiên bản đầu**. Còn phải đặc tả: xóa đồng bộ, bản sao, bài đăng (BR-HI-08, `sync-strategy.md`) | FR-M04-10, 11; FR-M14-11 |
| OD-08 | Hủy hoạt động đang ghi | **Đã đóng [R8]** | Hủy sau khi xác nhận | FR-M03-14 |
| OD-09 | Ngôn ngữ dự phòng và biến thể (D-2) | **Đã đóng [R7]** | English dự phòng; Portuguese Brazil; Chinese Simplified | FR-M05-06, 07; FR-M01-05 |
| OD-10 | Splash/Onboarding | **Một phần [R8, R9]** | Tài nguyên, lớp văn bản đa ngôn ngữ, chỉ báo trang, nút Tiếp tục/Bỏ qua/Bắt đầu đã chốt; thời lượng Splash, bố cục, xem lại trong Cài đặt: đề xuất AI; nội dung video chưa xác nhận | FR-M01-01…03 |
| OD-11 | Thời điểm xin quyền | **Đã đóng [R7]** | Theo ngữ cảnh chức năng, không xin tất cả | FR-M02-01…04, 09 |
| OD-12 | Ghi nền và hệ điều hành dừng ứng dụng | **Mở (Architecture)** | Yêu cầu sản phẩm: không mất dữ liệu đã ghi trong giới hạn hệ điều hành; giải pháp ở Architecture | FR-M02-07; FR-M03-21, 22 |
| OD-13 | Xóa toàn bộ dữ liệu cục bộ ở GĐ1 | **Mở** | Đề xuất: có mục trong Cài đặt | FR-XM01-06 |
| OD-14 | Giới hạn ảnh và ký tự khi lưu | **Mở** | Chốt khi thiết kế màn | FR-M03-17, 18, 32 |
| OD-15 | Đo lường: sự kiện, đồng ý, thời gian lưu | **Một phần [R7]** | Thu thập tối thiểu; không gửi GPS thô và dữ liệu sức khỏe vào analytics thông thường. Danh mục sự kiện và cơ chế đồng ý: Pending (pháp lý) | FR-XM01-09, 11 |
| OD-16 | Pace và tốc độ | **Đã đóng [R7]** | Chạy bộ/đi bộ pace; đạp xe tốc độ | FR-M03-08, 27; FR-XM02-03 |
| OD-17 | Giao diện mặc định | **Đã đóng [R7]** | Theo hệ thống | FR-M05-10 |
| OD-18 | Tiêu chí lọc lịch sử | **Một phần [R8]** | Có lọc đã chốt; tiêu chí đề xuất (loại hoạt động, thời gian) chưa duyệt | FR-M04-03 |
| OD-19 | Quan hệ cân nặng hồ sơ và theo dõi | **Đã đóng [R7]** | Một nguồn dữ liệu thống nhất | FR-M11-06 |
| OD-20 | Trường hồ sơ công khai | **Một phần [R7]** | Chỉ dữ liệu cần thiết; trường cụ thể Proposed | FR-M14-09 |
| D-2 | Biến thể ngôn ngữ | **Đã đóng [R7]** | Như OD-09 | FR-M05-06 |
| D-1, D-3…D-8 | Pháp lý, định nghĩa buổi hoàn thành, kiểm duyệt, Free/Premium/trial, Ads, Release QG, kiểm chứng giả thuyết | **Chưa trả lời** | Giữ trong bảng tổng hợp ở `requirement-quality-gate.md` | — |

## 6. Quyết định R7 đã áp dụng
Trong nhà không GPS (ước tính từ cảm biến hoặc chỉ thời gian); không dữ liệu giả; thiếu thông tin cá nhân → '--' và nhắc; mất GPS; mất Internet; khôi phục dở dang; xóa có xác nhận và cập nhật; Auto Pause mặc định tắt; pace/tốc độ; English, pt-BR, zh-Hans; giao diện theo hệ thống; nguồn cân nặng thống nhất; hồ sơ công khai tối thiểu; Splash và onboarding như đã chọn; xin quyền theo ngữ cảnh; analytics tối thiểu không GPS thô/sức khỏe; giữ nguyên phạm vi, mô hình kinh doanh, 9 ngôn ngữ, roadmap.


## 7. Thống kê

### 7.1 Theo module và giai đoạn

| Module | GĐ1 | GĐ2 | GĐ3 | GĐ4 | GĐ5 | GĐ6 | Tổng | Confirmed | Proposed | Pending | Merged |
|---|---|---|---|---|---|---|---|---|---|---|---|
| M01 | 7 | 0 | 0 | 0 | 0 | 0 | 7 | 2 | 4 | 1 | 0 |
| M02 | 9 | 0 | 0 | 0 | 0 | 0 | 9 | 6 | 2 | 1 | 0 |
| M03 | 32 | 0 | 0 | 0 | 0 | 0 | 32 | 19 | 12 | 1 | 0 |
| M04 | 13 | 0 | 0 | 0 | 0 | 0 | 13 | 10 | 3 | 0 | 0 |
| M05 | 15 | 0 | 0 | 0 | 0 | 0 | 15 | 11 | 3 | 0 | 1 |
| M06 | 9 | 1 | 0 | 0 | 0 | 0 | 10 | 7 | 3 | 0 | 0 |
| M07 | 0 | 8 | 0 | 0 | 0 | 0 | 8 | 5 | 0 | 3 | 0 |
| M08 | 0 | 8 | 0 | 0 | 0 | 0 | 8 | 5 | 1 | 2 | 0 |
| M09 | 0 | 7 | 0 | 0 | 0 | 0 | 7 | 4 | 1 | 2 | 0 |
| M10 | 0 | 5 | 0 | 0 | 0 | 0 | 5 | 2 | 1 | 2 | 0 |
| M11 | 0 | 6 | 0 | 0 | 0 | 0 | 6 | 4 | 1 | 1 | 0 |
| M12 | 0 | 0 | 5 | 0 | 0 | 0 | 5 | 4 | 1 | 0 | 0 |
| M13 | 0 | 0 | 5 | 0 | 0 | 0 | 5 | 2 | 1 | 2 | 0 |
| M14 | 0 | 0 | 0 | 11 | 0 | 0 | 11 | 10 | 1 | 0 | 0 |
| M15 | 0 | 0 | 0 | 7 | 0 | 0 | 7 | 6 | 1 | 0 | 0 |
| M16 | 0 | 0 | 0 | 5 | 0 | 0 | 5 | 3 | 0 | 2 | 0 |
| M17 | 0 | 0 | 0 | 0 | 9 | 0 | 9 | 7 | 1 | 1 | 0 |
| M18 | 0 | 0 | 0 | 0 | 3 | 0 | 3 | 1 | 0 | 2 | 0 |
| M19 | 0 | 0 | 0 | 0 | 5 | 0 | 5 | 4 | 1 | 0 | 0 |
| M20 | 0 | 0 | 0 | 0 | 3 | 0 | 3 | 1 | 1 | 1 | 0 |
| M21 | 0 | 0 | 0 | 0 | 0 | 5 | 5 | 5 | 0 | 0 | 0 |
| M22 | 0 | 0 | 0 | 0 | 0 | 5 | 5 | 2 | 1 | 2 | 0 |
| XM-01 | 10 | 0 | 1 | 0 | 0 | 0 | 11 | 6 | 2 | 2 | 1 |
| XM-02 | 8 | 1 | 0 | 0 | 0 | 0 | 9 | 6 | 2 | 1 | 0 |
| **Tổng** | **103** | **36** | **11** | **23** | **20** | **10** | **203** | **132** | **43** | **26** | **2** |

### 7.2 Theo giai đoạn

| Giai đoạn | Số FR | Confirmed | Proposed | Pending | Merged |
|---|---|---|---|---|---|
| 1 Core Tracking | 103 | 66 | 31 | 5 | 1 |
| 2 Fitness & Health | 36 | 21 | 4 | 11 | 0 |
| 3 Account & Cloud | 11 | 6 | 2 | 2 | 1 |
| 4 Community | 23 | 19 | 2 | 2 | 0 |
| 5 Monetization | 20 | 13 | 3 | 4 | 0 |
| 6 Release | 10 | 7 | 1 | 2 | 0 |

## 8. Độ phủ so với yêu cầu rà soát giai đoạn 1

| Hạng mục | FR |
|---|---|
| Splash và Onboarding | FR-M01-01…07 |
| Home tối thiểu | FR-M06-01…09 |
| Quyền GPS, cảm biến, thông báo | FR-M02-01…09 |
| Lựa chọn hoạt động | FR-M03-01, 02, 04, 31 |
| Ghi nhận ngoài trời và trong nhà | FR-M03-07, 19, 30 |
| Bắt đầu, tạm dừng, tiếp tục, kết thúc, hủy | FR-M03-07, 09…12, 14, 15 |
| Mất GPS, mất Internet, tắt màn hình | FR-M03-20, 25, 21, 29 |
| Chạy nền hoặc bị hệ điều hành dừng | FR-M03-22, 23, 26 |
| Lưu và khôi phục | FR-M03-17, 23, 24, 32 |
| Quãng đường, thời gian, tốc độ, pace, calo | FR-M03-08, 27, 28; FR-XM02-01…06 |
| Chi tiết, chỉnh sửa, xóa | FR-M04-07…11, 13 |
| Thông tin cá nhân | FR-M05-11, 12; FR-XM02-06 |
| Đơn vị đo | FR-M05-02…05; FR-M04-12 |
| Đa ngôn ngữ | FR-M05-06…08; FR-M01-05 |
| Light/Dark/System | FR-M05-09, 10 |
| Quyền riêng tư | FR-XM01-01…09, 11; FR-M03-17 |
| Chưa có dữ liệu, loading, lỗi | FR-M04-04, 05; FR-M06-04, 08; FR-M03-24 |

## 9. Ngoài phạm vi tài liệu này
Thiết kế kỹ thuật, CSDL/API, lựa chọn công nghệ, thiết kế màn hình chi tiết.

---
*Hết Functional Requirements V0.2. Draft; chưa phê duyệt tự động các yêu cầu Proposed và Pending.*
