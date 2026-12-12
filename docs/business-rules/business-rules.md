# Business Rules – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.3** (cập nhật R9) |
| Trạng thái | **Draft – Pending Human Review** |
| Đầu vào | `functional-requirements.md` V0.4, `PRD.md` V1.1, `business-context.md` V1.3, quyết định Human R1–R7 |

## Quy ước
- ID: `BR-<Nhóm>-<nn>`. Mỗi quy tắc có nội dung, phạm vi áp dụng, ngoại lệ, nguồn, trạng thái phê duyệt và FR liên quan.
- **Approved**: có căn cứ trực tiếp từ quyết định Human. **Proposed**: AI đề xuất, chưa được duyệt. **Pending**: chưa đủ căn cứ, cần Human hoặc bước sau quyết định.
- Quy tắc nghiệp vụ không chứa công nghệ, CSDL, API. Ngưỡng số liệu chưa được Human quyết định không được ghi như quy tắc đã duyệt.

## Activity Lifecycle (BR-AL)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-AL-01 | Một hoạt động đi qua các trạng thái: Chuẩn bị → Đang ghi ⇄ Tạm dừng → Kết thúc → Đã lưu hoặc Đã bỏ. | GĐ1, mọi hoạt động | — | [AI]; R1–R3 | Proposed | FR-M03-07, FR-M03-09, FR-M03-10, FR-M03-12 |
| BR-AL-02 | Chỉ có một phiên đang ghi hoặc dở dang tại một thời điểm. | GĐ1 | Không | [AI] | Proposed | FR-M03-26 |
| BR-AL-03 | Hoạt động chỉ vào lịch sử và thống kê sau khi được lưu; hoạt động bị bỏ không tạo dữ liệu. | GĐ1 | Phiên dở dang chờ khôi phục chưa tính vào thống kê | [AI] | Proposed | FR-M03-17, FR-M03-14 |
| BR-AL-04 | Khi tạm dừng, thời gian di chuyển và quãng đường không được cộng. | GĐ1 | Tổng thời gian buổi tập vẫn tăng (xem BR-DM-02) | [AI]; FR-M03-09 | Proposed | FR-M03-09, FR-M03-10 |
| BR-AL-05 | Khi app bị dừng bất thường, hỗ trợ khôi phục từ dữ liệu đã lưu trong giới hạn của hệ điều hành; người dùng chọn Tiếp tục, Lưu hoặc Bỏ. | GĐ1 | Dữ liệu không thể khôi phục: lưu phần hợp lệ, báo rõ | R7 | Approved | FR-M03-23, FR-M06-09 |
| BR-AL-06 | Lỗi khi lưu không được làm mất dữ liệu phiên; người dùng được thử lại. | GĐ1 | Không | [AI] | Proposed | FR-M03-24 |
| BR-AL-07 | Hoạt động dưới 60 giây, hoặc Ngoài trời đo được dưới 100 m, có cảnh báo; người dùng vẫn có thể quyết định lưu. Ngưỡng nghiệp vụ ban đầu, đánh giá lại khi kiểm thử. | GĐ1 | Không áp dụng ngưỡng quãng đường cho Trong nhà hoặc khi không đủ dữ liệu GPS (chỉ xét thời gian) | R9 | Approved | FR-M03-15 |
| BR-AL-08 | Người dùng có thể hủy buổi tập sau khi xác nhận; sau hủy không lưu dữ liệu. | GĐ1 | Không | R8 | Approved | FR-M03-14 |
| BR-AL-09 | Hoạt động mặc định riêng tư từ GĐ1. | GĐ1 | Chỉ đổi khi người dùng chủ động chia sẻ (GĐ4) | R5 HR-6 | Approved | FR-M03-17, FR-XM01-03 |
| BR-AL-10 | Tự động tạm dừng mặc định tắt. | GĐ1 | Người dùng bật theo ý muốn | R7 | Approved | FR-M03-05, FR-M03-11 |
| BR-AL-11 | Ghi nhận hoạt động không yêu cầu đăng nhập. | GĐ1 | Không | R5 HR-4 | Approved | FR-M03-07, FR-M01-06 |

## GPS và Map (BR-GM)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-GM-01 | Ghi Ngoài trời cần quyền vị trí; thiếu quyền thì không bắt đầu và hướng dẫn cấp quyền hoặc dùng Trong nhà. | GĐ1 | Không | [AI]; FR-M02-06 | Proposed | FR-M02-06, FR-M03-07 |
| BR-GM-02 | Khi mất hoặc yếu GPS: giữ thời gian hoạt động, đánh dấu đoạn thiếu dữ liệu, không tự nội suy tuyến đường chưa xác minh. | GĐ1, Ngoài trời | Không | R7 | Approved | FR-M03-20 |
| BR-GM-03 | Điểm GPS bất thường hoặc độ chính xác thấp không đưa vào tính quãng đường; ngưỡng do kiến trúc/RE xác định. | GĐ1 | Không | [AI]; R-5 | Pending | FR-M03-29 |
| BR-GM-04 | Đoạn thiếu dữ liệu không cộng quãng đường. | GĐ1 | Không | R7 (không nội suy) | Approved | FR-M03-20 |
| BR-GM-05 | Bản đồ nền cần mạng; thiếu mạng vẫn ghi và lưu hoạt động; bản đồ nền có thể không hiển thị. | GĐ1 | Không | R7 | Approved | FR-M03-25 |
| BR-GM-06 | Khi chia sẻ, người dùng có thể ẩn điểm đầu/cuối và bật/tắt hiển thị tuyến đường. | GĐ4 | Không | R2 OQ-14a; R6 | Approved | FR-M15-06, FR-M15-07 |

## Indoor Tracking (BR-IN)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-IN-01 | Chế độ Trong nhà không dùng GPS. | GĐ1 | Không | R3 | Approved | FR-M03-19 |
| BR-IN-02 | Ước tính từ cảm biến nếu phù hợp; nếu không đủ dữ liệu thì chỉ ghi nhận thời gian. | GĐ1 | Không | R7 | Approved | FR-M03-19, FR-M03-30 |
| BR-IN-03 | Không tạo quãng đường hoặc calo giả khi không thể đo hoặc ước tính; hiển thị '--'. | GĐ1 | Không | R7 | Approved | FR-M03-30, FR-M04-13, FR-XM02-05 |
| BR-IN-04 | Hoạt động Trong nhà không có tuyến đường; không xuất GPX; chia sẻ không kèm bản đồ. | GĐ1, GĐ4, GĐ5 | Không | [AI] | Proposed | FR-M04-07, FR-M20-01, FR-M14-01 |
| BR-IN-05 | Loại cảm biến, điều kiện 'phù hợp' và độ tin cậy tối thiểu để hiển thị ước tính. | GĐ1 | Không | RE-7 | Pending | FR-M03-19 |
| BR-IN-06 | Không tạo tuyến đường giả cho hoạt động Trong nhà; chỉ hiển thị chỉ số đo được hoặc ước tính hợp lý. | GĐ1 | Không | R7, R8 | Approved | FR-M03-19, FR-M03-30 |

## Distance, Duration, Pace, Speed (BR-DM)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-DM-01 | Quãng đường Ngoài trời tính từ lộ trình GPS hợp lệ. | GĐ1 | Không | PROVIDED | Approved | FR-XM02-01 |
| BR-DM-02 | Phân biệt tổng thời gian buổi tập, thời gian vận động và thời gian tạm dừng; thời gian tạm dừng không tính vào thời gian vận động; pace trung bình dùng thời gian vận động. | GĐ1 | Không | R8 | Approved | FR-M03-28, FR-XM02-02 |
| BR-DM-03 | Chạy bộ và đi bộ ưu tiên pace; đạp xe ưu tiên tốc độ. | GĐ1 | Không | R7 | Approved | FR-M03-08, FR-M03-27, FR-XM02-03 |
| BR-DM-04 | Khi quãng đường bằng 0, pace và tốc độ hiển thị '--'. | GĐ1 | Không | [AI] | Proposed | FR-XM02-03 |
| BR-DM-05 | Số liệu hiển thị theo đơn vị người dùng chọn; đổi đơn vị không làm thay đổi dữ liệu gốc. | GĐ1 | Không | R2, R3; CR-02f | Approved | FR-M04-12, FR-M05-02, FR-XM02-07 |
| BR-DM-06 | Giá trị không đo hoặc không ước tính được hiển thị '--', không hiển thị 0. | GĐ1 | Không | R7 (không giả dữ liệu) | Proposed | FR-M04-13 |

## Calories (BR-CAL)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-CAL-01 | Calo luôn là ước tính và được gắn nhãn 'ước tính'. | Mọi GĐ | Không | PROVIDED; C-2 | Approved | FR-XM02-04 |
| BR-CAL-02 | Calo áp dụng cho chạy bộ, đi bộ, đạp xe. | GĐ1 | Không | R3 | Approved | FR-XM02-04 |
| BR-CAL-03 | Khi thiếu thông tin cá nhân cần cho calo: hiển thị '--' và nhắc bổ sung; không dùng giá trị mặc định. | GĐ1 | Không | R7 | Approved | FR-M05-12, FR-XM02-06 |
| BR-CAL-04 | Công thức và dữ liệu đầu vào tính calo. | GĐ1 | Không | RE-4 | Pending | FR-XM02-04 |
| BR-CAL-05 | Calo Trong nhà chỉ hiển thị khi ước tính được; nếu không '--'. | GĐ1 | Không | R7 | Proposed | FR-XM02-05 |
| BR-CAL-06 | Calo của một hoạt động dùng thông tin cá nhân tại thời điểm hoạt động; cân nặng thay đổi sau không làm đổi calo đã lưu. | GĐ1 | Không | CR-02e | Proposed | FR-XM02-08 |

## Steps (BR-ST)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-ST-01 | Đếm bước hằng ngày là chức năng riêng, tách khỏi ghi nhận hoạt động GPS. | GĐ2 | Không | R2 OQ-05 | Approved | FR-M07-01 |
| BR-ST-02 | Quãng đường và calo ngày từ bước là ước tính, cần thông tin cá nhân. | GĐ2 | Không | RE-4 | Pending | FR-M07-03, FR-M07-04, FR-XM02-09 |
| BR-ST-03 | Điều kiện để một ngày được tính là 'ngày vận động' (thiết kế gợi ý 5.000 bước). | GĐ2 | Không | UI X-4; RE-2 | Pending | FR-M07-07, FR-M09-02 |
| BR-ST-04 | Chuyển ngày và múi giờ. | GĐ2 | Không | RE-2 | Pending | FR-M07-07 |
| BR-ST-05 | Khi nhiều nguồn cùng ghi một hoạt động, chỉ ghi nhận một lần; quy tắc ưu tiên chưa quyết. | GĐ2 | Không | R1 OQ-09; RE-10 | Pending | FR-M10-04 |

## History (BR-HI)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-HI-01 | Lịch sử sắp theo thời gian, mới nhất trước. | GĐ1 | Không | [AI] | Proposed | FR-M04-01, FR-M04-06 |
| BR-HI-02 | Sửa tên hoặc ghi chú không làm thay đổi số liệu của hoạt động. | GĐ1 | Không | R5 HR-8 | Proposed | FR-M04-08, FR-M04-09 |
| BR-HI-03 | Xóa hoạt động phải có xác nhận; sau xóa cập nhật lại thống kê, mục tiêu, Streak và xử lý bài đăng cộng đồng liên quan. | GĐ1 (cộng đồng từ GĐ4, Streak từ GĐ2) | Không | R7 | Approved | FR-M04-10, FR-M04-11 |
| BR-HI-04 | Xóa hoạt động không có thùng rác ở phiên bản đầu (không hoàn tác). | GĐ1 | Không | R9 | Approved | FR-M04-10 |
| BR-HI-08 | Chi tiết xóa dữ liệu đồng bộ, bản sao và bài đăng cộng đồng khi xóa hoạt động phải được đặc tả. | GĐ3–4 | Không | R9; RE-19 | Pending | FR-M04-10, FR-M04-11, FR-M14-11 |
| BR-HI-05 | Hoạt động bị bỏ chưa lưu không xuất hiện trong lịch sử. | GĐ1 | Không | [AI] | Proposed | FR-M03-14 |
| BR-HI-06 | Hoạt động Trong nhà hiển thị đánh dấu Trong nhà và không có bản đồ. | GĐ1 | Không | UI-08 | Proposed | FR-M04-02, FR-M04-07 |
| BR-HI-07 | Lịch sử hỗ trợ xem chi tiết, lọc, sửa tên, ghi chú và xóa có xác nhận. Tiêu chí lọc đề xuất AI: loại hoạt động, tháng/khoảng thời gian (chưa duyệt). | GĐ1 | Không | R8; [AI] (tiêu chí) | Approved | FR-M04-03, FR-M04-07, FR-M04-08, FR-M04-10 |

## Goals và Streak (BR-GS)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-GS-01 | Có hai mục tiêu riêng: số ngày vận động và số buổi luyện tập. | GĐ2 | Không | R3 | Approved | FR-M09-02, FR-M09-03 |
| BR-GS-02 | Mục tiêu của một buổi tập khác mục tiêu ngày, tuần, tháng; GĐ1 chỉ luyện tập tự do. | GĐ1–2 | Không | R6 PRD-07 | Approved | FR-M03-04, FR-M09-04 |
| BR-GS-03 | Streak tính theo tuần theo mục tiêu tuần. | GĐ2 | Không | R1 OQ-10 | Approved | FR-M09-05 |
| BR-GS-04 | Quy tắc chi tiết của Streak (điều kiện giữ, đứt, khôi phục). | GĐ2 | Không | RE-3 | Pending | FR-M09-05 |
| BR-GS-05 | Định nghĩa 'buổi luyện tập hoàn thành' và 'người dùng hoạt động'. | GĐ1–2 | Không | D-3; RE-2 | Pending | FR-M09-03, FR-M08-05 |
| BR-GS-06 | Sửa hoặc xóa hoạt động làm mục tiêu và Streak được tính lại. | GĐ2 | Không | R7 | Approved | FR-M09-05, FR-M04-11 |

## Weight Tracking (BR-WT)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-WT-01 | Cân nặng có một nguồn dữ liệu thống nhất giữa hồ sơ và theo dõi cân nặng. | GĐ1–2 | Không | R7 | Approved | FR-M11-06, FR-M05-11 |
| BR-WT-02 | Cân nặng hiển thị theo kg hoặc lb theo cài đặt; dữ liệu gốc không đổi. | GĐ2 | Không | R2 | Approved | FR-M11-01 |
| BR-WT-03 | Cân nặng là dữ liệu sức khỏe; không gửi vào analytics thông thường. | Mọi GĐ | Không | R7; R-11 | Approved | FR-XM01-11, FR-M11-01 |
| BR-WT-04 | Khoảng giá trị cân nặng hợp lệ. | GĐ1–2 | Không | [AI] | Pending | FR-M05-11, FR-M11-01 |
| BR-WT-05 | Theo dõi cân nặng thuộc Free hay Premium. | GĐ5 | Không | RE-5 | Pending | FR-M11-01 |

## Account và Data Sync (BR-AS)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-AS-01 | Đăng nhập là tùy chọn; không bắt buộc để dùng chức năng cá nhân. | GĐ3 | Không | R1; R5 | Approved | FR-M12-01, FR-M12-02 |
| BR-AS-02 | Khi đăng nhập, dữ liệu cục bộ được hợp nhất với dữ liệu tài khoản; quy tắc xử lý trùng và xung đột chưa quyết. | GĐ3 | Không | RE-6 | Pending | FR-M13-03, FR-M13-02 |
| BR-AS-03 | Xóa tài khoản kèm xóa dữ liệu liên quan; quy trình chi tiết chưa quyết. | GĐ3 | Không | C-3; RE-9 | Pending | FR-M12-05 |
| BR-AS-04 | Hoạt động vẫn mặc định riêng tư sau khi đăng nhập hoặc đồng bộ. | GĐ3 | Không | R5 HR-6 | Approved | FR-M12-01, FR-XM01-03 |
| BR-AS-05 | Thông tin cá nhân được thiết lập hoặc chỉnh sửa mà không cần đăng nhập. | GĐ1 | Không | R8 | Approved | FR-M05-11, FR-M05-14 |

## Community (BR-CM)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-CM-01 | Chia sẻ lên cộng đồng do người dùng chủ động; không tự động chia sẻ. | GĐ4 | Không | R5 HR-6; R6 | Approved | FR-M14-01 |
| BR-CM-02 | Chia sẻ chỉ trong ứng dụng; chia sẻ ra mạng xã hội hoặc ứng dụng ngoài thuộc Future Roadmap. | GĐ4 | Không | R6 PRD-08; L-8 | Approved | FR-M14-01 |
| BR-CM-03 | Hồ sơ công khai chỉ hiển thị dữ liệu cần thiết; trường cụ thể: tên hiển thị, ảnh đại diện, số liệu tổng hợp, bài công khai (đề xuất). | GĐ4 | Không | R6, R7; OD-20 | Proposed | FR-M14-09 |
| BR-CM-04 | Bài đăng có đối tượng xem: công khai, người theo dõi, chỉ mình tôi. | GĐ4 | Không | UI-31; R2 | Proposed | FR-M15-05 |
| BR-CM-05 | Người bị chặn không thấy nội dung và tương tác của nhau. | GĐ4 | Không | R2 OQ-08 | Proposed | FR-M15-03 |
| BR-CM-06 | Báo cáo nội dung vi phạm chuyển tới quản trị viên. | GĐ4 | Không | R3 OQ-18 | Approved | FR-M15-01, FR-M15-02, FR-M16-01 |
| BR-CM-07 | Khi hoạt động gốc bị xóa, bài đăng liên quan bị gỡ (đề xuất); khi sửa tên/ghi chú, bài đăng cập nhật theo. | GĐ4 | Không | R7; OD-07 | Proposed | FR-M14-11 |
| BR-CM-08 | Hoạt động Trong nhà khi chia sẻ không kèm bản đồ. | GĐ4 | Không | [AI] | Proposed | FR-M14-01 |
| BR-CM-09 | Quyền hạn, quy trình và mức xử lý của quản trị viên. | GĐ4 | Không | RE-8; D-4 | Pending | FR-M16-04, FR-M16-05 |

## Privacy (BR-PV)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-PV-01 | Chỉ thu thập dữ liệu tối thiểu cần cho chức năng đã duyệt. | Mọi GĐ | Không | C-3 | Approved | FR-XM01-01 |
| BR-PV-02 | Xin quyền theo ngữ cảnh chức năng; không xin tất cả quyền khi không cần. | Mọi GĐ | Không | R7 | Approved | FR-M02-01, FR-M02-09 |
| BR-PV-03 | Analytics thu thập dữ liệu tối thiểu; không gửi dữ liệu GPS thô hoặc dữ liệu sức khỏe vào analytics thông thường. | Mọi GĐ | Không | R7 | Approved | FR-XM01-09, FR-XM01-11 |
| BR-PV-04 | Không tuyên bố đã tuân thủ pháp lý khi chưa được xác minh. | Mọi GĐ | Không | C-4; R6 | Approved | FR-XM01-07 |
| BR-PV-05 | Dữ liệu vị trí và sức khỏe không chia sẻ nếu người dùng không chủ động chọn. | Mọi GĐ | Không | C-3 | Approved | FR-XM01-03, FR-XM01-04 |
| BR-PV-06 | Cơ chế đồng ý và danh mục sự kiện đo lường. | Mọi GĐ | Không | OD-15; RE-9 | Pending | FR-XM01-09 |
| BR-PV-07 | Thời gian lưu dữ liệu và quy trình xóa. | Mọi GĐ | Không | RE-9 | Pending | FR-XM01-04 |
| BR-PV-08 | Người dùng có thể xóa toàn bộ dữ liệu trên thiết bị từ Cài đặt, có xác nhận. | GĐ1 | Không | [AI]; OD-13 | Proposed | FR-XM01-06 |

## Free/Premium (BR-FP)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-FP-01 | Build nội bộ GĐ1–4 mở các tính năng đã triển khai; chưa tích hợp Ads và thanh toán Premium. | GĐ1–4 | Không | R5 HR-5 | Approved | FR-M17-06 |
| BR-FP-02 | Từ GĐ5: Free có quảng cáo; Premium không quảng cáo. | GĐ5 | Không | R2 | Approved | FR-M17-06, FR-M18-02 |
| BR-FP-03 | Người dùng mới có 1 tháng Premium miễn phí; sau đó về Free có quảng cáo nếu không đăng ký; điều kiện đủ hạn, hủy, gia hạn chưa quyết. | GĐ5 | Không | R1, R2; RE-1 | Pending | FR-M17-02, FR-M17-07 |
| BR-FP-04 | Giá tháng 39.000đ; giá năm tham chiếu 327.600đ (giảm 30%); giá thực tế theo thị trường. | GĐ5 | Không | R1, R2 | Approved | FR-M17-01 |
| BR-FP-05 | Premium gồm: không quảng cáo, phân tích pace chi tiết, so sánh buổi, xu hướng dài hạn, báo cáo nâng cao, xuất GPX. | GĐ5 | Không | R2 OQ-07a; R5 HR-2 | Approved | FR-M19-01, FR-M20-01 |
| BR-FP-06 | Ranh giới thống kê cơ bản và nâng cao. | GĐ5 | Không | RE-5 | Pending | FR-M19-01 |

## Ads (BR-AD)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-AD-01 | Quảng cáo chỉ ở các màn được chọn theo spec riêng; spec chưa có. | GĐ5 | Không | R1; L-5 | Pending | FR-M18-01 |
| BR-AD-02 | Premium và trải nghiệm miễn phí 1 tháng không thấy quảng cáo. | GĐ5 | Không | R2 | Approved | FR-M18-02 |
| BR-AD-03 | Lỗi tải quảng cáo không được chặn chức năng. | GĐ5 | Không | [AI] | Proposed | FR-M18-01 |
| BR-AD-04 | Đồng ý dữ liệu quảng cáo theo yêu cầu pháp lý. | GĐ5 | Không | RE-9 | Pending | FR-M18-03 |

## Localization (BR-LC)

| ID | Nội dung | Phạm vi | Ngoại lệ | Nguồn | Trạng thái | FR liên quan |
|---|---|---|---|---|---|---|
| BR-LC-01 | Hỗ trợ 9 ngôn ngữ (Tiếng Việt, English, Español, Français, Deutsch, Português, 日本語, 한국어, 中文) và tùy chọn Theo thiết bị. | GĐ1 | Không | R4 | Approved | FR-M05-06 |
| BR-LC-02 | Ngôn ngữ dự phòng là English. | GĐ1 | Không | R7 | Approved | FR-M05-07, FR-M01-05 |
| BR-LC-03 | Português là Português (Brasil); 中文 là Chinese Simplified. | GĐ1 | Không | R7 | Approved | FR-M05-06 |
| BR-LC-04 | Giao diện gồm Light, Dark, System Default; mặc định theo hệ thống. | GĐ1 | Không | R4; R7 | Approved | FR-M05-09, FR-M05-10 |
| BR-LC-05 | Đơn vị: km/mi, kg/lb, cm và ft/in. | GĐ1 | Không | R2, R3 | Approved | FR-M05-02, FR-M05-03, FR-M05-04 |
| BR-LC-06 | Định dạng ngày, giờ, số theo ngôn ngữ/khu vực. | GĐ1 | Không | [AI] | Proposed | FR-XM02-07 |
| BR-LC-07 | Văn bản trong 3 video onboarding hiện bằng tiếng Anh; cách bản địa hóa chưa quyết. | GĐ1 | Không | RE-13 | Pending | FR-M01-05 |

## Thống kê

Tổng **98** quy tắc trong 15 nhóm: Approved **53**, Proposed **23**, Pending **22**.

---
*Hết Business Rules V0.1. Draft; Proposed và Pending chưa được phê duyệt.*
