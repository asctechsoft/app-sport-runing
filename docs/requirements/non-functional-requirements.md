# Non-Functional Requirements – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** |
| Trạng thái | **Draft – Pending Human Review** |
| Đầu vào | `functional-requirements.md` V0.4, `PRD.md` V1.1, quyết định Human R1–R7 |

## Quy ước
- ID: `NFR-<Nhóm>-<nn>`. Mỗi NFR có mô tả, phương pháp đo, tiêu chí đề xuất, nguồn, ưu tiên, giai đoạn áp dụng và cơ sở.
- **Cơ sở:** *Nguyên tắc đã duyệt* (có căn cứ từ quyết định Human; **ngưỡng số liệu nếu có vẫn chỉ là đề xuất**); *Đề xuất* (AI đề xuất, chưa duyệt); *Pending* (chưa có căn cứ, **không đặt ngưỡng**).
- **Mọi con số trong cột tiêu chí là ví dụ đề xuất, không phải yêu cầu được duyệt.** Chưa chọn công nghệ.
- Ưu tiên: P0/P1/P2 sơ bộ. Giai đoạn: 1–6 hoặc nhiều giai đoạn.

## Performance (NFR-PF)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-PF-01 | Thời gian từ mở ứng dụng đến Home tương tác được. | Đo trên thiết bị tham chiếu, khởi động nguội | Ví dụ ≤ 3 giây trên thiết bị tầm trung; ngưỡng cần Human xác nhận | [AI] | P1 | 1 | Đề xuất |
| NFR-PF-02 | Thời gian từ chạm Bắt đầu đến khi ghi nhận bắt đầu (sau đếm ngược). | Đo từ thao tác đến mốc ghi đầu tiên | Ví dụ ≤ 1 giây (không tính chờ GPS) | [AI] | P1 | 1 | Đề xuất |
| NFR-PF-03 | Cập nhật số liệu trực tiếp khi đang ghi mượt, không giật. | Quan sát tần suất cập nhật | Ví dụ cập nhật mỗi giây | UI-04 | P1 | 1 | Đề xuất |
| NFR-PF-04 | Mở Lịch sử và chi tiết với khối lượng dữ liệu lớn. | Đo với tập dữ liệu mẫu lớn | Ví dụ ≤ 2 giây với 1.000 hoạt động | [AI] | P2 | 1 | Đề xuất |
| NFR-PF-05 | Lưu hoạt động hoàn tất nhanh để người dùng không phải chờ lâu. | Đo thời gian lưu | Ví dụ ≤ 2 giây | [AI] | P1 | 1 | Đề xuất |

## GPS Accuracy (NFR-GA)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-GA-01 | Quãng đường ghi nhận sát với quãng đường thực tế trong điều kiện tốt. | So sánh với tuyến đo chuẩn ngoài trời | Sai lệch tối đa theo ngưỡng do Human quyết định (chưa có căn cứ) | PROVIDED; R-5 | P0 | 1 | Pending |
| NFR-GA-02 | Loại bỏ điểm GPS nhiễu để không làm tăng quãng đường. | Thử trên dữ liệu có nhiễu | Quãng đường không tăng bất thường do điểm nhiễu; ngưỡng Pending | BR-GM-03 | P0 | 1 | Pending |
| NFR-GA-03 | Không nội suy tuyến đường chưa xác minh khi mất GPS. | Mô phỏng mất tín hiệu | Đoạn mất tín hiệu được đánh dấu; không có quãng đường bịa | R7 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-GA-04 | Pace và tốc độ phản ánh đúng dữ liệu, không nhảy bất thường. | Thử với dữ liệu chuẩn | Ngưỡng làm mịn Pending | [AI] | P1 | 1 | Pending |

## Battery Consumption (NFR-BC)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-BC-01 | Mức hao pin khi ghi Ngoài trời không vượt mức chấp nhận được so với ứng dụng tương đương. | Đo hao pin trong 60 phút ghi trên thiết bị tham chiếu | Ngưỡng do Human quyết định; đề xuất lập mức tham chiếu rồi so sánh | P-3; R-5 | P0 | 1 | Pending |
| NFR-BC-02 | Mức hao pin khi ứng dụng ở nền không ghi hoạt động. | Đo hao pin nền 8 giờ | Gần như không đáng kể; ngưỡng Pending | [AI] | P1 | 1 | Pending |
| NFR-BC-03 | Đếm bước hằng ngày không gây hao pin đáng kể. | Đo hao pin 24 giờ | Ngưỡng Pending | P-3 | P1 | 2 | Pending |

## Background Execution (NFR-BG)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-BG-01 | Ghi nhận tiếp tục khi màn hình tắt hoặc thiết bị bị khóa, trong giới hạn hệ điều hành. | Thử ghi 60 phút với màn hình tắt | Không mất dữ liệu đã ghi; cảnh báo nếu hệ điều hành hạn chế | R7; FR-M03-21 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-BG-02 | Có chỉ báo phiên đang ghi khi ứng dụng ở nền. | Kiểm tra thông báo/chỉ báo | Hiển thị chỉ báo khi ghi | FR-M03-22 | P1 | 1 | Đề xuất |
| NFR-BG-03 | Ứng dụng nhận biết bị hệ điều hành dừng và hỗ trợ khôi phục. | Mô phỏng bị dừng | Phiên được khôi phục theo FR-M03-23 | R7 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-BG-04 | Hướng dẫn người dùng cấu hình khi hệ điều hành hạn chế hoạt động nền. | Kiểm tra trên các nhà sản xuất thiết bị phổ biến | Có hướng dẫn rõ ràng | PRD 9.2 | P1 | 1 | Đề xuất |

## Reliability (NFR-RL)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-RL-01 | Không mất dữ liệu hoạt động đã ghi khi ứng dụng lỗi hoặc bị dừng. | Thử lỗi/dừng đột ngột | Dữ liệu khôi phục được trong giới hạn hệ điều hành | R7 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-RL-02 | Tỷ lệ phiên ghi hoàn tất không lỗi. | Thống kê từ build nội bộ | Ngưỡng Pending (chưa có căn cứ) | [AI] | P1 | 1 | Pending |
| NFR-RL-03 | Tỷ lệ ứng dụng không bị sập (crash-free). | Thống kê từ công cụ kiểm thử | Ngưỡng Pending | [AI] | P1 | 1 | Pending |
| NFR-RL-04 | Lỗi lưu được xử lý: giữ dữ liệu, thông báo, cho thử lại. | Mô phỏng lỗi lưu | Không mất dữ liệu | FR-M03-24 | P0 | 1 | Nguyên tắc đã duyệt |

## Offline Availability (NFR-OF)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-OF-01 | Ghi nhận, lưu, xem lịch sử, chi tiết, sửa, xóa hoạt động khi không có Internet. | Thử ở chế độ máy bay | Mọi chức năng GĐ1 trừ bản đồ nền hoạt động | R7 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-OF-02 | Bản đồ nền khi mất mạng hiển thị trạng thái phù hợp, không chặn ghi nhận. | Thử mất mạng khi đang ghi | Tuyến vẫn hiển thị trên nền trống | R7 | P1 | 1 | Nguyên tắc đã duyệt |
| NFR-OF-03 | Đồng bộ (GĐ3) hoãn đến khi có mạng và không mất dữ liệu cục bộ. | Thử đồng bộ sau khi offline | Dữ liệu được đồng bộ sau | R1 OQ-06 | P1 | 3 | Đề xuất |

## Data Integrity (NFR-DI)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-DI-01 | Dữ liệu hoạt động nhất quán sau sửa, xóa: thống kê, mục tiêu, Streak. | Kiểm tra đối chiếu sau thao tác | Không sai lệch | R7; BR-HI-03 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-DI-02 | Đổi đơn vị không làm thay đổi dữ liệu gốc. | Đổi đơn vị qua lại | Giá trị gốc giữ nguyên | CR-02f | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-DI-03 | Dữ liệu GĐ1 tương thích khi nâng cấp bản build, không mất hoặc phải ghi lại. | Nâng cấp từ build trước | Dữ liệu cũ còn đầy đủ | R5 HR-2; CR-02 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-DI-04 | Dữ liệu GĐ1 đủ chi tiết cho phân tích nâng cao và xuất GPX ở GĐ5. | Rà soát trường dữ liệu theo FR-XM02-08 | Mọi trường cần có từ GĐ1 | R5 HR-2 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-DI-05 | Không tạo dữ liệu quãng đường hoặc calo giả. | Thử thiếu dữ liệu | Hiển thị '--' | R7 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-DI-06 | Hợp nhất và đồng bộ không nhân đôi hoặc làm mất dữ liệu. | Thử kịch bản hợp nhất | Không trùng/mất | RE-6 | P0 | 3 | Đề xuất |

## Security (NFR-SE)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-SE-01 | Dữ liệu cá nhân, vị trí, sức khỏe được bảo vệ trên thiết bị theo mức phù hợp. | Rà soát bảo mật | Mức cụ thể do Architecture và pháp lý quyết định | C-3 | P0 | 1 | Pending |
| NFR-SE-02 | Dữ liệu truyền đi (đồng bộ, cộng đồng) được bảo vệ. | Rà soát bảo mật | Cụ thể ở Architecture | C-3 | P0 | 3 | Pending |
| NFR-SE-03 | Xác thực tài khoản an toàn. | Rà soát bảo mật | Cụ thể ở Architecture | R1 OQ-06 | P0 | 3 | Pending |
| NFR-SE-04 | Công cụ quản trị chỉ cho người được phân quyền. | Kiểm thử phân quyền | Truy cập trái phép bị từ chối | R3 OQ-18 | P0 | 4 | Đề xuất |
| NFR-SE-05 | Không lưu khóa, mật khẩu hay bí mật trong tài liệu hoặc nhật ký. | Rà soát | Không có bí mật | — | P0 | 1 | Đề xuất |

## Privacy (NFR-PR)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-PR-01 | Thu thập dữ liệu tối thiểu. | Rà soát danh mục dữ liệu | Mỗi dữ liệu thu thập có lý do và chức năng | C-3 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-PR-02 | Xin quyền theo ngữ cảnh, không xin không cần thiết. | Kiểm tra luồng xin quyền | Không xin quyền ngoài ngữ cảnh | R7 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-PR-03 | Analytics không nhận GPS thô hoặc dữ liệu sức khỏe. | Rà soát sự kiện gửi đi | Không có trường nhạy cảm trong analytics | R7 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-PR-04 | Hoạt động mặc định riêng tư. | Kiểm thử mặc định | Mọi hoạt động mới ở trạng thái riêng tư | R5 HR-6 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-PR-05 | Người dùng xóa được dữ liệu của mình. | Thử xóa | Dữ liệu bị xóa theo quy trình | C-3 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-PR-06 | Không tuyên bố tuân thủ pháp lý khi chưa xác minh. | Rà soát văn bản | Không có tuyên bố chưa xác minh | C-4 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-PR-07 | Thời gian lưu dữ liệu và cơ chế đồng ý. | Xác minh pháp lý | Pending RE-9, L-4 | RE-9 | P0 | 1 | Pending |

## Accessibility (NFR-AX)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-AX-01 | Văn bản có độ tương phản đủ ở Light và Dark. | Kiểm tra độ tương phản | Theo chuẩn phổ biến (ví dụ WCAG AA); cần Human xác nhận | [AI] | P1 | 1 | Đề xuất |
| NFR-AX-02 | Hỗ trợ cỡ chữ lớn của hệ thống mà không vỡ bố cục. | Thử cỡ chữ lớn | Bố cục không vỡ | [AI] | P1 | 1 | Đề xuất |
| NFR-AX-03 | Thành phần tương tác có nhãn cho trình đọc màn hình. | Thử với trình đọc màn hình | Nhãn đầy đủ | [AI] | P2 | 1 | Đề xuất |
| NFR-AX-04 | Vùng chạm đủ lớn cho thao tác khi đang vận động. | Kiểm tra kích thước vùng chạm | Theo hướng dẫn nền tảng | [AI] | P1 | 1 | Đề xuất |

## Localization (NFR-LZ)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-LZ-01 | Mọi chuỗi giao diện có bản dịch cho 9 ngôn ngữ. | Rà soát chuỗi theo ngôn ngữ | Không còn chuỗi thiếu; thiếu thì dùng English | R4; R7 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-LZ-02 | Bố cục không vỡ ở ngôn ngữ có chuỗi dài hoặc ký tự rộng. | Thử từng ngôn ngữ | Không cắt/chồng chữ | R-9 | P1 | 1 | Đề xuất |
| NFR-LZ-03 | Định dạng ngày, giờ, số theo ngôn ngữ/khu vực. | Thử từng ngôn ngữ | Hiển thị đúng | BR-LC-06 | P1 | 1 | Đề xuất |
| NFR-LZ-04 | Đổi ngôn ngữ áp dụng ngay không mất trạng thái. | Đổi ngôn ngữ khi đang dùng | Không mất dữ liệu | FR-M05-08 | P1 | 1 | Đề xuất |

## Compatibility (NFR-CP)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-CP-01 | Hỗ trợ Android (iOS trong roadmap). | Kiểm thử trên các phiên bản được hỗ trợ | Danh sách phiên bản tối thiểu do Architecture/PO quyết định | R2; L-1 | P0 | 1 | Pending |
| NFR-CP-02 | Hoạt động trên nhiều kích thước màn hình và nhà sản xuất thiết bị. | Kiểm thử trên tập thiết bị đại diện | Tập thiết bị do PO/QA xác định | [AI] | P1 | 1 | Pending |
| NFR-CP-03 | Light, Dark, System hiển thị đúng ở mọi màn. | Kiểm tra từng màn | Không lỗi hiển thị | R4 | P0 | 1 | Nguyên tắc đã duyệt |
| NFR-CP-04 | Tích hợp nền tảng sức khỏe của điện thoại (Android trước). | Kiểm thử tích hợp | Dữ liệu đồng bộ đúng | R1 OQ-14 | P1 | 2 | Đề xuất |

## Maintainability (NFR-MT)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-MT-01 | Yêu cầu có ID và truy vết được tới nguồn. | Kiểm tra ma trận truy vết | Mọi yêu cầu có nguồn | — | P1 | 1 | Đề xuất |
| NFR-MT-02 | Chuỗi giao diện và cấu hình ngưỡng tách khỏi logic để thay đổi không cần viết lại. | Rà soát thiết kế | Ngưỡng cấu hình được | [AI] | P2 | 1 | Đề xuất |
| NFR-MT-03 | Thêm giai đoạn mới không phá dữ liệu và chức năng cũ. | Kiểm thử hồi quy theo giai đoạn | Không hồi quy | R3; CR-02 | P1 | 1 | Đề xuất |

## Scalability (NFR-SC)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-SC-01 | Hỗ trợ lượng hoạt động tích lũy lớn của một người dùng. | Thử với dữ liệu lớn | Ví dụ nhiều năm dữ liệu; ngưỡng Pending | [AI] | P2 | 1 | Pending |
| NFR-SC-02 | Hệ thống cộng đồng và đồng bộ chịu được tăng trưởng người dùng toàn cầu. | Kiểm thử tải | Quy mô mục tiêu chưa có (L-2) | R2 OQ-02 | P1 | 3 | Pending |
| NFR-SC-03 | Nội dung cộng đồng 9 ngôn ngữ vẫn kiểm duyệt được khi lượng tăng. | Đánh giá quy trình | Chưa có nhân sự/quy trình (RE-8) | R-3; R-9 | P1 | 4 | Pending |

## Observability (NFR-OB)

| ID | Mô tả | Phương pháp đo | Tiêu chí đề xuất | Nguồn | Ưu tiên | GĐ | Cơ sở |
|---|---|---|---|---|---|---|---|
| NFR-OB-01 | Theo dõi lỗi và sập ứng dụng để cải thiện chất lượng. | Rà soát khả năng ghi nhận lỗi | Không chứa GPS thô hoặc dữ liệu sức khỏe | R7 | P1 | 1 | Đề xuất |
| NFR-OB-02 | Đo các chỉ số sản phẩm đã thống nhất với dữ liệu tối thiểu. | Rà soát sự kiện | Danh mục sự kiện được duyệt | R5 HR-9; R7 | P1 | 1 | Pending |
| NFR-OB-03 | Không thu thập khi người dùng từ chối đồng ý (nếu pháp lý yêu cầu). | Thử từ chối | Không có sự kiện | OD-15 | P0 | 1 | Pending |
| NFR-OB-04 | Nhật ký lỗi không chứa dữ liệu cá nhân nhạy cảm. | Rà soát nhật ký | Không có dữ liệu nhạy cảm | R7 | P0 | 1 | Nguyên tắc đã duyệt |

## Thống kê

Tổng **63** NFR trong 15 nhóm: nguyên tắc đã duyệt **21**, đề xuất **23**, Pending **19**.

---
*Hết NFR V0.1. Chưa phê duyệt ngưỡng nào.*
