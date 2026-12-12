# Acceptance Criteria – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.3** (cập nhật R9) |
| Trạng thái | **Draft – Pending Human Review** |
| Đầu vào | `functional-requirements.md` V0.4, `business-rules/business-rules.md` V0.1, `user-stories.md` V0.1 |
| Trọng tâm | **Giai đoạn 1 – Core Tracking** chi tiết; giai đoạn 2–6 ở mức tổng thể |

## Quy ước
- Định dạng **Given – When – Then**. Mỗi AC truy vết tới FR, Business Rule và User Story (được suy ra từ FR).
- Cột **Phụ thuộc quyết định** nêu quyết định chưa chốt ảnh hưởng tiêu chí đó. AC có phụ thuộc chỉ là **tiêu chí dự kiến**: phần liên quan chưa kiểm thử được cho đến khi quyết định được chốt.
- **Loại:** Luồng chính, Ngoại lệ, Dữ liệu không hợp lệ, Mất GPS, Mất mạng, Hoạt động nền, Khôi phục, Nghiệm thu nội dung.
- AC không chứa số liệu thiếu căn cứ; mọi ngưỡng được ghi là phụ thuộc quyết định.



## Giai đoạn 1 – Core Tracking

| ID | Tên | Given | When | Then | Loại | FR | BR | US | Phụ thuộc quyết định |
|---|---|---|---|---|---|---|---|---|---|
| AC-01 | Splash khi mở ứng dụng | ứng dụng chưa chạy | người dùng mở ứng dụng | màn Splash hiển thị logo từ img_logo.png rồi chuyển tiếp mà không chặn người dùng | Luồng chính | FR-M01-01 | — | US-M01-01 | OD-10 (thời lượng) |
| AC-02 | Onboarding lần đầu | người dùng mở ứng dụng lần đầu | Splash kết thúc | hiển thị onboarding gồm 3 video đã cung cấp kèm lớp văn bản đa ngôn ngữ và chỉ báo trang; trang 1–2 có Tiếp tục và Bỏ qua, trang cuối có Bắt đầu; không yêu cầu đăng nhập | Luồng chính | FR-M01-02, FR-M01-06 | BR-AL-11 | US-M01-01, US-M01-02 | OD-10 (bố cục) |
| AC-03 | Onboarding không lặp lại | người dùng đã hoàn tất onboarding | mở ứng dụng lần sau | không hiển thị lại onboarding; vào Home | Luồng chính | FR-M01-03, FR-M01-07 | — | US-M01-01 | OD-10 |
| AC-04 | Video không phát được | onboarding đang hiển thị | một video không phát được | hiển thị nội dung thay thế và người dùng vẫn tiếp tục được | Ngoại lệ | FR-M01-02 | — | US-M01-01 | OD-10 |
| AC-05 | Onboarding không hứa tính năng chưa có | build GĐ1 | onboarding hiển thị | không có nội dung giới thiệu tính năng thuộc GĐ2 trở đi | Nghiệm thu nội dung | FR-M01-04 | BR-FP-01 | US-M01-03 | RE-15 |
| AC-06 | Ngôn ngữ onboarding | ngôn ngữ đã chọn là một trong 9 ngôn ngữ | onboarding hiển thị | văn bản theo ngôn ngữ đã chọn; chuỗi thiếu dùng English | Luồng chính | FR-M01-05 | BR-LC-02, BR-LC-07 | US-M01-03 | RE-13 (văn bản video) |
| AC-07 | Giải thích trước khi xin quyền | người dùng chưa cấp quyền vị trí | người dùng chọn bắt đầu hoạt động Ngoài trời lần đầu | ứng dụng giải thích mục đích trước khi hiển thị hộp xin quyền của hệ điều hành | Luồng chính | FR-M02-01, FR-M02-02 | BR-PV-02 | US-M02-01, US-M02-02 | — |
| AC-08 | Xin quyền theo ngữ cảnh | người dùng mới chưa cấp quyền nào | người dùng hoàn tất onboarding và vào Home | ứng dụng không xin quyền vị trí, hoạt động thể chất, thông báo cùng lúc | Luồng chính | FR-M02-09, FR-M01-07 | BR-PV-02 | US-M01-01, US-M02-02 | — |
| AC-09 | Từ chối quyền vị trí | người dùng chọn Ngoài trời, chưa có quyền | người dùng từ chối quyền | không bắt đầu ghi; hiển thị lý do, gợi ý mở cài đặt hoặc dùng Trong nhà; ứng dụng không lỗi | Ngoại lệ | FR-M02-06 | BR-GM-01 | US-M02-02 | — |
| AC-10 | Quyền hoạt động thể chất và thông báo | chức năng cần cảm biến hoặc thông báo lần đầu | chức năng được kích hoạt | ứng dụng xin đúng quyền cần theo ngữ cảnh; từ chối thì chức năng liên quan hạn chế có thông báo, các chức năng khác vẫn dùng được | Ngoại lệ | FR-M02-03, FR-M02-04 | BR-PV-02 | US-M02-03 | — |
| AC-11 | Xem và quản lý quyền | người dùng mở Cài đặt | chọn Quyền truy cập | hiển thị trạng thái từng quyền và đường dẫn mở cài đặt hệ thống | Luồng chính | FR-M02-05, FR-M05-13 | — | US-M02-04 | — |
| AC-12 | Quyền bị thu hồi khi đang ghi | hoạt động đang ghi | quyền vị trí bị thu hồi | ứng dụng cảnh báo, giữ dữ liệu đã ghi và cho Lưu hoặc Bỏ | Ngoại lệ | FR-M02-08 | BR-GM-02 | US-M02-05 | — |
| AC-13 | Quyền cho ghi khi màn hình tắt | người dùng bắt đầu ghi Ngoài trời | màn hình tắt | ghi nhận tiếp tục; nếu hệ điều hành hạn chế, hiển thị cảnh báo và hướng dẫn | Luồng chính | FR-M02-07 | BR-GM-02 | US-M02-06 | OD-12 (giới hạn nền) |
| AC-14 | Chọn loại hoạt động | người dùng ở màn chọn hoạt động | chọn đi bộ, chạy bộ hoặc đạp xe | loại hoạt động được ghi nhận cho phiên; không có lựa chọn xe máy | Luồng chính | FR-M03-01 | BR-AL-01 | US-M03-01 | — |
| AC-15 | Chọn chế độ | đã chọn loại hoạt động | người dùng chọn Ngoài trời hoặc Trong nhà | chế độ được áp dụng; thiết bị thiếu GPS hoặc cảm biến thì chế độ liên quan bị vô hiệu kèm giải thích | Luồng chính | FR-M03-02, FR-M03-31 | BR-IN-01 | US-M03-01 | — |
| AC-16 | Trạng thái GPS trước khi bắt đầu | chế độ Ngoài trời và đã có quyền | màn chuẩn bị hiển thị | hiển thị trạng thái tín hiệu GPS (đang định vị hoặc sẵn sàng); GPS tắt thì nhắc bật | Luồng chính | FR-M03-03 | BR-GM-01 | US-M03-02 | — |
| AC-17 | Luyện tập tự do | bắt đầu hoạt động ở GĐ1 | người dùng chọn bắt đầu | không yêu cầu đặt mục tiêu quãng đường, thời gian hay calo | Luồng chính | FR-M03-04 | BR-GS-02 | US-M03-03 | — |
| AC-18 | Tùy chọn trước khi chạy | màn chuẩn bị | người dùng xem tùy chọn | tự động tạm dừng mặc định tắt; hướng dẫn giọng nói theo thiết kế | Luồng chính | FR-M03-05, FR-M03-11 | BR-AL-10 | US-M03-04 | RE-13 (giọng nói) |
| AC-19 | Đếm ngược | người dùng chọn Bắt đầu | bắt đầu đếm ngược | hiển thị đếm ngược 3-2-1 rồi bắt đầu ghi; hủy khi đang đếm quay lại màn chuẩn bị | Luồng chính | FR-M03-06 | — | US-M03-05 | — |
| AC-20 | Bắt đầu ghi Ngoài trời | có quyền, GPS sẵn sàng | đếm ngược kết thúc | phiên ghi bắt đầu, ghi mốc bắt đầu; chưa có tín hiệu thì cho chờ hoặc cảnh báo | Luồng chính | FR-M03-07 | BR-AL-01, BR-GM-01 | US-M03-06 | — |
| AC-21 | Số liệu trực tiếp | phiên đang ghi | người dùng đi chuyển | quãng đường, thời gian, pace (chạy bộ/đi bộ) hoặc tốc độ (đạp xe) và tuyến đường cập nhật | Luồng chính | FR-M03-08, FR-M03-27 | BR-DM-01, BR-DM-03 | US-M03-07 | — |
| AC-22 | Ba loại thời gian | phiên đang ghi có tạm dừng | xem số liệu thời gian | phân biệt tổng thời gian buổi tập, thời gian vận động và thời gian tạm dừng; thời gian tạm dừng không cộng vào thời gian vận động | Luồng chính | FR-M03-28, FR-XM02-02 | BR-DM-02, BR-AL-04 | US-M03-07, US-XM02-01 | — |
| AC-23 | Pace khi quãng đường bằng 0 | phiên vừa bắt đầu | chưa có quãng đường | pace hiển thị '--' | Luồng chính | FR-XM02-03 | BR-DM-04 | US-XM02-01 | — |
| AC-24 | Tạm dừng và tiếp tục | phiên đang ghi | người dùng tạm dừng rồi tiếp tục | trong lúc tạm dừng thời gian di chuyển và quãng đường không cộng; sau tiếp tục ghi tiếp | Luồng chính | FR-M03-09, FR-M03-10 | BR-AL-04 | US-M03-08 | — |
| AC-25 | Tự động tạm dừng | tự động tạm dừng đang tắt theo mặc định | người dùng bật và đứng yên | ứng dụng tự tạm dừng và tự tiếp tục khi di chuyển | Luồng chính | FR-M03-11 | BR-AL-10 | US-M03-04 | OD-03 (ngưỡng, xác định qua kiểm thử) |
| AC-26 | Kết thúc hoạt động | phiên đang ghi hoặc tạm dừng | người dùng thực hiện thao tác kết thúc có chủ ý | phiên kết thúc và hiển thị tóm tắt; thao tác ngắn không kết thúc nhầm | Luồng chính | FR-M03-12, FR-M03-16 | BR-AL-01 | US-M03-09, US-M03-11 | — |
| AC-27 | Khóa màn hình ứng dụng | phiên đang ghi | người dùng khóa | chạm nhầm không có tác dụng; mở khóa bằng thao tác rõ ràng | Luồng chính | FR-M03-13 | — | US-M03-09 | — |
| AC-28 | Bỏ hoạt động | hoạt động kết thúc hoặc đang ghi | người dùng chọn Bỏ và xác nhận | hoạt động không được lưu và không vào lịch sử | Luồng chính | FR-M03-14 | BR-AL-08, BR-HI-05 | US-M03-10 | — |
| AC-29 | Hoạt động quá ngắn | hoạt động kết thúc dưới 60 giây hoặc Ngoài trời đo được dưới 100 m | người dùng kết thúc | ứng dụng cảnh báo và cho người dùng quyết định Lưu hoặc Bỏ; Trong nhà hoặc thiếu dữ liệu GPS chỉ xét thời gian | Ngoại lệ | FR-M03-15 | BR-AL-07 | US-M03-10 | OD-01 (ngưỡng ban đầu, đánh giá lại khi kiểm thử) |
| AC-30 | Lưu hoạt động | người dùng ở màn lưu | người dùng nhập tên, cảm nhận, ghi chú, ảnh và lưu | hoạt động được lưu, xuất hiện trong lịch sử; quyền riêng tư mặc định là riêng tư | Luồng chính | FR-M03-17, FR-M03-18, FR-XM01-03 | BR-AL-03, BR-AL-09 | US-M03-11, US-XM01-02 | OD-14 |
| AC-31 | Dữ liệu nhập không hợp lệ | người dùng ở màn lưu hoặc sửa | nhập tên hoặc ghi chú không hợp lệ | không lưu; báo lỗi tại trường và giữ nội dung đã nhập | Dữ liệu không hợp lệ | FR-M03-32 | — | US-M03-11 | OD-14 |
| AC-32 | Lỗi khi lưu | người dùng chọn Lưu | lưu thất bại | dữ liệu phiên còn nguyên, hiển thị lỗi và cho thử lại | Ngoại lệ | FR-M03-24 | BR-AL-06 | US-M03-17 | — |
| AC-33 | Ghi Trong nhà không GPS | người dùng chọn Trong nhà | bắt đầu và kết thúc | không dùng GPS; ghi nhận thời gian; hoạt động hiển thị đánh dấu Trong nhà | Luồng chính | FR-M03-19 | BR-IN-01 | US-M03-12 | RE-7 |
| AC-34 | Trong nhà đủ dữ liệu cảm biến | chế độ Trong nhà và cảm biến phù hợp | hoạt động kết thúc | quãng đường và calo ước tính hiển thị kèm nhãn ước tính | Luồng chính | FR-M03-19, FR-XM02-05 | BR-IN-02, BR-CAL-05 | US-M03-12, US-XM02-02 | BR-IN-05 (điều kiện 'phù hợp') |
| AC-35 | Trong nhà thiếu dữ liệu | chế độ Trong nhà nhưng không đủ dữ liệu | hoạt động kết thúc | chỉ có thời gian; quãng đường và calo hiển thị '--', không có số giả | Dữ liệu không hợp lệ | FR-M03-30, FR-M04-13 | BR-IN-02, BR-IN-03, BR-DM-06 | US-M03-12, US-M04-03 | — |
| AC-36 | Mất GPS khi đang ghi | phiên Ngoài trời đang ghi | mất hoặc yếu tín hiệu GPS | thời gian tiếp tục; cảnh báo; đoạn thiếu được đánh dấu; không nội suy; quãng đường không cộng ở đoạn đó | Mất GPS | FR-M03-20 | BR-GM-02, BR-GM-04 | US-M03-13 | — |
| AC-37 | Điểm GPS nhiễu | phiên đang ghi | xuất hiện điểm GPS bất thường | điểm nhiễu không làm tăng quãng đường | Dữ liệu không hợp lệ | FR-M03-29 | BR-GM-03 | US-M03-13 | BR-GM-03 (ngưỡng) |
| AC-38 | Mất Internet | thiết bị không có Internet | người dùng ghi, lưu và xem lịch sử | mọi thao tác hoạt động; bản đồ nền có thể không hiển thị nhưng tuyến vẫn hiển thị | Mất mạng | FR-M03-25, FR-M03-08 | BR-GM-05 | US-M03-07, US-M03-14 | — |
| AC-39 | Tắt màn hình khi đang ghi | phiên đang ghi | màn hình tắt hoặc thiết bị bị khóa | ghi nhận tiếp tục; có chỉ báo phiên đang ghi | Hoạt động nền | FR-M03-21, FR-M03-22 | BR-AL-01 | US-M03-15 | OD-12 |
| AC-40 | Một phiên tại một thời điểm | đang có phiên ghi hoặc dở dang | người dùng cố bắt đầu phiên mới | không cho bắt đầu phiên thứ hai | Ngoại lệ | FR-M03-26 | BR-AL-02 | US-M03-15 | — |
| AC-41 | Khôi phục hoạt động dở dang | ứng dụng bị dừng bất thường khi đang ghi | người dùng mở lại ứng dụng | ứng dụng báo có hoạt động chưa hoàn tất và cho Tiếp tục, Lưu hoặc Bỏ; đưa người dùng tới đó trước Home | Khôi phục | FR-M03-23, FR-M06-09 | BR-AL-05 | US-M03-16, US-M06-04 | OD-12 (giới hạn hệ điều hành) |
| AC-42 | Khôi phục khi dữ liệu hỏng một phần | phiên dở dang có dữ liệu hỏng một phần | người dùng chọn khôi phục | lưu phần hợp lệ và báo rõ phần không khôi phục được | Khôi phục | FR-M03-23 | BR-AL-05 | US-M03-16 | — |
| AC-43 | Danh sách lịch sử | người dùng có hoạt động | mở Lịch sử | hoạt động theo tháng, mới nhất trước, kèm tổng hợp tháng và thẻ hoạt động | Luồng chính | FR-M04-01, FR-M04-02, FR-M04-06 | BR-HI-01, BR-HI-06 | US-M04-01 | — |
| AC-44 | Lọc lịch sử | có nhiều hoạt động | người dùng lọc | hiển thị đúng tập đã lọc; không có kết quả thì trạng thái rỗng | Luồng chính | FR-M04-03 | BR-HI-07 | US-M04-02 | OD-18 (tiêu chí đề xuất) |
| AC-45 | Trạng thái rỗng, loading, lỗi | chưa có hoạt động hoặc đang đọc hoặc đọc lỗi | mở Lịch sử | hiển thị trạng thái rỗng, loading hoặc lỗi kèm thử lại; không mất dữ liệu | Ngoại lệ | FR-M04-04, FR-M04-05 | — | US-M04-02 | — |
| AC-46 | Xem chi tiết | hoạt động đã lưu | người dùng chọn hoạt động | hiển thị tuyến đường (Ngoài trời) và các chỉ số; Trong nhà không có tuyến đường | Luồng chính | FR-M04-07 | BR-HI-06, BR-IN-04 | US-M04-03 | — |
| AC-47 | Sửa tên và ghi chú | ở chi tiết hoạt động | người dùng sửa tên hoặc ghi chú | giá trị mới được lưu; số liệu không đổi | Luồng chính | FR-M04-08, FR-M04-09 | BR-HI-02 | US-M04-04 | — |
| AC-48 | Xóa hoạt động | ở chi tiết hoạt động | người dùng chọn Xóa và xác nhận | hoạt động bị xóa; thống kê, mục tiêu, Streak và bài đăng liên quan được cập nhật theo giai đoạn đã triển khai | Luồng chính | FR-M04-10, FR-M04-11 | BR-HI-03, BR-HI-04, BR-GS-06 | US-M04-05 | BR-HI-08 (xóa đồng bộ/bản sao/bài đăng) |
| AC-49 | Hủy xác nhận xóa | hộp thoại xác nhận xóa | người dùng chọn Hủy | hoạt động còn nguyên | Ngoại lệ | FR-M04-10 | BR-HI-03 | US-M04-05 | — |
| AC-50 | Giá trị không khả dụng | hoạt động thiếu một chỉ số | hiển thị hoạt động | chỉ số hiển thị '--', không hiển thị 0 | Luồng chính | FR-M04-13 | BR-DM-06 | US-M04-03 | — |
| AC-51 | Đổi đơn vị | đã có hoạt động | người dùng đổi km sang mi | số liệu quy đổi hiển thị; đổi lại không làm sai dữ liệu gốc | Luồng chính | FR-M04-12, FR-M05-02 | BR-DM-05 | US-M04-06, US-M05-02 | — |
| AC-52 | Cài đặt rút gọn | build GĐ1 | mở Cài đặt | chỉ có ngôn ngữ, đơn vị, giao diện, quyền truy cập, thông tin cá nhân; không có mục chưa triển khai | Luồng chính | FR-M05-01, FR-M05-14 | BR-FP-01 | US-M05-01 | — |
| AC-53 | Chọn đơn vị | người dùng ở Cài đặt | chọn km/mi, kg/lb, cm hoặc ft/in | áp dụng toàn ứng dụng; mặc định lần đầu theo khu vực/thiết bị | Luồng chính | FR-M05-02, FR-M05-03, FR-M05-04, FR-M05-05 | BR-LC-05 | US-M05-02 | — |
| AC-54 | Chọn ngôn ngữ | người dùng ở Cài đặt | chọn một trong 9 ngôn ngữ hoặc Theo thiết bị | giao diện đổi ngay không mất trạng thái; Português là Brasil, 中文 là giản thể | Luồng chính | FR-M05-06, FR-M05-08 | BR-LC-01, BR-LC-03 | US-M05-03 | — |
| AC-55 | Ngôn ngữ hệ thống không được hỗ trợ | chọn Theo thiết bị | ngôn ngữ hệ thống không thuộc 9 ngôn ngữ | dùng English | Ngoại lệ | FR-M05-07 | BR-LC-02 | US-M05-03 | — |
| AC-56 | Chọn giao diện | người dùng ở Cài đặt | chọn Light, Dark hoặc System | giao diện áp dụng toàn ứng dụng; lần đầu là System | Luồng chính | FR-M05-09, FR-M05-10 | BR-LC-04 | US-M05-04 | RE-14 (Design System) |
| AC-57 | Nhập thông tin cá nhân | người dùng ở Cài đặt | nhập cân nặng và chiều cao hợp lệ | lưu cục bộ, dùng cho ước tính calo; không cần đăng nhập | Luồng chính | FR-M05-11, FR-M05-14 | BR-WT-01, BR-AS-05 | US-M05-01, US-M05-05 | RE-20 (trường khác ngoài cân nặng, chiều cao) |
| AC-58 | Thông tin cá nhân không hợp lệ | người dùng nhập thông tin | giá trị ngoài khoảng hợp lệ | báo lỗi, không lưu | Dữ liệu không hợp lệ | FR-M05-11 | BR-WT-04 | US-M05-05 | BR-WT-04 (khoảng hợp lệ) |
| AC-59 | Thiếu thông tin cá nhân khi tính calo | chưa có cân nặng hoặc chiều cao | hoạt động kết thúc | calo hiển thị '--' và có nhắc bổ sung; không dùng giá trị mặc định | Luồng chính | FR-M05-12, FR-XM02-06, FR-M03-16 | BR-CAL-03 | US-M03-11, US-M05-05, US-XM02-02 | — |
| AC-60 | Xem lại onboarding | người dùng ở Cài đặt | chọn xem lại onboarding | onboarding hiển thị lại | Luồng chính | FR-M05-15 | — | US-M05-06 | OD-10 |
| AC-61 | Điều hướng GĐ1 | build GĐ1 | mở ứng dụng | thanh điều hướng có Trang chủ, Chạy, Lịch sử, Cài đặt; không có Tiến độ hoặc mục chưa triển khai | Luồng chính | FR-M06-01, FR-M06-05 | BR-FP-01 | US-M06-01 | — |
| AC-62 | Home tối thiểu | đã qua onboarding | vào Trang chủ | hiển thị 'Hôm nay' và ngày, thẻ bắt đầu hoạt động, hoạt động gần nhất hoặc trạng thái rỗng | Luồng chính | FR-M06-02, FR-M06-03, FR-M06-04 | — | US-M06-02 | — |
| AC-63 | Nút Chạy | ở bất kỳ tab | chạm nút Chạy | mở màn chọn hoạt động | Luồng chính | FR-M06-06, FR-M03-01 | — | US-M03-01, US-M06-02 | — |
| AC-64 | Luồng GĐ1 trọn vẹn | người dùng mới chưa đăng nhập | bắt đầu, ghi, kết thúc, lưu, mở Lịch sử | hoạt động xuất hiện trong lịch sử mà không cần tài khoản | Luồng chính | FR-M06-07 | BR-AL-11 | US-M06-03 | — |
| AC-65 | Home loading và lỗi | Home đang đọc dữ liệu | đọc chậm hoặc lỗi | hiển thị loading hoặc lỗi kèm thử lại; vẫn bắt đầu được hoạt động | Ngoại lệ | FR-M06-08 | — | US-M06-04 | — |
| AC-66 | Mặc định riêng tư | hoạt động mới lưu | kiểm tra trạng thái | hoạt động ở trạng thái riêng tư | Luồng chính | FR-XM01-03, FR-M03-17 | BR-AL-09, BR-PV-05 | US-M03-11, US-XM01-02 | — |
| AC-67 | Dữ liệu cục bộ | chưa đăng nhập | dùng mọi chức năng GĐ1 | dữ liệu nằm trên thiết bị, không cần tài khoản | Luồng chính | FR-XM01-02, FR-XM01-01 | BR-PV-01 | US-XM01-01 | — |
| AC-68 | Analytics không chứa dữ liệu nhạy cảm | có thu thập đo lường | kiểm tra dữ liệu gửi đi | không có GPS thô và dữ liệu sức khỏe | Luồng chính | FR-XM01-09, FR-XM01-11 | BR-PV-03 | US-XM01-03, US-XM01-06 | OD-15 (danh mục sự kiện và đồng ý) |
| AC-69 | Xóa dữ liệu trên thiết bị | người dùng ở Cài đặt | chọn xóa toàn bộ dữ liệu và xác nhận | dữ liệu cục bộ bị xóa | Luồng chính | FR-XM01-06 | BR-PV-08 | US-XM01-04 | OD-13 |
| AC-70 | Không tuyên bố tuân thủ pháp lý | bản build có văn bản liên quan | rà soát nội dung | không có tuyên bố đã tuân thủ pháp lý chưa xác minh | Luồng chính | FR-XM01-07, FR-XM01-08 | BR-PV-04 | US-XM01-05 | L-4 |
| AC-71 | Thông điệp quyền riêng tư tóm tắt | lần đầu trước khi xin quyền | người dùng đến bước xin quyền | hiển thị tóm tắt cách dùng dữ liệu | Luồng chính | FR-XM01-05 | BR-PV-01 | US-M02-01 | RE-9 |
| AC-72 | Bảo vệ dữ liệu GPS và sức khỏe | dữ liệu GPS hoặc sức khỏe tồn tại | không có hành động chia sẻ | không chia sẻ ra ngoài thiết bị | Luồng chính | FR-XM01-04 | BR-PV-05 | US-XM01-03 | RE-9 (mức bảo vệ) |
| AC-73 | Quãng đường | hoạt động Ngoài trời | kết thúc | quãng đường từ lộ trình GPS hợp lệ, theo đơn vị đã chọn | Luồng chính | FR-XM02-01, FR-XM02-07 | BR-DM-01, BR-DM-05 | US-XM02-01 | — |
| AC-74 | Calo ước tính | đủ thông tin cá nhân | hoạt động kết thúc | hiển thị calo kèm nhãn 'ước tính' cho chạy bộ, đi bộ, đạp xe | Luồng chính | FR-XM02-04 | BR-CAL-01, BR-CAL-02 | US-XM02-02 | RE-4 (công thức) |
| AC-75 | Dữ liệu đủ cho phân tích nâng cao | hoạt động đã lưu ở GĐ1 | kiểm tra bản ghi | có lộ trình theo thời gian, mốc tạm dừng/tiếp tục, phân đoạn, loại hoạt động, nguồn, thông tin cá nhân tại thời điểm | Luồng chính | FR-XM02-08 | BR-CAL-06 | US-XM02-03 | RE-21 (mức chi tiết) |
| AC-76 | Nâng cấp bản build giữ dữ liệu | có dữ liệu từ build trước | nâng cấp bản build | dữ liệu hoạt động cũ còn đầy đủ | Luồng chính | FR-XM02-08, FR-M03-17 | — | US-M03-11, US-XM02-03 | RE-21 |

## Giai đoạn 2

| ID | Tên | Given | When | Then | Loại | FR | BR | US | Phụ thuộc quyết định |
|---|---|---|---|---|---|---|---|---|---|
| AC-77 | Home đầy đủ GĐ2 | build GĐ2 | mở Home | có thẻ bước chân, hoạt động tuần, nhắc nhở và tab Tiến độ | Luồng chính | FR-M06-10 | — | US-M06-05 | U-17 |
| AC-78 | Đếm bước hằng ngày | đã cấp quyền hoạt động thể chất | trong ngày | số bước được ghi và so với mục tiêu | Luồng chính | FR-M07-01, FR-M07-02 | BR-ST-01 | US-M07-01 | RE-2 |
| AC-79 | Chưa bật đếm bước | chưa cấp quyền | mở thẻ bước | hiển thị hướng dẫn bật đếm bước | Ngoại lệ | FR-M07-08 | — | US-M07-01 | — |
| AC-80 | Ghi cân nặng | build GĐ2 | nhập cân nặng hợp lệ | bản ghi lưu, hiện trong lịch sử và biểu đồ; cùng nguồn với hồ sơ | Luồng chính | FR-M11-01, FR-M11-02, FR-M11-03, FR-M11-06 | BR-WT-01 | US-M11-01 | RE-12 |
| AC-81 | Sửa/xóa hoạt động cập nhật Streak | có Streak | xóa hoạt động | Streak và mục tiêu tuần được tính lại | Luồng chính | FR-M09-05, FR-M04-11 | BR-GS-06 | US-M04-05, US-M09-02 | RE-3 |

## Giai đoạn 3

| ID | Tên | Given | When | Then | Loại | FR | BR | US | Phụ thuộc quyết định |
|---|---|---|---|---|---|---|---|---|---|
| AC-82 | Hợp nhất dữ liệu khi đăng nhập | có dữ liệu cục bộ | đăng nhập lần đầu | dữ liệu cục bộ hợp nhất, không mất không trùng | Luồng chính | FR-M13-03 | BR-AS-02 | US-M13-01 | RE-6 |

## Giai đoạn 4

| ID | Tên | Given | When | Then | Loại | FR | BR | US | Phụ thuộc quyết định |
|---|---|---|---|---|---|---|---|---|---|
| AC-83 | Chia sẻ mặc định riêng tư | người dùng đã đăng nhập | chọn hoạt động để chia sẻ | chỉ chia sẻ khi người dùng chủ động chọn công khai; chia sẻ trong ứng dụng | Luồng chính | FR-M14-01, FR-M15-05 | BR-CM-01, BR-CM-02 | US-M14-01, US-M15-01 | — |
| AC-84 | Ẩn điểm đầu/cuối | soạn bài đăng | bật ẩn điểm đầu/cuối | tuyến đường chia sẻ không lộ điểm đầu/cuối | Luồng chính | FR-M15-06, FR-M15-07 | BR-GM-06 | US-M15-01 | RE-9 |
| AC-85 | Xóa hoạt động đã chia sẻ | hoạt động đã đăng cộng đồng | xóa hoạt động gốc | bài đăng liên quan được xử lý theo quy tắc | Luồng chính | FR-M14-11, FR-M04-10 | BR-CM-07 | US-M04-05, US-M14-01 | OD-07 |
| AC-86 | Báo cáo và chặn | xem nội dung của người khác | báo cáo hoặc chặn | báo cáo đến quản trị; người bị chặn không thấy nhau | Luồng chính | FR-M15-01, FR-M15-03, FR-M16-01 | BR-CM-05, BR-CM-06 | US-M15-01, US-M16-01 | RE-8 |

## Giai đoạn 5

| ID | Tên | Given | When | Then | Loại | FR | BR | US | Phụ thuộc quyết định |
|---|---|---|---|---|---|---|---|---|---|
| AC-87 | Premium không quảng cáo | người dùng Premium hoặc trial | dùng ứng dụng | không thấy quảng cáo | Luồng chính | FR-M18-02, FR-M17-06 | BR-AD-02, BR-FP-02 | US-M17-01, US-M18-01 | — |
| AC-88 | Hết trải nghiệm 1 tháng | người dùng hết thời hạn trial không đăng ký | hết hạn | chuyển về Free có quảng cáo | Luồng chính | FR-M17-07 | BR-FP-03 | US-M17-01 | RE-1 |
| AC-89 | Xuất GPX | người dùng Premium, hoạt động Ngoài trời | xuất GPX | tạo tệp lộ trình; hoạt động Trong nhà không xuất | Luồng chính | FR-M20-01 | BR-IN-04 | US-M20-01 | — |

## Giai đoạn 6

| ID | Tên | Given | When | Then | Loại | FR | BR | US | Phụ thuộc quyết định |
|---|---|---|---|---|---|---|---|---|---|
| AC-90 | Privacy Policy và Terms of Service | trước phát hành | rà soát Release Quality Gate | văn bản hoàn thiện, không tuyên bố tuân thủ khi chưa xác minh | Luồng chính | FR-M22-03, FR-M21-04, FR-M21-05 | BR-PV-04 | US-M21-01, US-M22-01 | L-4, D-1 |

## Thống kê

Tổng **90** AC: GĐ1 **76**, GĐ2–6 **14**. Có phụ thuộc quyết định chưa chốt: **41**. Độc lập quyết định: **49**.

---
*Hết Acceptance Criteria V0.1.*
