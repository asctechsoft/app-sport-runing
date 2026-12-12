# User Stories – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** |
| Trạng thái | **Draft – Pending Human Review** |
| Đầu vào | `functional-requirements.md` V0.4, `PRD.md` V1.1 |

Cấu trúc: **As a [Actor], I want [Goal], so that [Value].** Mỗi story liên kết Module ID và FR ID. Giai đoạn 1 (Core Tracking) chi tiết; giai đoạn 2–6 ở mức tổng thể. User Story **không** thay thế yêu cầu; trạng thái của yêu cầu theo FR liên kết. FR có trạng thái Merged không được gắn story riêng.


## Giai đoạn 1 – Core Tracking

| ID | User Story | Module | FR | Ưu tiên |
|---|---|---|---|---|
| US-M01-01 | As a **người dùng**, I want **thấy màn khởi động có logo và được giới thiệu nhanh bằng onboarding lần đầu**, so that **hiểu ứng dụng làm gì ngay từ lần mở đầu tiên**. | M01 | FR-M01-01, FR-M01-02, FR-M01-03, FR-M01-07 | P1 |
| US-M01-02 | As a **người dùng mới**, I want **dùng ứng dụng ngay mà không phải đăng nhập**, so that **bắt đầu ghi hoạt động mà không bị cản trở**. | M01 | FR-M01-06 | P0 |
| US-M01-03 | As a **người dùng**, I want **xem nội dung onboarding đúng ngôn ngữ của tôi và không hứa tính năng chưa có**, so that **không bị hiểu nhầm về sản phẩm**. | M01 | FR-M01-04, FR-M01-05 | P1 |
| US-M02-01 | As a **người dùng**, I want **được giải thích rõ lý do trước khi ứng dụng xin quyền**, so that **tôi tự tin cấp quyền cần thiết**. | M02 | FR-M02-01, FR-XM01-05 | P0 |
| US-M02-02 | As a **người dùng**, I want **được xin quyền vị trí đúng lúc bắt đầu hoạt động ngoài trời**, so that **chỉ cấp quyền khi thực sự cần**. | M02 | FR-M02-02, FR-M02-06, FR-M02-09 | P0 |
| US-M02-03 | As a **người dùng**, I want **được xin quyền hoạt động thể chất và thông báo khi chức năng cần**, so that **không bị xin tất cả quyền cùng lúc**. | M02 | FR-M02-03, FR-M02-04 | P1 |
| US-M02-04 | As a **người dùng**, I want **xem trạng thái các quyền và mở cài đặt hệ thống để thay đổi**, so that **kiểm soát quyền của mình**. | M02 | FR-M02-05 | P0 |
| US-M02-05 | As a **người dùng**, I want **được cảnh báo và không mất dữ liệu nếu quyền bị thu hồi khi đang ghi**, so that **kết quả đã ghi vẫn được giữ**. | M02 | FR-M02-08 | P1 |
| US-M02-06 | As a **người dùng**, I want **biết ứng dụng cần quyền gì để ghi khi màn hình tắt**, so that **hoạt động của tôi không bị gián đoạn**. | M02 | FR-M02-07 | P0 |
| US-M03-01 | As a **người dùng**, I want **chọn đi bộ, chạy bộ hoặc đạp xe và chọn Ngoài trời hay Trong nhà**, so that **bắt đầu đúng loại hoạt động tôi muốn**. | M03 | FR-M03-01, FR-M03-02, FR-M03-31 | P0 |
| US-M03-02 | As a **người dùng**, I want **thấy trạng thái GPS trước khi bắt đầu**, so that **biết hoạt động sẽ được ghi chính xác**. | M03 | FR-M03-03 | P0 |
| US-M03-03 | As a **người dùng**, I want **luyện tập tự do không cần đặt mục tiêu**, so that **bắt đầu nhanh**. | M03 | FR-M03-04 | P0 |
| US-M03-04 | As a **người dùng**, I want **bật tùy chọn hướng dẫn giọng nói và tự động tạm dừng, mặc định tự động tạm dừng tắt**, so that **tùy chỉnh trải nghiệm ghi**. | M03 | FR-M03-05, FR-M03-11 | P2 |
| US-M03-05 | As a **người dùng**, I want **có đếm ngược trước khi bắt đầu**, so that **kịp chuẩn bị**. | M03 | FR-M03-06 | P2 |
| US-M03-06 | As a **người dùng**, I want **bắt đầu ghi hoạt động ngoài trời bằng GPS**, so that **lộ trình và số liệu được ghi lại**. | M03 | FR-M03-07 | P0 |
| US-M03-07 | As a **người dùng**, I want **xem quãng đường, thời gian, pace hoặc tốc độ và tuyến đường khi đang ghi**, so that **theo dõi buổi tập theo thời gian thực**. | M03 | FR-M03-08, FR-M03-27, FR-M03-28 | P0 |
| US-M03-08 | As a **người dùng**, I want **tạm dừng và tiếp tục hoạt động**, so that **nghỉ giữa chừng mà không làm sai số liệu**. | M03 | FR-M03-09, FR-M03-10 | P0 |
| US-M03-09 | As a **người dùng**, I want **kết thúc hoạt động và khóa màn hình khi đang ghi**, so that **tránh chạm nhầm và kết thúc có chủ ý**. | M03 | FR-M03-12, FR-M03-13 | P0 |
| US-M03-10 | As a **người dùng**, I want **bỏ một hoạt động không muốn lưu hoặc quá ngắn**, so that **lịch sử không có dữ liệu rác**. | M03 | FR-M03-14, FR-M03-15 | P1 |
| US-M03-11 | As a **người dùng**, I want **xem tóm tắt sau khi kết thúc và lưu hoạt động với tên, cảm nhận, ghi chú, ảnh**, so that **lưu lại ý nghĩa của buổi tập**. | M03 | FR-M03-16, FR-M03-17, FR-M03-18, FR-M03-32 | P0 |
| US-M03-12 | As a **người dùng**, I want **tập trong nhà không cần GPS, ước tính từ cảm biến hoặc chỉ ghi thời gian**, so that **vẫn lưu lại buổi tập trong nhà mà không có số liệu giả**. | M03 | FR-M03-19, FR-M03-30 | P0 |
| US-M03-13 | As a **người dùng**, I want **khi mất GPS vẫn được giữ thời gian và đoạn thiếu dữ liệu được đánh dấu**, so that **số liệu trung thực**. | M03 | FR-M03-20, FR-M03-29 | P0 |
| US-M03-14 | As a **người dùng**, I want **ghi và lưu hoạt động khi không có Internet**, so that **không phụ thuộc mạng**. | M03 | FR-M03-25 | P0 |
| US-M03-15 | As a **người dùng**, I want **hoạt động tiếp tục khi tắt màn hình hoặc ở nền**, so that **không bị gián đoạn khi bỏ điện thoại vào túi**. | M03 | FR-M03-21, FR-M03-22, FR-M03-26 | P0 |
| US-M03-16 | As a **người dùng**, I want **khôi phục hoạt động chưa hoàn tất và chọn Tiếp tục, Lưu hoặc Bỏ**, so that **không mất buổi tập khi app bị dừng**. | M03 | FR-M03-23 | P0 |
| US-M03-17 | As a **người dùng**, I want **không mất dữ liệu khi lưu lỗi**, so that **có thể thử lại**. | M03 | FR-M03-24 | P0 |
| US-M04-01 | As a **người dùng**, I want **xem lịch sử hoạt động theo tháng với tổng hợp và thẻ hoạt động**, so that **nhìn lại quá trình tập**. | M04 | FR-M04-01, FR-M04-02, FR-M04-06 | P0 |
| US-M04-02 | As a **người dùng**, I want **lọc lịch sử và thấy trạng thái trống, đang tải, lỗi rõ ràng**, so that **luôn biết tình trạng dữ liệu**. | M04 | FR-M04-03, FR-M04-04, FR-M04-05 | P1 |
| US-M04-03 | As a **người dùng**, I want **xem chi tiết hoạt động gồm tuyến đường và chỉ số**, so that **xem lại buổi tập**. | M04 | FR-M04-07, FR-M04-13 | P0 |
| US-M04-04 | As a **người dùng**, I want **sửa tên và ghi chú hoạt động**, so that **sắp xếp thông tin của mình**. | M04 | FR-M04-08, FR-M04-09 | P0 |
| US-M04-05 | As a **người dùng**, I want **xóa hoạt động sau khi xác nhận và thấy thống kê được cập nhật**, so that **dữ liệu luôn đúng**. | M04 | FR-M04-10, FR-M04-11 | P0 |
| US-M04-06 | As a **người dùng**, I want **thấy số liệu theo đơn vị tôi chọn**, so that **đọc số liệu quen thuộc**. | M04 | FR-M04-12 | P0 |
| US-M05-01 | As a **người dùng**, I want **có màn Cài đặt rút gọn gồm ngôn ngữ, đơn vị, giao diện, quyền, thông tin cá nhân**, so that **tùy chỉnh ứng dụng mà không cần tài khoản**. | M05 | FR-M05-01, FR-M05-14 | P0 |
| US-M05-02 | As a **người dùng**, I want **chọn km/mi, kg/lb, cm hoặc ft/in**, so that **xem đơn vị quen thuộc**. | M05 | FR-M05-02, FR-M05-03, FR-M05-04, FR-M05-05 | P0 |
| US-M05-03 | As a **người dùng**, I want **chọn một trong 9 ngôn ngữ hoặc theo thiết bị, có English dự phòng**, so that **dùng ứng dụng bằng ngôn ngữ của mình**. | M05 | FR-M05-06, FR-M05-07, FR-M05-08 | P0 |
| US-M05-04 | As a **người dùng**, I want **chọn Light, Dark hoặc System, mặc định theo hệ thống**, so that **giao diện phù hợp môi trường**. | M05 | FR-M05-09, FR-M05-10 | P0 |
| US-M05-05 | As a **người dùng**, I want **nhập thông tin cá nhân để ước tính calo và được nhắc nếu thiếu**, so that **calo ước tính đúng hơn mà không bị ép**. | M05 | FR-M05-11, FR-M05-12 | P0 |
| US-M05-06 | As a **người dùng**, I want **xem lại onboarding từ Cài đặt**, so that **nhớ lại cách dùng**. | M05 | FR-M05-15 | P2 |
| US-M06-01 | As a **người dùng**, I want **có điều hướng chính gọn gồm Trang chủ, Chạy, Lịch sử, Cài đặt**, so that **dễ tìm chức năng**. | M06 | FR-M06-01, FR-M06-05 | P0 |
| US-M06-02 | As a **người dùng**, I want **Home hiển thị thẻ bắt đầu và hoạt động gần nhất**, so that **bắt đầu tập chỉ với một chạm**. | M06 | FR-M06-02, FR-M06-03, FR-M06-04, FR-M06-06 | P0 |
| US-M06-03 | As a **người dùng**, I want **đi hết luồng bắt đầu, ghi, kết thúc, lưu, xem lại**, so that **bản build đầu tiên dùng được trọn vẹn**. | M06 | FR-M06-07 | P0 |
| US-M06-04 | As a **người dùng**, I want **Home xử lý loading, lỗi và phiên dở dang**, so that **không bị kẹt**. | M06 | FR-M06-08, FR-M06-09 | P1 |
| US-XM01-01 | As a **người dùng**, I want **ứng dụng chỉ thu thập dữ liệu tối thiểu và lưu cục bộ ở giai đoạn đầu**, so that **dữ liệu của tôi được bảo vệ**. | XM-01 | FR-XM01-01, FR-XM01-02 | P0 |
| US-XM01-02 | As a **người dùng**, I want **hoạt động mặc định riêng tư**, so that **không lộ vị trí ngoài ý muốn**. | XM-01 | FR-XM01-03 | P0 |
| US-XM01-03 | As a **người dùng**, I want **dữ liệu GPS và sức khỏe được bảo vệ và không đưa vào analytics thông thường**, so that **yên tâm về quyền riêng tư**. | XM-01 | FR-XM01-04, FR-XM01-11 | P0 |
| US-XM01-04 | As a **người dùng**, I want **xóa toàn bộ dữ liệu trên thiết bị từ Cài đặt**, so that **kiểm soát dữ liệu của mình**. | XM-01 | FR-XM01-06 | P1 |
| US-XM01-05 | As a **Product Owner**, I want **ứng dụng không tuyên bố tuân thủ pháp lý khi chưa xác minh, và yêu cầu quyền riêng tư được xác định từ GĐ1**, so that **tránh rủi ro pháp lý**. | XM-01 | FR-XM01-07, FR-XM01-08 | P0 |
| US-XM01-06 | As a **Product Owner**, I want **đo được các chỉ số sản phẩm với dữ liệu tối thiểu**, so that **đánh giá sản phẩm mà không xâm phạm riêng tư**. | XM-01 | FR-XM01-09 | P1 |
| US-XM02-01 | As a **người dùng**, I want **xem quãng đường, thời gian, pace/tốc độ chính xác và nhất quán**, so that **tin tưởng số liệu**. | XM-02 | FR-XM02-01, FR-XM02-02, FR-XM02-03, FR-XM02-07 | P0 |
| US-XM02-02 | As a **người dùng**, I want **xem calo ước tính có nhãn và '--' khi không đủ dữ liệu**, so that **không bị đánh lừa bởi số liệu giả**. | XM-02 | FR-XM02-04, FR-XM02-05, FR-XM02-06 | P0 |
| US-XM02-03 | As a **Product Owner**, I want **dữ liệu GĐ1 đủ chi tiết cho phân tích nâng cao ở GĐ5**, so that **không phải làm lại dữ liệu khi nâng cấp**. | XM-02 | FR-XM02-08 | P0 |

## Giai đoạn 2 – Fitness & Health

| ID | User Story | Module | FR | Ưu tiên |
|---|---|---|---|---|
| US-XM02-04 | As a **người dùng**, I want **xem quãng đường và calo trong ngày từ bước chân**, so that **biết tổng vận động hằng ngày**. | XM-02 | FR-XM02-09 | P1 |
| US-M06-05 | As a **người dùng**, I want **Home đầy đủ với bước chân, hoạt động tuần, nhắc nhở**, so that **theo dõi thói quen**. | M06 | FR-M06-10 | P0 |
| US-M07-01 | As a **người dùng**, I want **app đếm bước mỗi ngày và hiển thị tiến độ so với mục tiêu**, so that **biết mình đã vận động bao nhiêu**. | M07 | FR-M07-01, FR-M07-02, FR-M07-08 | P0 |
| US-M07-02 | As a **người dùng**, I want **xem thời gian vận động, quãng đường, calo ước tính và hoạt động trong tuần**, so that **hiểu thói quen trong ngày và tuần**. | M07 | FR-M07-03, FR-M07-04, FR-M07-05, FR-M07-06, FR-M07-07 | P1 |
| US-M08-01 | As a **người dùng**, I want **xem tiến độ theo tuần, tháng, năm và kỷ lục cá nhân**, so that **thấy tiến bộ**. | M08 | FR-M08-01, FR-M08-02, FR-M08-03, FR-M08-04, FR-M08-05, FR-M08-06, FR-M08-07, FR-M08-08 | P1 |
| US-M09-01 | As a **người dùng**, I want **đặt mục tiêu bước, số ngày vận động, số buổi luyện tập và mục tiêu cho một buổi**, so that **có động lực rõ ràng**. | M09 | FR-M09-01, FR-M09-02, FR-M09-03, FR-M09-04 | P1 |
| US-M09-02 | As a **người dùng**, I want **có Streak theo tuần và nhắc nhở luyện tập**, so that **giữ thói quen**. | M09 | FR-M09-05, FR-M09-06, FR-M09-07 | P1 |
| US-M10-01 | As a **người dùng**, I want **chọn nguồn dữ liệu, nối nền tảng sức khỏe và tránh đếm trùng**, so that **dữ liệu chính xác**. | M10 | FR-M10-01, FR-M10-02, FR-M10-03, FR-M10-04, FR-M10-05 | P1 |
| US-M11-01 | As a **người dùng**, I want **ghi cân nặng, xem lịch sử và biểu đồ**, so that **theo dõi thay đổi cơ thể**. | M11 | FR-M11-01, FR-M11-02, FR-M11-03, FR-M11-04, FR-M11-05, FR-M11-06 | P1 |

## Giai đoạn 3 – Account & Cloud

| ID | User Story | Module | FR | Ưu tiên |
|---|---|---|---|---|
| US-M12-01 | As a **người dùng muốn sao lưu**, I want **đăng nhập Google hoặc chọn Để sau, quản lý hồ sơ và xóa tài khoản**, so that **dữ liệu an toàn nhưng không bị ép đăng nhập**. | M12 | FR-M12-01, FR-M12-02, FR-M12-03, FR-M12-04, FR-M12-05 | P1 |
| US-M13-01 | As a **người dùng đã đăng nhập**, I want **sao lưu, đồng bộ và khôi phục dữ liệu trên thiết bị mới**, so that **không mất lịch sử khi đổi máy**. | M13 | FR-M13-01, FR-M13-02, FR-M13-03, FR-M13-04, FR-M13-05 | P1 |

## Giai đoạn 4 – Community

| ID | User Story | Module | FR | Ưu tiên |
|---|---|---|---|---|
| US-M14-01 | As a **người dùng đã đăng nhập**, I want **chia sẻ hoạt động đã hoàn thành lên cộng đồng và quản lý bài của mình**, so that **kết nối với người cùng sở thích**. | M14 | FR-M14-01, FR-M14-02, FR-M14-10, FR-M14-11 | P1 |
| US-M14-02 | As a **người dùng đã đăng nhập**, I want **xem feed, theo dõi, thích, bình luận, tìm người theo tên và xem hồ sơ công khai tối thiểu**, so that **tương tác trong cộng đồng**. | M14 | FR-M14-03, FR-M14-04, FR-M14-05, FR-M14-06, FR-M14-07, FR-M14-08, FR-M14-09 | P1 |
| US-M15-01 | As a **người dùng cộng đồng**, I want **báo cáo nội dung vi phạm, chặn người dùng, kiểm soát quyền riêng tư và tuyến đường**, so that **cộng đồng an toàn**. | M15 | FR-M15-01, FR-M15-02, FR-M15-03, FR-M15-04, FR-M15-05, FR-M15-06, FR-M15-07 | P0 |
| US-M16-01 | As a **quản trị viên**, I want **xử lý báo cáo, gỡ nội dung và xử lý người dùng vi phạm**, so that **giữ cộng đồng lành mạnh**. | M16 | FR-M16-01, FR-M16-02, FR-M16-03, FR-M16-04, FR-M16-05 | P0 |

## Giai đoạn 5 – Monetization

| ID | User Story | Module | FR | Ưu tiên |
|---|---|---|---|---|
| US-M17-01 | As a **người dùng**, I want **xem gói, dùng thử 1 tháng, đăng ký, quản lý và khôi phục gói**, so that **chọn mức dùng phù hợp**. | M17 | FR-M17-01, FR-M17-02, FR-M17-03, FR-M17-04, FR-M17-05, FR-M17-06, FR-M17-07, FR-M17-08, FR-M17-09 | P0 |
| US-M18-01 | As a **người dùng Free**, I want **thấy quảng cáo ở các màn được chọn và người dùng Premium không thấy**, so that **mô hình doanh thu nhất quán**. | M18 | FR-M18-01, FR-M18-02, FR-M18-03 | P1 |
| US-M19-01 | As a **người dùng Premium**, I want **xem phân tích pace, so sánh buổi, xu hướng dài hạn, báo cáo nâng cao**, so that **hiểu sâu hơn tiến bộ**. | M19 | FR-M19-01, FR-M19-02, FR-M19-03, FR-M19-04, FR-M19-05 | P2 |
| US-M20-01 | As a **người dùng Premium**, I want **xuất lộ trình ra GPX**, so that **dùng dữ liệu ở ứng dụng khác**. | M20 | FR-M20-01, FR-M20-02, FR-M20-03 | P2 |

## Giai đoạn 6 – Release

| ID | User Story | Module | FR | Ưu tiên |
|---|---|---|---|---|
| US-M21-01 | As a **người dùng**, I want **gửi góp ý, đánh giá ứng dụng, xem trợ giúp, điều khoản, chính sách**, so that **được hỗ trợ và hiểu quyền của mình**. | M21 | FR-M21-01, FR-M21-02, FR-M21-03, FR-M21-04, FR-M21-05 | P1 |
| US-M22-01 | As a **Product Owner**, I want **đánh giá Release Quality Gate, xác minh pháp lý, hoàn thiện chính sách, chốt tên thương mại**, so that **phát hành công khai an toàn**. | M22 | FR-M22-01, FR-M22-02, FR-M22-03, FR-M22-04, FR-M22-05 | P0 |

## Thống kê

Tổng **72** User Story: GĐ1 51, GĐ2 9, GĐ3 2, GĐ4 4, GĐ5 4, GĐ6 2.

---
*Hết User Stories V0.1.*
