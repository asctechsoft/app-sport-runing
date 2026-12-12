# Product Requirements Document (PRD) – Sport Running

## 1. Document Information

| Mục | Giá trị |
|---|---|
| Phiên bản | **V1.1** (kế thừa V1.0; đồng bộ R7, mục 1.7) |
| Trạng thái | **PRD V1.0 được Product Owner chấp nhận (PASS WITH CONDITIONS)** theo R7. V1.1 chỉ đồng bộ quyết định R7; không mở rộng phạm vi |
| Bước quy trình | Requirement Engineering – bước 3.1 (PRD) |
| Product Owner | Human (người quyết định cuối cùng) |
| Tác giả | AI (Senior BA / Product Manager) |
| Baseline Git commit | `8dc7f88b19b8797486b1cb8f92d27d7ba08e7098` (`docs: finalize business context baseline v1.1`). Business Context hiện hành: **V1.2** (đồng bộ R5, R6; chưa commit) |
| Tên dự án | **Sport Running** (tạm thời). Tên thương mại quyết định sau, trước phát hành. "STRIDE" trong UI chỉ là tên minh họa. |

### 1.1 Nguồn tài liệu đã đối chiếu
| # | Nguồn | Ghi chú |
|---|---|---|
| S1 | `README.md` | Chỉ có tiêu đề; không có thông tin nghiệp vụ |
| S2 | `docs/requirements/business-context.md` **V1.2** (V1.1 ở commit `8dc7f88`) | **Nguồn nghiệp vụ chính thức** |
| S3 | `docs/requirements/open-questions.md` **V1.2** | Lịch sử quyết định R1–R6 theo từng câu |
| S4 | `docs/requirements/business-context-gate.md` V1.1 + phụ lục V1.2 | Có Human Approval; điều kiện chuyển tiếp; danh sách bàn giao |
| S5 | `docs/design/` | **39 tệp** = 35 màn PNG + 1 logo + 3 video onboarding. Kiểm tra lại: không đổi so với baseline (tệp sửa đổi mới nhất 10:12). Thư mục này chưa được đưa vào Git. |
| S6 | Human Decision vòng 1–4 | Ghi trong S2, S3 |
| S7 | Human Review PRD V0.1 (HR-1…HR-10) | Mục 1.5 |
| S8 | Quyết định chốt PRD-04, 07, 08, 09, 11 và cho phép đồng bộ baseline [R6] | Mục 1.5 |

Business Context V1.1 giữ ở Git `8dc7f88` (không viết lại lịch sử). V1.2 chỉ đồng bộ quyết định Human (R5, R6) theo phép của Human; chưa commit.

### 1.2 Quy ước nhãn
| Nhãn | Ý nghĩa |
|---|---|
| **[DECIDED]** | Quyết định Human (kèm vòng R1–R4). **Là yêu cầu chính thức.** |
| **[HR1]** | Quyết định Human Review PRD V0.1 (HR-1…HR-10, mục 1.5). **Là yêu cầu chính thức của PRD**; phần mở rộng so với Business Context đang chờ phê duyệt thay đổi baseline (mục 1.6). |
| **[R6]** | Quyết định chốt PRD-04, 07, 08, 09, 11 (mục 1.5). **Yêu cầu chính thức.** |
| **[BRIEF]** | Từ brief ban đầu của Product Owner. Là yêu cầu chính thức. |
| **[ASSUMED]** | **Approved Assumption**: Human chấp nhận làm cơ sở, chưa kiểm chứng (H-1…H-7). **Không phải yêu cầu đã xác minh.** |
| **[UI]** | Quan sát từ thiết kế. Có thiết kế **không đồng nghĩa** đã đặc tả; khi mâu thuẫn với quyết định, quyết định thắng. |
| **[AI]** | Đề xuất của AI. **Chưa hiệu lực** khi chưa được Human duyệt. |
| **[→RE-x]** | Câu hỏi Deferred to RE, chưa giải quyết. |
| **[→L-x]** | Deferred to Later. |

### 1.3 Lịch sử thay đổi
| Phiên bản | Ngày | Thay đổi | Trạng thái |
|---|---|---|---|
| V0.1 | 2026-12-11 | Bản nháp đầu tiên, tạo từ Business Context V1.1 | Draft, chờ Human Review |
| V0.2 | 2026-12-11 | Ghi nhận HR-1…HR-10; cập nhật M01, M03–M06, M19, M20, ma trận phụ thuộc, roadmap, 8.3; thêm yêu cầu xuyên suốt CR-01…CR-04 (4.3); thêm 1.5, 1.6, 7.5, 10.8; chuẩn hóa 10.5–10.7; đánh giá lại Phụ lục B | Draft, chờ Human Review |
| V1.0 | 2026-12-11 | Chốt PRD-04, 07, 08, 09, 11 theo R6; đồng bộ baseline V1.2; cập nhật M03, M05, M06, M09, M12, M14, M17, M21, M22, phạm vi, roadmap, 10.x; thay 10.8 bằng bảng quyết định còn lại; đánh giá Quality Gate V1.0 | Ready for Approval |

### 1.5 Quyết định Human Review PRD V0.1 (HR-1…HR-10)

| ID | Quyết định của Human | Phản ánh trong PRD | Còn lại chuyển |
|---|---|---|---|
| HR-1 | Chấp nhận cấu trúc 22 module + 2 module xuyên suốt | Mục 4.1 giữ nguyên cấu trúc; các yêu cầu xuyên suốt mới ghi ở 4.3 (**không** thêm module) | — |
| HR-2 | PRD-01: M19, M20 vào GĐ5; yêu cầu dữ liệu phải được nhận diện từ các giai đoạn trước để không mất/đổi dữ liệu khi nâng cấp | M19, M20, 6.1; CR-02 (4.3); phụ thuộc 6.2 | Chi tiết dữ liệu → Functional Requirements/NFR |
| HR-3 | Duyệt Home tối thiểu và Cài đặt rút gọn GĐ1; build Core Tracking phải có luồng trọn vẹn: bắt đầu, ghi nhận, kết thúc, xem lại | M05, M06, 6.3 | Thiết kế màn (UI/UX); luồng chi tiết → FR |
| HR-4 | Bổ sung thiết lập thông tin cá nhân cho ước tính calo; không bắt buộc đăng nhập để ghi nhận | M05, XM-02, CR-04 | Trường dữ liệu, xử lý khi thiếu thông tin → FR |
| HR-5 | PRD-02: build nội bộ GĐ1–4 mở các tính năng đã triển khai, chưa tích hợp Ads/thanh toán; GĐ5 mới áp quyền lợi Free/Premium chính thức | 7.5, J1 | Cách bật tính năng ở build nội bộ → FR; ranh giới Free/Premium → RE-5 |
| HR-6 | PRD-03: hoạt động mặc định riêng tư từ GĐ1; chia sẻ công khai ở GĐ4 | M03, M14, M15, CR-03 | Quy tắc chuyển trạng thái riêng tư → Business Rules |
| HR-7 | PRD-05: giữ 3 video onboarding làm tài nguyên thiết kế; nội dung, nút, điều hướng, thời điểm xin quyền làm rõ ở RE và UI/UX | M01 | RE-15; UI/UX |
| HR-8 | PRD-06: bổ sung màn chi tiết hoạt động: xem tuyến đường, chỉ số, sửa tên/ghi chú, xóa hoạt động | M04 | Ảnh hưởng của xóa đến thống kê, Streak, cộng đồng → FR và Business Rules |
| HR-9 | PRD-10: bổ sung yêu cầu đo lường chỉ số sản phẩm xuyên suốt; thu thập tối thiểu; riêng tư; không tự đặt KPI; chưa chọn công nghệ Analytics | CR-01, 8.3 | Chi tiết sự kiện, đồng ý → FR/NFR, RE-9 |
| HR-10 | Chấp nhận ưu tiên P0/P1/P2 ở mức sơ bộ; tiếp tục kiểm tra phụ thuộc và thứ tự | 4.1, 6.2 (thêm phụ thuộc mới) | Kiểm tra tiếp ở các bước sau |

#### Quyết định chốt R6 (PRD-04, 07, 08, 09, 11)
| ID | Quyết định | Phản ánh |
|---|---|---|
| PRD-04 | Tách Cài đặt và Hồ sơ: GĐ1 Cài đặt cơ bản (ngôn ngữ, đơn vị, giao diện, quyền truy cập, thông tin cá nhân); GĐ3 tài khoản, hồ sơ, đăng nhập, sao lưu, đồng bộ; GĐ4 hồ sơ cộng đồng, theo dõi, tương tác xã hội; GĐ5 Premium và quản lý gói. Không hiển thị chức năng chưa triển khai trong build trước | M05, M06, M12, M14, M17 |
| PRD-07 | GĐ1: luyện tập tự do (chạy bộ, đi bộ, đạp xe) và Trong nhà; mục tiêu quãng đường, thời gian, calo, nâng cao làm rõ ở FR GĐ2; phân biệt mục tiêu buổi với mục tiêu ngày/tuần/tháng | M03, M09 |
| PRD-08 | Cộng đồng: feed, chia sẻ hoạt động hoàn thành, tìm kiếm người dùng theo tên, theo dõi/bỏ theo dõi, thích, bình luận, hồ sơ công khai tối thiểu, quản lý bài đăng của mình, báo cáo, chặn, kiểm duyệt/quản trị, kiểm soát riêng tư và tuyến đường. Chia sẻ trong ứng dụng; **chia sẻ ngoài → Future Roadmap (L-8)** | M14, M15, M16 |
| PRD-09 | Build nội bộ dùng kênh góp ý ngoài ứng dụng; M21 hoàn thiện ở GĐ6 | M21 |
| PRD-11 | Trợ giúp, Điều khoản, Chính sách thuộc phạm vi; yêu cầu quyền riêng tư/dữ liệu từ GĐ1, cập nhật khi có tài khoản, đồng bộ, cộng đồng, thanh toán; hoàn thiện Privacy Policy, ToS và xác minh pháp lý trước phát hành; không tuyên bố tuân thủ khi chưa xác minh | M21, M22, XM-01 |

### 1.6 Đồng bộ Business Context baseline (BCP-1…BCP-7)

> Human cho phép áp dụng các BCP nằm trong quyết định đã xác nhận [R6]. Cả 7 BCP đều nằm trong quyết định và đã được áp dụng vào Business Context **V1.2** (xem `business-context.md` mục 14). Baseline V1.1 giữ ở commit `8dc7f88`.

| ID | Đề xuất thay đổi baseline | Mục baseline bị ảnh hưởng | Từ |
|---|---|---|---|
| BCP-1 | Thêm vào In Scope: màn chi tiết hoạt động, sửa tên/ghi chú, xóa hoạt động (GĐ1) | 1, 8.1, 8.3, 8.6 | HR-8 |
| BCP-2 | Chuyển Home tối thiểu, Cài đặt rút gọn, Thông tin cá nhân (GĐ1) từ [AI] chưa duyệt sang Decided | 8.3, 8.5, RE-16 | HR-3, HR-4 |
| BCP-3 | Gán phân tích nâng cao và xuất GPX vào GĐ5; ghi yêu cầu dữ liệu liên tục từ GĐ1 | 8.3, 8.4 | HR-2 |
| BCP-4 | Thêm yêu cầu xuyên suốt đo lường chỉ số sản phẩm (thu thập tối thiểu, không KPI, chưa chọn công nghệ) | 10, 11 | HR-9 |
| BCP-5 | Ghi hoạt động mặc định riêng tư từ GĐ1; chia sẻ công khai GĐ4 | 8.3, C-3 | HR-6 |
| BCP-6 | Làm rõ nguyên tắc build nội bộ GĐ1–4 mở tính năng, chưa có Ads/IAP | 8.2 | HR-5 |
| BCP-7 | Thu hẹp RE-15: giữ 3 video làm tài nguyên thiết kế | 12 (RE-15) | HR-7 |

Trạng thái: **Applied (V1.2, chưa commit)**. Không BCP nào vượt quyết định đã xác nhận.

### 1.4 Phạm vi tài liệu này
PRD này ở mức **sản phẩm và module**. **Chưa** bao gồm: Functional Requirements, Non-functional Requirements chi tiết, User Stories, Business Rules, Acceptance Criteria, công nghệ, thiết kế CSDL/API (các bước sau).

---

### 1.7 Đồng bộ V1.1 – quyết định R7
Chấp nhận Business Context V1.2 và PRD V1.0 (PASS WITH CONDITIONS). Áp dụng R7: Trong nhà không GPS (cảm biến hoặc chỉ thời gian, không dữ liệu giả); mất GPS giữ thời gian và đánh dấu đoạn thiếu; mất Internet vẫn ghi; khôi phục Tiếp tục/Lưu/Bỏ; xóa có xác nhận và cập nhật thống kê, mục tiêu, Streak, bài đăng; Auto Pause mặc định tắt; pace/tốc độ; English dự phòng, pt-BR, zh-Hans; giao diện theo hệ thống; một nguồn cân nặng; hồ sơ công khai tối thiểu; quyền theo ngữ cảnh; analytics tối thiểu, không GPS thô/sức khỏe. Phạm vi, mô hình kinh doanh, 9 ngôn ngữ, roadmap không đổi. Chi tiết yêu cầu: `functional-requirements.md` V0.2 và các tài liệu RE liên quan; kết quả Gate: `requirement-quality-gate.md`.

## 2. Product Overview

### 2.1 Tầm nhìn sản phẩm [ASSUMED]
> Một ứng dụng để ghi lại mọi hành trình chạy bộ, đi bộ, đạp xe và số bước hằng ngày; hiểu tiến bộ của mình; giữ vững thói quen – cùng cộng đồng thân thiện và riêng tư. *(Value Proposition, Approved Assumption R3)*

### 2.2 Bài toán cần giải quyết [ASSUMED]
1. Người tập cần một công cụ đơn giản ghi lại buổi vận động bằng GPS và đếm bước, không phải dùng nhiều ứng dụng.
2. Người dùng khó duy trì thói quen nếu thiếu nhắc nhở, mục tiêu, cảm giác tiến bộ.
3. Người dùng muốn kết nối cộng đồng nhưng lo ngại lộ vị trí.
4. Doanh nghiệp cần sản phẩm thu hút, giữ chân và tạo doanh thu.

### 2.3 Mục tiêu sản phẩm
| ID | Mục tiêu | Trạng thái |
|---|---|---|
| G-1 | Ghi nhận chính xác, dễ dùng cho chạy bộ, đi bộ, đạp xe; đếm bước hằng ngày; theo dõi cân nặng | [ASSUMED]; phần cân nặng [DECIDED R4] |
| G-2 | Hình thành và duy trì thói quen vận động | [ASSUMED] |
| G-3 | Cộng đồng an toàn, riêng tư, có kiểm duyệt | [ASSUMED] |
| G-4 | Doanh thu từ quảng cáo (Free) và IAP tháng/năm | [DECIDED R1/R2] |
| G-5 | Tiếp cận người dùng toàn cầu qua 9 ngôn ngữ và 3 chế độ giao diện | [DECIDED R4] |

### 2.4 Giá trị mang lại [ASSUMED]
Ghi nhận chính xác; hiểu tiến bộ; duy trì thói quen; kết nối an toàn; Premium: phân tích sâu, không quảng cáo.

### 2.5 Đối tượng sử dụng
| ID | Nhóm | Mô tả | Trạng thái |
|---|---|---|---|
| U-A | Người mới tập / đi bộ | Dễ dùng, mục tiêu rõ, động lực | [ASSUMED] |
| U-B | Người chạy bộ/đạp xe thường xuyên | GPS chính xác, pace, kỷ lục, so sánh buổi tập | [ASSUMED] |
| U-C | Người dùng xã hội | Cộng đồng, theo dõi, quyền riêng tư | [ASSUMED] |
| U-D | Người dùng Premium | Có gói trả phí hoặc đang trong 1 tháng trải nghiệm | [DECIDED R2] |
| U-E | Quản trị viên nội dung | Kiểm duyệt cộng đồng | [DECIDED R2/R3] |
| U-F | Khách (chưa đăng nhập) | Dùng ứng dụng không cần tài khoản ("Để sau") | [DECIDED R1], [UI] |

Độ tuổi, quốc gia ưu tiên, trình độ: chưa xác định **[→RE-17]**.

---

## 3. Product Scope

### 3.1 In Scope [DECIDED]
- Ghi nhận hoạt động bằng GPS: **chạy bộ, đi bộ, đạp xe**; chế độ **Trong nhà** (không GPS).
- Bản đồ và thống kê buổi (quãng đường, thời gian, pace); **calo ước tính** (chạy bộ, đi bộ, đạp xe).
- Lịch sử và thống kê luyện tập; kỷ lục cá nhân; **chi tiết hoạt động, sửa tên/ghi chú, xóa hoạt động** [HR-8].
- **Home tối thiểu, Cài đặt rút gọn, thông tin cá nhân (GĐ1)**; không bắt buộc đăng nhập; **hoạt động mặc định riêng tư** [HR-3, HR-4, HR-6].
- **Đo lường chỉ số sản phẩm xuyên suốt** (thu thập tối thiểu) [HR-9].
- **Đếm bước chân hằng ngày** (chức năng riêng).
- Mục tiêu: bước/ngày; **số ngày vận động** và **số buổi luyện tập** (hai chỉ số riêng); Streak; nhắc nhở.
- **Theo dõi cân nặng**: ghi nhận, lịch sử, biểu đồ (GĐ2).
- Nguồn dữ liệu: cảm biến điện thoại, nền tảng sức khỏe của điện thoại; khử trùng lặp.
- Đăng nhập tùy chọn (Google), sao lưu/đồng bộ, xóa tài khoản/dữ liệu.
- Cộng đồng **trong ứng dụng** [R6]: feed, chia sẻ hoạt động đã hoàn thành, tìm kiếm người dùng theo tên, theo dõi/bỏ theo dõi, thích, bình luận, hồ sơ công khai tối thiểu, quản lý bài đăng của mình, báo cáo, chặn, kiểm soát riêng tư và hiển thị tuyến đường (ẩn điểm đầu/cuối); **công cụ quản trị tối thiểu**.
- Premium (IAP), **quản lý gói đăng ký**, quảng cáo, khôi phục giao dịch; **phân tích nâng cao và xuất GPX (GĐ5)** [HR-2].
- Splash (tài nguyên `img_logo.png`), onboarding, xin quyền.
- **9 ngôn ngữ + theo thiết bị; Light, Dark, System Default; km/mi, kg/lb, cm và ft/in.**
- Góp ý và hỗ trợ; đánh giá ứng dụng (GĐ6); **Trợ giúp, Điều khoản dịch vụ, Chính sách quyền riêng tư** [R6].
- Quy trình phát hành: Release Quality Gate, xác minh pháp lý.

### 3.2 Out of Scope (phiên bản hiện tại) [DECIDED]
- Di chuyển bằng **xe máy**.
- **Theo dõi dinh dưỡng.**
- Mọi chức năng chưa được Product Owner thống nhất (không tự bổ sung).

### 3.3 Future Roadmap [DECIDED]
- Theo dõi dinh dưỡng [→L-7].
- **iOS** và nền tảng sức khỏe iOS [→L-1].
- **Chia sẻ sang mạng xã hội hoặc ứng dụng bên ngoài** [→L-8] [R6].

### 3.4 Thị trường và nền tảng [DECIDED]
Thị trường **toàn cầu**. **Android trước**; iOS trong roadmap.

### 3.5 Ngôn ngữ và đơn vị đo [DECIDED R4/R2/R3]
| Hạng mục | Giá trị |
|---|---|
| Ngôn ngữ | **Theo thiết bị** + 9 ngôn ngữ: Tiếng Việt, English, Español, Français, Deutsch, Português, 日本語, 한국어, 中文 (đối chiếu với UI-11). Thay thế quyết định EN+VI của R2 |
| Chưa xác định | Biến thể Bồ Đào Nha, tiếng Trung; thời điểm hoàn tất bản dịch **[→RE-13]** |
| Quãng đường | km / mi |
| Cân nặng | kg / lb |
| Chiều cao | cm / ft-in |
| Giao diện | Light, Dark, System Default (GĐ1) |

### 3.6 Mô hình kinh doanh [DECIDED]
Quảng cáo (bản Free) + IAP; chi tiết ở mục 7.

---

## 4. Product Modules

### 4.1 Tổng quan

| ID | Module | GĐ | Ưu tiên đề xuất [AI] |
|---|---|---|---|
| M01 | First-run: Splash & Onboarding | 1 | P1 |
| M02 | Permissions & Access | 1 | P0 |
| M03 | Activity Recording (GPS & Trong nhà) | 1 | P0 |
| M04 | Activity History & Session Review | 1 | P0 |
| M05 | Settings, Localization & Appearance | 1 | P0 (đơn vị), P1 (ngôn ngữ, giao diện) |
| M06 | App Shell & Home | 1 (tối thiểu [HR-3]), 2 (đầy đủ) | P0 |
| M07 | Daily Steps & Daily Activity | 2 | P0 |
| M08 | Progress & Personal Records | 2 | P1 |
| M09 | Goals, Streak & Reminders | 2 | P1 |
| M10 | Health Data Sources | 2 | P1 |
| M11 | Weight Tracking | 2 | P1 |
| M12 | Account & Profile | 3 | P1 |
| M13 | Cloud Backup & Sync | 3 | P1 |
| M14 | Community Sharing & Feed | 4 | P1 |
| M15 | Community Safety & Privacy | 4 | P0 (trong GĐ4) |
| M16 | Admin Moderation Tool | 4 | P0 (trong GĐ4) |
| M17 | Premium & Subscription | 5 | P0 (trong GĐ5) |
| M18 | Advertising | 5 | P1 |
| M19 | Advanced Analytics (Premium) | 5 [HR-2] | P2 |
| M20 | GPX Export (Premium) | 5 [HR-2] | P2 |
| M21 | Feedback, Support & Rating | 6 | P2 |
| M22 | Release Readiness | 6 | P0 (trong GĐ6) |
| XM-01 | Privacy, Data Protection & Compliance | Xuyên suốt, bắt đầu từ RE | P0 |
| XM-02 | Activity Metrics & Estimation (pace, calo, quãng đường từ bước) | Xuyên suốt GĐ1–2 | P0 |

**Quy ước ưu tiên:** P0 = cần thiết để giai đoạn đó có giá trị/an toàn; P1 = quan trọng; P2 = có thể lùi trong giai đoạn. Ưu tiên do AI đề xuất và **được Human chấp nhận ở mức sơ bộ [HR-10]**; phụ thuộc và thứ tự tiếp tục được kiểm tra. Ưu tiên chỉ có nghĩa **trong** khuôn khổ roadmap đã duyệt; không đổi thứ tự giai đoạn.

**Danh mục ảnh UI** dùng mã UI-xx ở Phụ lục A.

---

### M01 – First-run: Splash & Onboarding
| Trường | Nội dung |
|---|---|
| Mục đích | Mở ứng dụng và dẫn người dùng mới vào sản phẩm. |
| Đối tượng | U-A, U-B, U-C, U-F |
| Tính năng cấp cao | Splash dùng tài nguyên `img_logo.png`; onboarding (3 nội dung minh họa: mục tiêu tuần/huy chương, số bước hôm nay, tuyến đường); dẫn tới xin quyền và đăng nhập tùy chọn |
| Giai đoạn | 1 |
| Ưu tiên [AI] | P1 |
| Phụ thuộc | M02, M05 (ngôn ngữ), M12 (đăng nhập tùy chọn, chỉ từ GĐ3) |
| Ảnh UI | UI-36 (logo), UI-37, UI-38, UI-39 (video onboarding) |
| Nguồn & quyết định | R1 (splash, onboarding thuộc phạm vi); R4 OQ-23 (Splash dùng `img_logo.png`, **không coi là đã thiết kế hoàn chỉnh**); R3 OQ-19 |
| Chưa làm rõ | **[→RE-15]** bố cục, hiệu ứng, thời gian, điều hướng, văn bản, nút của Splash và onboarding. Video onboarding chỉ có hình minh họa, văn bản trong video bằng tiếng Anh **[→RE-13]**. **[HR-7]** giữ 3 video làm tài nguyên thiết kế; nội dung, nút, điều hướng, thời điểm xin quyền làm rõ ở RE và UI/UX (PRD-05 đã quyết; video nhắc tính năng GĐ2 sẽ được rà ở đó) |

### M02 – Permissions & Access
| Trường | Nội dung |
|---|---|
| Mục đích | Xin và quản lý quyền cần cho từng chức năng một cách rõ ràng. |
| Đối tượng | Mọi người dùng |
| Tính năng cấp cao | Quyền vị trí (ghi lộ trình); quyền hoạt động thể chất (đếm bước); quyền thông báo (nhắc nhở, phiên chạy); trạng thái quyền và đường dẫn mở cài đặt thiết bị; thông điệp giải thích trước khi xin |
| Giai đoạn | 1 |
| Ưu tiên [AI] | P0 |
| Phụ thuộc | XM-01 |
| Ảnh UI | UI-12, UI-02 (xin vị trí), UI-14, UI-19 (xin bật đếm bước) |
| Nguồn & quyết định | R2/R3 C-3 (xin quyền rõ ràng); R4 nhấn mạnh quyền riêng tư; OQ-14 |
| Chưa làm rõ | **[→RE-9]** ràng buộc quyền riêng tư/pháp lý ảnh hưởng thiết kế; hành vi khi người dùng từ chối quyền; quyền hoạt động nền khi ghi nhận (chi tiết ở RE/Architecture) |

### M03 – Activity Recording (GPS & Trong nhà)
| Trường | Nội dung |
|---|---|
| Mục đích | Ghi lại một buổi chạy bộ, đi bộ hoặc đạp xe. |
| Đối tượng | U-A, U-B, U-F |
| Tính năng cấp cao | Chọn loại hoạt động (đi bộ/chạy bộ/đạp xe); chế độ Ngoài trời (GPS) / **Trong nhà (không GPS)**; trạng thái GPS; **luyện tập tự do ở GĐ1 [R6]** (thiết kế hiện có "Chạy tự do"); hướng dẫn giọng nói; tự động tạm dừng; đếm ngược; hiển thị trực tiếp (quãng đường, thời gian, pace, bản đồ); tạm dừng/tiếp tục; kết thúc (giữ 2 giây); khóa màn hình; màn hoàn thành; lưu hoạt động (tên, cảm nhận Nhẹ nhàng/Ổn định/Nặng, ghi chú, ảnh, quyền riêng tư); **hoạt động mặc định riêng tư [HR-6]**; không cần đăng nhập [HR-4] |
| Giai đoạn | 1 |
| Ưu tiên [AI] | P0 |
| Phụ thuộc | M02, XM-02, M05 (đơn vị) |
| Ảnh UI | UI-01, UI-02, UI-03, UI-04, UI-05, UI-06, UI-07 |
| Nguồn & quyết định | Brief (ghi GPS, tuyến đường, thống kê); R2/R3 OQ-04 (chạy bộ, đi bộ, đạp xe; bỏ xe máy); R3 (Trong nhà không GPS); R2 OQ-05 |
| Chưa làm rõ | **[→RE-7]** phương pháp ghi nhận Trong nhà; **[→RE-11]** UI Gap U-3, U-4, U-5 (công tắc Trong nhà chỉ có ở UI-01; các màn đang chạy/hoàn thành chỉ nói về chạy bộ; thứ tự hai màn trước khi chạy); **[→RE-2]** "Thời gian di chuyển" khác "Tổng thời gian" (X-6); **[R6]** mục tiêu của một buổi (quãng đường, thời gian, calo, nâng cao) → FR GĐ2 (RE-18); giọng nói trong 9 ngôn ngữ (RE-13); tính năng quản lý buổi lỡ/đã lưu (xem M04) |

### M04 – Activity History & Session Review
| Trường | Nội dung |
|---|---|
| Mục đích | Xem lại các buổi đã lưu. |
| Đối tượng | U-A, U-B, U-F |
| Tính năng cấp cao | Danh sách buổi theo tháng (tổng buổi, quãng đường, thời gian); bộ lọc; thẻ buổi (tên, giờ, Ngoài trời/Trong nhà, bản đồ thu nhỏ, quãng đường, thời gian, pace); trạng thái rỗng; **màn chi tiết hoạt động [HR-8]: xem tuyến đường và chỉ số, sửa tên hoặc ghi chú, xóa hoạt động** |
| Giai đoạn | 1 |
| Ưu tiên [AI] | P0 |
| Phụ thuộc | M03; xóa/sửa ảnh hưởng ngược M08, M09, M14 (CR-02) |
| Ảnh UI | UI-08, UI-09; màn chi tiết: **chưa có thiết kế** |
| Nguồn & quyết định | Brief (lưu lịch sử hoạt động); R3/R4 giữ phạm vi UI; **HR-8** |
| Chưa làm rõ | **Màn chi tiết chưa có thiết kế** (thẻ lịch sử có mũi tên; UI-21 ghi "Chạm vào kỷ lục để xem buổi chạy gốc") → UI/UX; **ảnh hưởng của xóa/sửa đến thống kê, Streak, cộng đồng** → FR và Business Rules; loại hoạt động đi bộ/đạp xe trong lịch sử **[→RE-11 U-4]** |

### M05 – Settings, Localization & Appearance
| Trường | Nội dung |
|---|---|
| Mục đích | Cá nhân hóa ứng dụng. |
| Đối tượng | Mọi người dùng |
| Tính năng cấp cao | Đơn vị đo (km/mi, kg/lb, cm/ft-in); **9 ngôn ngữ + theo thiết bị**; **Light/Dark/System** (GĐ1); **Thông tin cá nhân cho ước tính calo [HR-4]** (không bắt buộc đăng nhập); **Cài đặt rút gọn trong GĐ1 [HR-3]** |
| Giai đoạn | 1 |
| Ưu tiên [AI] | P0 (đơn vị); P1 (ngôn ngữ, giao diện) |
| Phụ thuộc | M06 (điểm vào), XM-02 (dữ liệu calo) |
| Ảnh UI | UI-10, UI-11, UI-27 (mục cá nhân hóa); UI-35 (nền: dòng "Giao diện: Sáng"); UI-15 (Chiều cao "Chưa thiết lập") |
| Nguồn & quyết định | R2/R3 OQ-11 (đơn vị); **R4 OQ-22 X-1 (9 ngôn ngữ), X-3 (3 chế độ giao diện, GĐ1)**; R3 (cm, ft/in) |
| Chưa làm rõ | **[→RE-13]** biến thể ngôn ngữ, thời điểm hoàn tất bản dịch, định dạng, kiểm duyệt đa ngôn ngữ; **[→RE-14]** hành vi và Design System của giao diện; Cài đặt rút gọn và Thông tin cá nhân **đã duyệt (HR-3, HR-4)** nhưng **chưa có thiết kế** (U-18, U-19) → UI/UX; trường dữ liệu và xử lý khi thiếu thông tin → FR; **Cài đặt tách khỏi Hồ sơ [R6]**; chưa có màn chọn 3 chế độ giao diện và chưa có Dark Mode (U-14) |

### M06 – App Shell & Home
| Trường | Nội dung |
|---|---|
| Mục đích | Điều hướng chính và màn đầu tiên người dùng thấy. |
| Đối tượng | Mọi người dùng |
| Tính năng cấp cao | **GĐ1 (tối thiểu, đã duyệt HR-3):** tiêu đề "Hôm nay"; thẻ "Bắt đầu chạy"; "Buổi chạy gần nhất" (và trạng thái rỗng); thanh điều hướng Trang chủ/Chạy/Lịch sử/Cài đặt; **GĐ2 (đầy đủ):** thẻ bước chân, hoạt động trong tuần, chuông nhắc nhở, tab Tiến độ, tab Hồ sơ |
| Giai đoạn | 1 (tối thiểu), 2 (đầy đủ) |
| Ưu tiên [AI] | P0 |
| Phụ thuộc | M03, M04, M05; (GĐ2) M07, M08, M09 |
| Ảnh UI | UI-13, UI-14 (Home đầy đủ, GĐ2); UI-02 (nút Chạy trung tâm) |
| Nguồn & quyết định | Business Context mục 8.5 (đề xuất Home tối thiểu); **HR-3 duyệt**; R1 (phạm vi gồm toàn bộ UI) |
| Chưa làm rõ | Home tối thiểu **đã duyệt**; **chưa có thiết kế** (U-19) → UI/UX. Bản build GĐ1 phải có luồng trọn vẹn (6.3). **Hồ sơ tách khỏi Cài đặt, chỉ xuất hiện từ GĐ3 [R6]**; build không hiển thị chức năng chưa triển khai |

### M07 – Daily Steps & Daily Activity
| Trường | Nội dung |
|---|---|
| Mục đích | Đếm bước chân và tóm tắt hoạt động trong ngày, **tách khỏi** ghi nhận GPS. |
| Đối tượng | U-A, U-B, U-F |
| Tính năng cấp cao | Đếm bước tự động; mục tiêu bước/ngày; quãng đường ước tính từ bước, calo, thời gian vận động; các khoảng vận động trong ngày; phân bố theo giờ; hoạt động trong tuần theo ngày; trạng thái chưa bật đếm bước |
| Giai đoạn | 2 |
| Ưu tiên [AI] | P0 |
| Phụ thuộc | M02 (quyền hoạt động thể chất), M10, XM-02, M06 |
| Ảnh UI | UI-13, UI-14, UI-15, UI-16, UI-17, UI-19 |
| Nguồn & quyết định | R2 OQ-05 (đếm bước là chức năng riêng); R3 (đi bộ có calo) |
| Chưa làm rõ | **[→RE-4]** nguồn tính calo ngày từ bước chân, độ dài bước chân (UI-15 có "Cách tính: Chiều cao, Độ dài bước chân"); **[→RE-10]** khử trùng lặp; **[→RE-2]** "ngày vận động" tính khi đạt 5.000 bước trong UI-22 (X-4); quan hệ giữa bước và buổi luyện tập |

### M08 – Progress & Personal Records
| Trường | Nội dung |
|---|---|
| Mục đích | Cho thấy tiến bộ theo tuần/tháng/năm và các kỷ lục. |
| Đối tượng | U-A, U-B, U-F |
| Tính năng cấp cao | Tiến độ theo Tuần/Tháng/Năm với bộ chọn thời gian; tổng hợp bước (tổng, trung bình, ngày cao nhất); tổng hợp chạy bộ (quãng đường, thời gian, số buổi); tiến độ mục tiêu tuần; kỷ lục cá nhân (buổi dài nhất, 5 km, 10 km, bán marathon nhanh nhất); trạng thái rỗng |
| Giai đoạn | 2 |
| Ưu tiên [AI] | P1 |
| Phụ thuộc | M03, M04, M07, M09, XM-02 |
| Ảnh UI | UI-18, UI-19, UI-20, UI-21, UI-22 (nền) |
| Nguồn & quyết định | Brief (thống kê); R1–R3 giữ phạm vi UI; **R4 OQ-22 X-2: bỏ tab Dinh dưỡng** |
| Chưa làm rõ | **[→RE-11]** U-17: hai thiết kế Tiến độ khác nhau (UI-18/19 với tab Bước chân/Chạy bộ; nền UI-22 với tab Vận động/Dinh dưỡng/Cân nặng), U-16: phải bỏ tab Dinh dưỡng, U-4: kỷ lục và tiến độ chỉ theo chạy bộ, đi bộ/đạp xe chưa có; **[→RE-2]** "4/5 buổi tập" hiển thị 76% (X-4); **[→RE-5]** ranh giới thống kê cơ bản/nâng cao |

### M09 – Goals, Streak & Reminders
| Trường | Nội dung |
|---|---|
| Mục đích | Giữ thói quen. |
| Đối tượng | U-A, U-B, U-F |
| Tính năng cấp cao | Mục tiêu: bước/ngày; **số ngày vận động/tuần** và **số buổi luyện tập/tuần** là hai chỉ số riêng; Streak (theo tuần, dựa trên mục tiêu tuần); **mục tiêu của một buổi tập làm rõ ở FR GĐ2 và phân biệt với mục tiêu ngày/tuần/tháng [R6]**; nhắc nhở (giờ, ngày lặp, không làm phiền) |
| Giai đoạn | 2 |
| Ưu tiên [AI] | P1 |
| Phụ thuộc | M07, M03, M02 (quyền thông báo), M08 |
| Ảnh UI | UI-22, UI-23, UI-24 |
| Nguồn & quyết định | Brief (nhắc nhở, Streak); R1 OQ-10 (Streak theo tuần); R3 (hai mục tiêu riêng); R3 OQ-17 (chuyển RE) |
| Chưa làm rõ | **[→RE-2]** định nghĩa buổi hoàn thành, mục tiêu ngày/tuần/tháng, múi giờ và chuyển ngày, tổng hợp; **[→RE-3]** quy tắc Streak; **không có màn hình Streak** (U-6); nội dung nhắc nhở hiện chỉ nhắc về bước chân (UI-24) |

### M10 – Health Data Sources
| Trường | Nội dung |
|---|---|
| Mục đích | Chọn nguồn ghi nhận hoạt động và tránh đếm trùng. |
| Đối tượng | U-A, U-B, U-F |
| Tính năng cấp cao | Điện thoại này (đếm bước); nền tảng sức khỏe của điện thoại; thiết bị kết nối; nguyên tắc "chỉ ghi nhận một lần khi nhiều nguồn trùng" |
| Giai đoạn | 2 |
| Ưu tiên [AI] | P1 |
| Phụ thuộc | M02, M07, M11 (cân nặng từ nền tảng sức khỏe nếu có) |
| Ảnh UI | UI-25 |
| Nguồn & quyết định | R1 OQ-09, OQ-14 (nền tảng sức khỏe điện thoại) |
| Chưa làm rõ | **[→RE-10]** quy tắc ưu tiên/khử trùng lặp; **[→L-1]** nền tảng sức khỏe iOS; loại thiết bị kết nối được hỗ trợ chưa xác định (RE-10) |

### M11 – Weight Tracking
| Trường | Nội dung |
|---|---|
| Mục đích | Theo dõi cân nặng người dùng theo thời gian. |
| Đối tượng | U-A, U-B, U-F |
| Tính năng cấp cao | Ghi nhận cân nặng; xem lịch sử; xem biểu đồ thay đổi cân nặng; hiển thị theo kg/lb |
| Giai đoạn | 2 |
| Ưu tiên [AI] | P1 |
| Phụ thuộc | M05 (đơn vị), M10, XM-01 (dữ liệu sức khỏe) |
| Ảnh UI | UI-22 (chỉ có **tab "Cân nặng"** trong nền; chưa có màn nào) |
| Nguồn & quyết định | **R4 OQ-22 X-2** (cân nặng trong phạm vi chính thức, GĐ2; ghi nhận, lịch sử, biểu đồ) |
| Chưa làm rõ | **[→RE-12]** nguồn nhập (thủ công/nền tảng sức khỏe), mục tiêu cân nặng nếu có, quan hệ với cân nặng trong hồ sơ dùng cho calo; **[→RE-5]** thuộc Free hay Premium; **[→RE-11]** U-15: chưa có màn nào; cân nặng là dữ liệu sức khỏe **[→RE-9]** |

### M12 – Account & Profile
| Trường | Nội dung |
|---|---|
| Mục đích | Tài khoản tùy chọn để sao lưu và dùng cộng đồng. |
| Đối tượng | U-A, U-B, U-C, U-F |
| Tính năng cấp cao | Đăng nhập Google ("Để sau" cho phép dùng không đăng nhập); hồ sơ người dùng; xóa tài khoản và dữ liệu |
| Giai đoạn | 3 |
| Ưu tiên [AI] | P1 |
| Phụ thuộc | XM-01 |
| Ảnh UI | UI-26, UI-27, UI-35 (nền: Cài đặt cá nhân sau đăng nhập) |
| Nguồn & quyết định | R1 OQ-06; R2/R3 C-3 (hỗ trợ xóa tài khoản/dữ liệu) |
| Chưa làm rõ | **[→RE-9]** quy trình xóa; **[→RE-11]** U-11: chưa có màn xóa tài khoản/dữ liệu và màn Quyền riêng tư; **[R6]** Hồ sơ/tài khoản từ GĐ3, tách khỏi Cài đặt (GĐ1); màn UI-27 cần tách theo giai đoạn (U-22) |

### M13 – Cloud Backup & Sync
| Trường | Nội dung |
|---|---|
| Mục đích | Không mất dữ liệu khi đổi/mất điện thoại. |
| Đối tượng | Người dùng đã đăng nhập |
| Tính năng cấp cao | Sao lưu và đồng bộ dữ liệu vận động và (từ GĐ2) bước, cân nặng, mục tiêu, cài đặt; hợp nhất dữ liệu cục bộ khi đăng nhập |
| Giai đoạn | 3 |
| Ưu tiên [AI] | P1 |
| Phụ thuộc | M12, M03, M04, M07, M09, M11 |
| Ảnh UI | UI-26 ("Đăng nhập để sao lưu và đồng bộ"), UI-27 ("Sao lưu hành trình của bạn") |
| Nguồn & quyết định | R1 OQ-06; Brief (lưu lịch sử) |
| Chưa làm rõ | **[→RE-6]** hợp nhất dữ liệu cục bộ khi đăng nhập; loại dữ liệu nào được đồng bộ; xung đột đồng bộ; **[→RE-9]** thời gian lưu, xóa |

### M14 – Community Sharing & Feed
| Trường | Nội dung |
|---|---|
| Mục đích | Chia sẻ kết quả và tương tác trong cộng đồng. |
| Đối tượng | U-C (cần tài khoản) |
| Tính năng cấp cao | Chọn buổi đã lưu để chia sẻ; soạn bài (mô tả tối đa 500 ký tự, tối đa 3 ảnh, đối tượng, ẩn điểm đầu/cuối, bật/tắt bản đồ); feed Khám phá và Đang theo dõi; theo dõi người dùng; like; bình luận; chia sẻ lại; hồ sơ người chạy; **tìm kiếm người dùng theo tên**; xem hồ sơ công khai với thông tin tối thiểu; **quản lý bài đăng của mình** [R6] |
| Giai đoạn | 4 |
| Ưu tiên [AI] | P1 |
| Phụ thuộc | M12, M04, M15, XM-01 |
| Ảnh UI | UI-28, UI-29, UI-30, UI-31, UI-32 |
| Nguồn & quyết định | Brief (chia sẻ với cộng đồng); R2 OQ-08 (báo cáo, bình luận, chặn, quản lý nội dung, quyền riêng tư) |
| Chưa làm rõ | **[R6]** chia sẻ **trong ứng dụng**; chia sẻ ra ngoài → Future Roadmap (L-8); trường dữ liệu hồ sơ công khai tối thiểu → FR; chia sẻ buổi đi bộ/đạp xe **[→RE-11 U-4]**; nội dung cộng đồng đa ngôn ngữ **[→RE-13]** |

### M15 – Community Safety & Privacy
| Trường | Nội dung |
|---|---|
| Mục đích | Bảo vệ người dùng và nội dung cộng đồng. |
| Đối tượng | U-C |
| Tính năng cấp cao | Báo cáo bài viết và bình luận; chặn người dùng; quản lý nội dung của chính mình; quyền riêng tư bài đăng (công khai/theo dõi/chỉ mình tôi, ẩn điểm đầu/cuối) |
| Giai đoạn | 4 |
| Ưu tiên [AI] | P0 (trong GĐ4) |
| Phụ thuộc | M14, M16, XM-01 |
| Ảnh UI | UI-31 (ẩn điểm đầu/cuối, đối tượng), UI-28, UI-32 (menu ⋮), UI-07 (quyền riêng tư "Chỉ mình tôi") |
| Nguồn & quyết định | R2 OQ-08/OQ-08a; R2 OQ-14a (ẩn điểm đầu/cuối); R3 OQ-18 |
| Chưa làm rõ | **[→RE-11]** U-10: menu ⋮ (báo cáo, chặn) **chưa thiết kế nội dung**; **[→RE-9]** quyền riêng tư cộng đồng; **[HR-6]** mặc định riêng tư từ GĐ1; chia sẻ công khai từ GĐ4; quy tắc chuyển trạng thái → Business Rules |

### M16 – Admin Moderation Tool
| Trường | Nội dung |
|---|---|
| Mục đích | Công cụ quản trị tối thiểu cho kiểm duyệt cộng đồng. |
| Đối tượng | U-E |
| Tính năng cấp cao | Quản lý báo cáo vi phạm; kiểm duyệt bài viết và bình luận; gỡ nội dung vi phạm; quản lý người dùng vi phạm |
| Giai đoạn | 4 |
| Ưu tiên [AI] | P0 (trong GĐ4) |
| Phụ thuộc | M14, M15 |
| Ảnh UI | **Không có** |
| Nguồn & quyết định | R2 OQ-08a; R3 OQ-18 (công cụ tối thiểu; chi tiết sang RE) |
| Chưa làm rõ | **[→RE-8]** quyền hạn, quy trình, giao diện, nhân sự vận hành; **[→RE-11]** U-9; hình thức công cụ (không bàn công nghệ) |

### M17 – Premium & Subscription
| Trường | Nội dung |
|---|---|
| Mục đích | Quản lý trải nghiệm Premium miễn phí 1 tháng và gói trả phí. |
| Đối tượng | U-D và người dùng Free |
| Tính năng cấp cao | Màn chọn gói (Miễn phí 1 tháng, tháng 39.000đ, năm giảm 30% tham chiếu 327.600đ); đăng ký và **quản lý gói đăng ký [R6]**; khôi phục giao dịch; điều khoản và chính sách; trạng thái quyền lợi (trial/Premium/Free); khóa tính năng Premium |
| Giai đoạn | 5 |
| Ưu tiên [AI] | P0 (trong GĐ5) |
| Phụ thuộc | M12 (có thể), M18, M19, M20, XM-01 |
| Ảnh UI | UI-33, UI-27 (banner Premium), UI-35 (nền: Nâng cấp Premium) |
| Nguồn & quyết định | R1 OQ-01; R2 OQ-01a, OQ-07a; R3 (giữ giá/quyền lợi); mục 7 PRD |
| Chưa làm rõ | **[→RE-1]** cơ chế trial và gia hạn, đủ điều kiện, hết hạn/hủy/khôi phục; nhãn "Miễn phí" nhập nhằng (X-5); **[→RE-5]** ranh giới Free/Premium; **[→RE-11]** U-8 (UI-33 chỉ ghi 3 quyền lợi), U-13 (trạng thái khóa); giá theo thị trường **[→RE-1]** |

### M18 – Advertising
| Trường | Nội dung |
|---|---|
| Mục đích | Doanh thu từ quảng cáo ở bản Free. |
| Đối tượng | Người dùng Free (không áp dụng cho Premium) |
| Tính năng cấp cao | Hiển thị quảng cáo ở **các màn được chọn** theo kịch bản trong spec riêng; không hiển thị cho Premium |
| Giai đoạn | 5 |
| Ưu tiên [AI] | P1 |
| Phụ thuộc | M17, XM-01 (đồng ý dữ liệu quảng cáo) |
| Ảnh UI | **Không có** |
| Nguồn & quyết định | R1 OQ-01 (Ads theo màn chọn, spec riêng); R2 (Premium không Ads) |
| Chưa làm rõ | **[→L-5]** spec kịch bản quảng cáo (Human bổ sung, trước GĐ5); **[→RE-11]** U-7: vị trí quảng cáo, trạng thái Free sau trial |

### M19 – Advanced Analytics (Premium)
| Trường | Nội dung |
|---|---|
| Mục đích | Phân tích sâu cho người dùng Premium. |
| Đối tượng | U-D |
| Tính năng cấp cao | Phân tích pace chi tiết; so sánh các buổi luyện tập; xu hướng dài hạn; báo cáo nâng cao |
| Giai đoạn | **5 [HR-2]** |
| Ưu tiên [AI] | P2 |
| Phụ thuộc | M03, M04, M08, M17 |
| Ảnh UI | UI-33 (chỉ ghi "Thống kê nâng cao") |
| Nguồn & quyết định | R2 OQ-07a (danh sách quyền lợi Premium) |
| Chưa làm rõ | **[→RE-5]** ranh giới cơ bản/nâng cao; chưa có thiết kế nào của các phân tích này; phụ thuộc dữ liệu từ GĐ1–2; **yêu cầu dữ liệu nhận diện từ GĐ1: CR-02** |

### M20 – GPX Export (Premium)
| Trường | Nội dung |
|---|---|
| Mục đích | Xuất hành trình ra tệp để dùng ngoài ứng dụng. |
| Đối tượng | U-D |
| Tính năng cấp cao | Xuất lộ trình buổi đã lưu |
| Giai đoạn | **5 [HR-2]** |
| Ưu tiên [AI] | P2 |
| Phụ thuộc | M04, M17 |
| Ảnh UI | UI-33 ("Xuất lộ trình GPX") |
| Nguồn & quyết định | R2 OQ-07a |
| Chưa làm rõ | Phạm vi xuất (từng buổi hay hàng loạt), quyền riêng tư của dữ liệu xuất **[→RE-9]**; chưa có thiết kế màn xuất; **dữ liệu lộ trình phải được giữ đủ từ GĐ1: CR-02** |

### M21 – Feedback, Support & Rating
| Trường | Nội dung |
|---|---|
| Mục đích | Thu thập góp ý, báo lỗi, hỗ trợ và đánh giá. |
| Đối tượng | Mọi người dùng |
| Tính năng cấp cao | Gửi góp ý/báo lỗi/hỗ trợ (tiêu đề, nội dung tối đa 2000 ký tự, tối đa 3 ảnh, email tùy chọn, đính kèm thông tin thiết bị); hộp thoại đánh giá ứng dụng; Trung tâm trợ giúp, Điều khoản, Chính sách quyền riêng tư (**thuộc phạm vi sản phẩm [R6]**; yêu cầu quyền riêng tư xác định từ GĐ1) |
| Giai đoạn | 6 |
| Ưu tiên [AI] | P2 |
| Phụ thuộc | M05, XM-01 |
| Ảnh UI | UI-34, UI-35 |
| Nguồn & quyết định | R1 OQ-11 (góp ý, đánh giá ứng dụng); R3 OQ-20 (GĐ6); **R6 (PRD-09, PRD-11)** |
| Chưa làm rõ | Nội dung và hình thức "Trung tâm trợ giúp", điều khoản, chính sách (cần pháp lý) **[→L-4]**; **[R6]** build nội bộ dùng kênh góp ý ngoài ứng dụng; M21 hoàn thiện GĐ6 |

### M22 – Release Readiness
| Trường | Nội dung |
|---|---|
| Mục đích | Chuẩn bị phát hành công khai sau GĐ6. |
| Đối tượng | Product Owner, pháp lý, QA |
| Tính năng cấp cao | Release Quality Gate; xác minh đầy đủ pháp lý; **hoàn thiện Privacy Policy và Terms of Service [R6]**; chốt tên thương mại; chuẩn bị bản phát hành; kiểm tra toàn bộ phạm vi và bản dịch |
| Giai đoạn | 6 |
| Ưu tiên [AI] | P0 (trong GĐ6) |
| Phụ thuộc | Tất cả module |
| Ảnh UI | Không áp dụng |
| Nguồn & quyết định | R3/R4 (phát hành sau GĐ6 và Release Quality Gate; tên thương mại sau); R2/R3 C-4 |
| Chưa làm rõ | **[→L-3]** tiêu chí Release Quality Gate; **[→L-4]** xác minh pháp lý (**chưa có người phụ trách**); **[→L-6]** tên thương mại; **[→L-2]** ngưỡng chỉ số |

### XM-01 – Privacy, Data Protection & Compliance (xuyên suốt)
| Trường | Nội dung |
|---|---|
| Mục đích | Bảo vệ dữ liệu GPS, sức khỏe (gồm cân nặng), quyền riêng tư cộng đồng; quyền xóa dữ liệu. |
| Đối tượng | Mọi người dùng |
| Tính năng cấp cao | Thu thập dữ liệu tối thiểu; xin quyền rõ ràng; bảo vệ dữ liệu GPS và sức khỏe; hỗ trợ xóa tài khoản/dữ liệu; ẩn điểm đầu/cuối; không tuyên bố tuân thủ khi chưa xác minh |
| Giai đoạn | Xuyên suốt; **xác định ngay tại RE và Architecture**; xác minh trước phát hành |
| Ưu tiên [AI] | P0 |
| Phụ thuộc | Ảnh hưởng M02, M03, M07, M10–M16, M18, M21 |
| Ảnh UI | UI-12, UI-31; mục "Quyền riêng tư" trong UI-27 (chưa có màn) |
| Nguồn & quyết định | R2 OQ-14/14a; R3 (ràng buộc tại RE và Architecture); R4 nhắc lại GPS, sức khỏe, riêng tư cộng đồng, quyền xóa; C-3, C-4, C-5 |
| Chưa làm rõ | **[→RE-9]** loại dữ liệu, thời gian lưu, quy trình xóa, đồng ý; **[→L-4]** xác minh pháp lý; chưa có người phụ trách pháp lý |

### XM-02 – Activity Metrics & Estimation (xuyên suốt)
| Trường | Nội dung |
|---|---|
| Mục đích | Tính và hiển thị các chỉ số: quãng đường, thời gian, pace, calo ước tính, quãng đường ước tính từ bước. |
| Đối tượng | Mọi người dùng |
| Tính năng cấp cao | Calo ước tính cho chạy bộ, đi bộ, đạp xe (nhãn "ước tính"); chỉ số buổi; chỉ số ngày; ước tính quãng đường từ bước |
| Giai đoạn | 1 (buổi), 2 (ngày) |
| Ưu tiên [AI] | P0 |
| Phụ thuộc | M05 (thông tin cá nhân), M03, M07 |
| Ảnh UI | UI-04, UI-06, UI-13, UI-15, UI-16, UI-31 |
| Nguồn & quyết định | Brief (calo ước tính hoạt động phù hợp); R3 (đi bộ có calo); C-2 |
| Chưa làm rõ | **[→RE-4]** calo cho từng hoạt động và Trong nhà, dữ liệu cá nhân cần cho ước tính, nguồn tính calo ngày từ bước; **[→RE-2]** định nghĩa thời lượng (X-6) |

---

### 4.3 Yêu cầu xuyên suốt (CR)

> Không phải module mới: cấu trúc 22 + 2 giữ nguyên [HR-1]. Đây là yêu cầu cấp sản phẩm áp dụng cho nhiều module; chi tiết ở Functional Requirements, NFR và Business Rules.

| ID | Yêu cầu cấp sản phẩm | Module liên quan | Nguồn | Chi tiết chuyển |
|---|---|---|---|---|
| CR-01 | **Đo lường chỉ số sản phẩm xuyên suốt:** sản phẩm phải đo được các chỉ số đã thống nhất (North Star và các chỉ số hỗ trợ được duyệt). Tuân thủ thu thập dữ liệu tối thiểu và quyền riêng tư. **Không đặt KPI khi chưa có căn cứ. Chưa chọn công nghệ Analytics.** | Toàn bộ; XM-01 | HR-9 | FR/NFR; RE-9; RE-2 (định nghĩa chỉ số); L-2 (ngưỡng) |
| CR-02 | **Liên tục dữ liệu qua các giai đoạn:** dữ liệu tạo ở GĐ1–GĐ4 phải đủ để phục vụ M19, M20 ở GĐ5 và không bị mất hoặc phải ghi lại khi nâng cấp bản build. Dữ liệu cần nhận diện từ GĐ1 (mức sản phẩm): (a) lộ trình GPS chi tiết theo thời gian, không chỉ tổng quãng đường; (b) mốc bắt đầu, tạm dừng, tiếp tục, kết thúc; phân biệt thời gian di chuyển và tổng thời gian; (c) số liệu theo phân đoạn đủ để phân tích pace và so sánh buổi; (d) loại hoạt động, Ngoài trời/Trong nhà, nguồn dữ liệu; (e) dữ liệu cá nhân dùng để ước tính calo tại thời điểm buổi, vì cân nặng thay đổi theo thời gian; (f) dữ liệu không phụ thuộc đơn vị hiển thị (đổi km/mi không làm sai dữ liệu); (g) xóa/sửa hoạt động phải nhất quán với thống kê, Streak, bài đăng; (h) buổi GĐ1 phải dùng được cho xu hướng dài hạn ở GĐ5 | M03, M04, M07, M08, M09, M11, M13, M19, M20 | HR-2, HR-8 | FR/NFR (mức chi tiết, thời gian lưu); Architecture (cách lưu, **không bàn ở PRD**) |
| CR-03 | **Riêng tư mặc định:** hoạt động mặc định riêng tư từ GĐ1; chia sẻ công khai chỉ từ GĐ4 và do người dùng chủ động | M03, M04, M14, M15 | HR-6 | Business Rules |
| CR-04 | **Không bắt buộc đăng nhập** để ghi nhận hoạt động | M03, M05, M12 | HR-4 | FR |

## 5. High-level User Journey
> Mô tả cấp tổng thể; chưa phải luồng điều hướng chi tiết. Chi tiết do bước sau xử lý.

### J1 – Người dùng mới
1. Mở ứng dụng, thấy Splash (M01). 2. Xem onboarding (M01). 3. Được giải thích và xin quyền vị trí, hoạt động thể chất, thông báo (M02). 4. Có thể đăng nhập Google hoặc "Để sau" (M12, từ GĐ3; GĐ1–2 chỉ dùng không tài khoản). 5. Vào Home (M06).
- Trải nghiệm Premium miễn phí 1 tháng dành cho người dùng mới (M17, từ GĐ5). Cách khởi động trial **[→RE-1]**.
- **Lưu ý:** trong bản build GĐ1–GĐ4 chưa có Premium/quảng cáo; người dùng dùng đầy đủ tính năng hiện có (PRD-02).

### J2 – Ghi nhận hoạt động ngoài trời
1. Từ Home hoặc nút Chạy, chọn loại hoạt động (M03). 2. Kiểm tra GPS, chọn mục tiêu, tùy chọn giọng nói, tự động tạm dừng. 3. Đếm ngược, bắt đầu. 4. Theo dõi trực tiếp; tạm dừng/tiếp tục; khóa. 5. Kết thúc, xem tóm tắt. 6. Lưu hoạt động (tên, cảm nhận, ghi chú, ảnh, quyền riêng tư). 7. Xem trong Lịch sử (M04).
- Chia sẻ lên cộng đồng từ GĐ4 (J5).

### J3 – Luyện tập trong nhà
1. Chọn chế độ Trong nhà trước khi bắt đầu (M03). 2. Ghi nhận **không dùng GPS**. 3. Kết thúc và lưu; xem trong Lịch sử (đánh dấu Trong nhà).
- Phương pháp ghi nhận, calo, mục tiêu: **[→RE-7], [→RE-4]**. Hiện không có màn thiết kế riêng (U-3).

### J4 – Theo dõi tiến độ và lịch sử
1. Mở Home (GĐ2): bước hôm nay, hoạt động trong tuần (M07). 2. Xem chi tiết ngày (quãng đường, thời gian, calo). 3. Mở Tiến độ: tuần/tháng/năm, kỷ lục (M08). 4. Đặt mục tiêu; xem Streak; đặt nhắc nhở (M09). 5. Ghi nhận và xem cân nặng, lịch sử, biểu đồ (M11). 6. Xem lại các buổi trong Lịch sử (M04). 7. Chọn nguồn dữ liệu (M10).

### J5 – Tham gia cộng đồng (từ GĐ4; cần tài khoản)
1. Đăng nhập (M12). 2. Chọn buổi đã lưu, soạn bài, chọn quyền riêng tư (ẩn điểm đầu/cuối) và đăng (M14). 3. Xem feed Khám phá/Đang theo dõi; theo dõi, like, bình luận. 4. Báo cáo/chặn khi cần (M15). 5. Quản trị viên xử lý báo cáo (M16).

### J6 – Sử dụng Premium (từ GĐ5)
1. Xem gói từ Hồ sơ hoặc điểm nâng cấp (M17). 2. Dùng 1 tháng trải nghiệm Premium (người dùng mới) hoặc đăng ký gói tháng/năm. 3. Dùng tính năng Premium: không quảng cáo, phân tích pace, so sánh buổi, xu hướng, báo cáo nâng cao, xuất GPX (M19, M20). 4. Hết trải nghiệm hoặc không đăng ký: về Free có quảng cáo (M18). 5. Khôi phục giao dịch khi đổi thiết bị.
- Cơ chế trial, hết hạn, hủy, khôi phục: **[→RE-1]**.

---

## 6. Product Roadmap

### 6.1 Ánh xạ module vào giai đoạn [DECIDED thứ tự 6 giai đoạn, R3/R4]
Mỗi giai đoạn có **bản build kiểm thử nội bộ**; **phát hành công khai chỉ sau GĐ6 và Release Quality Gate**.

| GĐ | Tên | Module |
|---|---|---|
| 1 | Core Tracking | M01, M02, M03, M04, M05, M06 (tối thiểu [HR-3]), XM-02 (buổi), XM-01 (bắt đầu); CR-01…CR-04 |
| 2 | Fitness & Health | M06 (đầy đủ), M07, M08, M09, M10, M11, XM-02 (ngày) |
| 3 | Account & Cloud | M12, M13 |
| 4 | Community | M14, M15, M16 |
| 5 | Monetization | M17, M18, M19 [HR-2], M20 [HR-2] |
| 6 | Release | M21, M22 |

Kiểm tra: 22 module + 2 module xuyên suốt đều có giai đoạn; không có module ngoài 6 giai đoạn. Roadmap không đổi.

### 6.2 Ma trận phụ thuộc giữa các giai đoạn
| Phụ thuộc | Nhận xét |
|---|---|
| GĐ2 → GĐ1 | M07–M11 dùng M02, M03, M04, M05, XM-02 từ GĐ1 ✔ |
| GĐ3 → GĐ1–2 | M13 đồng bộ dữ liệu của M03/M04/M07/M09/M11; dữ liệu cục bộ tồn tại trước khi có tài khoản (RE-6) ✔ có thứ tự đúng |
| GĐ4 → GĐ3 | M14 cần tài khoản (M12) ✔ |
| GĐ4 → GĐ1 | Chia sẻ cần buổi đã lưu (M03/M04) ✔ |
| GĐ5 → GĐ1–4 | M19, M20 cần dữ liệu buổi/thống kê; M17 có thể cần M12 (RE-1) ✔ |
| GĐ6 → tất cả | Release Quality Gate đánh giá toàn bộ ✔ |
| GĐ5 (M19, M20) → GĐ1 | **Mới [HR-2]:** dữ liệu buổi tạo ở GĐ1 phải đủ cho phân tích và xuất GPX ở GĐ5; nếu thiếu thì không thể bù về sau (CR-02) ⚠️ cần nhận diện ngay từ GĐ1 |
| M04 (sửa/xóa) → M08, M09, M14 | **Mới [HR-8]:** xóa/sửa hoạt động ảnh hưởng thống kê, Streak (GĐ2), bài đăng (GĐ4); quy tắc ở FR/BR |
| M14 (tìm kiếm, hồ sơ công khai, quản lý bài) → M12, M15 | **Mới [R6]:** cần tài khoản và hồ sơ (GĐ3) trước GĐ4 |
| M05 (thông tin cá nhân) → XM-02, M11 | **Mới [HR-4]:** cân nặng trong thông tin cá nhân (GĐ1) và Theo dõi cân nặng (GĐ2) có thể là cùng hay khác dữ liệu → RE-12 |
| CR-01 → tất cả | **Mới [HR-9]:** đo lường cần sự kiện từ mọi module; thu thập tối thiểu (RE-9) |
| XM-01 → tất cả | Phải xác định **ngay từ đầu RE và Architecture**, trước GĐ1 (điều kiện Gate #1) |

### 6.3 Kiểm tra khả năng điều hướng và bắt đầu hoạt động trong bản build nội bộ đầu tiên (GĐ1)
**Kết luận:** Human đã duyệt Home tối thiểu, Cài đặt rút gọn, thông tin cá nhân [HR-3, HR-4]. **Yêu cầu:** bản build Core Tracking có luồng trọn vẹn **bắt đầu → ghi nhận → kết thúc → xem lại** (gồm xem chi tiết, sửa, xóa [HR-8]) và không bắt buộc đăng nhập. **Thiết kế hiện có vẫn chưa đủ** (các màn mới chưa có thiết kế).

| Yêu cầu của bản build GĐ1 | Có trong GĐ1 đã duyệt? | Hiện trạng |
|---|---|---|
| Mở ứng dụng | M01 Splash | Tài nguyên logo; chưa đặc tả |
| Xin quyền | M02 | Có thiết kế (UI-12) |
| **Điểm vào để bắt đầu hoạt động** | **M06 Home tối thiểu** [đã duyệt HR-3] | Đã duyệt; **chưa có thiết kế** |
| Chọn hoạt động, ghi, lưu | M03 | Có thiết kế (chạy bộ); đi bộ/đạp xe, Trong nhà thiếu (U-3, U-4) |
| Xem lại, sửa, xóa buổi | M04 | Có thiết kế danh sách; **màn chi tiết đã duyệt (HR-8), chưa có thiết kế** |
| Đổi đơn vị/ngôn ngữ/giao diện | M05 | Đơn vị, ngôn ngữ có thiết kế; **điểm vào là Cài đặt GĐ1 [R6]**; màn giao diện và Cài đặt rút gọn **chưa có thiết kế** |
| Calo ước tính | XM-02 + thông tin cá nhân [HR-4] | Đã duyệt; **chưa có màn** |

**Vấn đề phát hiện (trạng thái sau Human Review lần 1):**
- **PRD-02, PRD-03:** đã quyết (HR-5, HR-6).
- **PRD-04:** đã quyết [R6]: tách Cài đặt (GĐ1) và Hồ sơ (GĐ3, 4, 5); không hiển thị chức năng chưa triển khai. Thiết kế UI-27 cần tách (U-22).
- Nút Chạy ở giữa thanh điều hướng (UI-02) cho phép bắt đầu hoạt động ngay cả khi không có Home; đây là phương án thay thế đã nêu trong Business Context.

### 6.4 Trạng thái các điểm roadmap sau Human Review
| ID | Nội dung | Trạng thái |
|---|---|---|
| PRD-01 | M19, M20 vào GĐ5 | **Đã quyết (HR-2)** |
| PRD-02 | Build GĐ1–4 mở tính năng, chưa Ads/IAP | **Đã quyết (HR-5)** |
| PRD-03 | Mặc định riêng tư từ GĐ1; chia sẻ công khai GĐ4 | **Đã quyết (HR-6)** |
| PRD-04 | Cấu trúc Cài đặt/Hồ sơ theo giai đoạn | **Đã quyết (R6)** |
| PRD-05 | Video onboarding | **Đã quyết (HR-7)** |

Roadmap 6 giai đoạn **không đổi**.

---

## 7. Business Model [DECIDED R1/R2/R3]

### 7.1 Các gói
| Gói | Nội dung | Trạng thái |
|---|---|---|
| **Miễn phí – trải nghiệm Premium 1 tháng** | Dành cho người dùng mới; dùng đầy đủ quyền lợi như gói tháng; sau 1 tháng chuyển về **Free có quảng cáo** | [DECIDED R1/R2]; UI-33 ghi "không tự động gia hạn" |
| **Free (sau trải nghiệm)** | Có quảng cáo; chức năng Free ở 7.2 | [DECIDED R2] |
| **Premium tháng** | 39.000đ/tháng | [DECIDED R1] |
| **Premium năm** | Giảm 30%; giá tham chiếu **327.600đ/năm** (12 × 39.000đ × 0,7) | [DECIDED R2] |
| Giá thực tế | **Điều chỉnh theo từng thị trường** | [DECIDED R2] |

### 7.2 Quyền lợi
| Free (có quảng cáo) | Premium (không quảng cáo) |
|---|---|
| Ghi nhận hoạt động đầy đủ; lịch sử; thống kê cơ bản; cộng đồng; mục tiêu; Streak; nhắc nhở | Tất cả của Free; **không quảng cáo**; phân tích pace chi tiết; so sánh buổi luyện tập; xu hướng dài hạn; báo cáo nâng cao; xuất GPX |

### 7.3 Quảng cáo
Quảng cáo gắn theo **các màn được chọn**; kịch bản ở **spec riêng do Human bổ sung** **[→L-5]**. Premium không thấy quảng cáo.

### 7.4 Chưa giải quyết (không tự quyết)
| Vấn đề | Chuyển |
|---|---|
| Cơ chế trial và gia hạn; điều kiện "người dùng mới"; hết hạn, hủy, khôi phục; nhãn "Miễn phí" vừa chỉ trial vừa chỉ bản Free (X-5) | **RE-1** |
| Ranh giới thống kê cơ bản/nâng cao; cân nặng thuộc Free hay Premium | **RE-5** |
| Spec kịch bản quảng cáo | **L-5** |

### 7.5 Quyền lợi trong các bản build nội bộ [HR-5]
- Build nội bộ GĐ1–GĐ4: mở các tính năng đã triển khai để kiểm thử; **chưa tích hợp Ads và thanh toán Premium**.
- Từ GĐ5: áp dụng chính thức quyền lợi Free/Premium (7.2); chi tiết RE-1, RE-5, L-5.

---

## 8. Success Metrics

### 8.1 North Star Metric [DECIDED R2]
> **Số buổi luyện tập hoàn thành trên mỗi người dùng hoạt động mỗi tuần.**

- Ngưỡng mục tiêu: **chưa có**, chờ căn cứ **[→L-2]**. PRD **không đặt ngưỡng KPI**.
- Định nghĩa "buổi hoàn thành", "người dùng hoạt động", mục tiêu ngày/tuần/tháng, múi giờ, chuyển ngày, tổng hợp: **[→RE-2]**.

### 8.2 Chỉ số hỗ trợ [AI] (chưa duyệt, chưa ngưỡng)
| Nhóm | Chỉ số | Module liên quan |
|---|---|---|
| Activation | % hoàn thành buổi đầu tiên | M03 |
| Retention | D1/D7/D30 | Toàn bộ |
| Thói quen | % duy trì Streak; % đạt mục tiêu tuần | M09 |
| Chất lượng | Tỷ lệ buổi lỗi GPS; crash-free; hao pin | M03, XM-02 |
| Cộng đồng | % buổi chia sẻ; báo cáo vi phạm và thời gian xử lý | M14–M16 |
| Monetization | Chuyển đổi sau trial; churn gói; doanh thu quảng cáo | M17, M18 |
| Quyền riêng tư | Yêu cầu xóa dữ liệu | XM-01 |
| Bản địa hóa | Tỷ lệ dùng từng ngôn ngữ/giao diện | M05 |

### 8.3 Yêu cầu đo lường chỉ số sản phẩm [HR-9, CR-01]
- Sản phẩm phải đo được các chỉ số đã thống nhất, **xuyên suốt các giai đoạn**.
- Thu thập dữ liệu tối thiểu, tôn trọng quyền riêng tư; **không tự đặt KPI khi chưa có căn cứ**; chưa chọn công nghệ Analytics.
- Chi tiết (sự kiện nào, đồng ý của người dùng, thời gian lưu) → FR/NFR, RE-9, RE-2.

---

## 9. Constraints & Risks

### 9.1 Ràng buộc đã chốt
C-1 không code/công nghệ/CSDL/API/PRD sớm (giai đoạn Business Context; PRD này chỉ tạo tài liệu); C-2 calo là ước tính; C-3 dữ liệu tối thiểu, xin quyền rõ ràng, bảo vệ GPS và sức khỏe, xóa dữ liệu, ẩn điểm đầu/cuối; C-4 không tuyên bố tuân thủ pháp lý khi chưa xác minh; C-5 ràng buộc riêng tư/pháp lý xem xét ngay tại RE và Architecture; C-6 Android trước; C-7 giá theo thị trường; C-8 phát hành sau GĐ6 + Release Quality Gate; C-10 không đổi tên thư mục/repository; C-11 không mở rộng phạm vi.

### 9.2 Rủi ro và hạn chế theo chủ đề
> Phần này là tổng hợp mức sản phẩm, **không** đi sâu giải pháp kỹ thuật.

| Chủ đề | Hạn chế / rủi ro | Module | Nguồn | Xử lý |
|---|---|---|---|---|
| **GPS** | Độ chính xác, mất tín hiệu, trạng thái "GPS tốt/sẵn sàng", chế độ Trong nhà không GPS | M03, XM-02 | R-5, UI | RE-7; RE |
| **Dữ liệu sức khỏe** | Dữ liệu bước, calo, **cân nặng** là dữ liệu nhạy cảm; nền tảng sức khỏe khác nhau theo hệ điều hành | M07, M10, M11, XM-01 | C-3, R-11 | RE-9; L-1 |
| **Quyền riêng tư** | Lộ vị trí khi chia sẻ; thu thập tối thiểu; quyền xóa | M14, M15, XM-01 | C-3, P-4 | RE-9 |
| **Hoạt động nền** | Ghi nhận buổi cần tiếp tục khi màn hình khóa/ứng dụng ở nền; thông báo phiên chạy (UI-12) | M02, M03 | A-3 (BC) | RE/Architecture (không bàn công nghệ) |
| **Hao pin** | GPS liên tục và đếm bước | M03, M07 | P-3, R-5 | RE |
| **Cộng đồng và kiểm duyệt** | Nội dung công khai toàn cầu, 9 ngôn ngữ, chưa có nhân sự/quy trình | M14–M16 | R-3, R-9 | RE-8; RE-13 |
| **Đồng bộ dữ liệu** | Hợp nhất dữ liệu cục bộ và đám mây; xung đột; xóa | M13 | RE-6 | RE-6 |
| **Quảng cáo và IAP** | Kịch bản Ads chưa có; trial→Free gây phản ứng; giá theo thị trường; chính sách cửa hàng | M17, M18 | R-4, R-6 | RE-1; L-5 |
| **Phạm vi phát triển** | Phạm vi rộng (22 module + 2 xuyên suốt; 9 ngôn ngữ; Light/Dark); dù chia 6 giai đoạn | Toàn bộ | R-1, R-9, R-10 | Roadmap; RE |
| **Liên tục dữ liệu khi nâng cấp** | Thiếu dữ liệu ở GĐ1 sẽ không thể phục vụ M19/M20 ở GĐ5 hoặc phải ghi lại | M03, M04, M19, M20 | HR-2, CR-02 | FR/NFR |
| **Sửa/xóa hoạt động** | Xóa ảnh hưởng thống kê, Streak, bài đăng cộng đồng | M04, M08, M09, M14 | HR-8 | FR, Business Rules |
| **Pháp lý** | Thị trường toàn cầu; chưa có người phụ trách pháp lý | XM-01, M22 | R-2 | L-4 |
| **Giả thuyết chưa kiểm chứng** | H-1…H-7 | — | R-8 | PND-1 |
| **UI chưa khớp quyết định** | U-1…U-23 | — | R-7 | RE-11 |

---

## 10. Open Questions & Traceability

### 10.1 Nguyên tắc
- **Không hỏi lại** các vấn đề Human đã quyết định (xem 10.2).
- Câu hỏi bên dưới là **Deferred to RE / Later / Pending** kế thừa từ Business Context, cộng với **quan sát mới của PRD (PRD-xx)**. Quan sát PRD-xx là **đề xuất/nhận định của AI**, không phải quyết định.

### 10.2 Quyết định Human → module (truy vết, không bỏ sót)
| Vòng | Quyết định | Module |
|---|---|---|
| Brief | Ghi nhận chạy bộ, đạp xe; GPS, tuyến đường; thống kê quãng đường, thời gian, tốc độ, calo; lịch sử; chia sẻ; nhắc nhở; Streak | M03, M04, XM-02, M14, M09 |
| R1 | Ads (theo màn, spec riêng) + IAP 3 gói | M17, M18 |
| R1 | Toàn cầu; phạm vi = toàn bộ UI + splash + onboarding; bỏ xe máy | M01, toàn bộ |
| R1 | Nền tảng sức khỏe của điện thoại | M10, XM-01 |
| R1 | Đăng nhập tùy chọn; sao lưu | M12, M13 |
| R1 | Streak theo tuần theo mục tiêu tuần | M09 |
| R2 | Sau trial → Free có Ads; Premium không Ads; giá năm tham chiếu 327.600đ | M17, M18 |
| R2 | Android trước; iOS roadmap | Phạm vi 3.4 |
| R2 | Chạy bộ + đi bộ + đạp xe | M03 |
| R2 | Đếm bước là chức năng riêng | M07 |
| R2 | Quyền lợi Free/Premium | M17, M19, M20 |
| R2 | Cộng đồng: báo cáo, bình luận, chặn, quản lý nội dung, quyền riêng tư; quản trị viên | M14, M15, M16 |
| R2 | Thu thập tối thiểu, xin quyền, bảo vệ GPS/sức khỏe, xóa dữ liệu, ẩn điểm đầu/cuối; không tuyên bố tuân thủ | XM-01, M02, M15 |
| R2 | PO là người quyết định cuối; North Star | Mục 1, 8 |
| R2 | 6 giai đoạn | Mục 6 |
| R3 | Approved Assumption (Problem, Goal, Persona, Pain Points, Value Prop) | Mục 2 |
| R3 | Build nội bộ mỗi GĐ; phát hành sau GĐ6 + Release Quality Gate | Mục 6, M22 |
| R3 | Đi bộ có calo; Trong nhà không GPS; cm và ft/in | XM-02, M03, M05 |
| R3 | Hai mục tiêu riêng (ngày vận động / buổi luyện tập) | M09 |
| R3 | Công cụ quản trị tối thiểu (4 chức năng) | M16 |
| R3 | OQ-17 → RE | M09, XM-02 |
| R3 | Ràng buộc riêng tư/pháp lý tại RE và Architecture | XM-01 |
| **R4** | **9 ngôn ngữ + theo thiết bị (thay EN+VI)** | **M05** |
| **R4** | **Theo dõi cân nặng, GĐ2** | **M11** |
| **R4** | **Dinh dưỡng → Future Roadmap** | **Mục 3.3** |
| **R4** | **Light/Dark/System, GĐ1** | **M05** |
| **R4** | **Splash dùng `img_logo.png`; chưa coi là đã thiết kế** | **M01** |
| **R4** | **Tên tạm Sport Running; STRIDE minh họa; tên thương mại sau; không đổi tên thư mục/repo** | **Mục 1, M22** |
| **HR1** | HR-1…HR-10 (mục 1.5) | M01, M03–M06, M14, M15, M19, M20, CR-01…CR-04 |
| **R6** | PRD-04, 07, 08, 09, 11 (mục 1.5) | M03, M05, M06, M09, M12, M14, M17, M21, M22, XM-01 |

### 10.3 Câu hỏi Deferred to RE
| ID | Vấn đề | Module | Xử lý ở | Chịu trách nhiệm đề xuất (vai trò) |
|---|---|---|---|---|
| RE-1 | Cơ chế trial, gia hạn, giá theo thị trường; nhãn "Miễn phí" | M17 | RE GĐ5 (làm sớm được) | BA/RE; PO duyệt |
| RE-2 | Định nghĩa buổi hoàn thành, người dùng hoạt động, mục tiêu ngày/tuần/tháng, múi giờ, chuyển ngày, tổng hợp; thuật ngữ; hai loại thời lượng | M03, M07, M08, M09, XM-02 | Trước khi đóng RE GĐ1 | BA/RE; PO duyệt |
| RE-3 | Quy tắc Streak | M09 | RE GĐ2 | BA/RE |
| RE-4 | Calo từng hoạt động, Trong nhà, calo ngày từ bước, dữ liệu cá nhân | XM-02, M05, M07 | RE GĐ1–2 | BA/RE |
| RE-5 | Ranh giới cơ bản/nâng cao, Free/Premium (gồm cân nặng) | M08, M11, M17, M19 | RE GĐ5; PO quyết | PO; BA/RE |
| RE-6 | Hợp nhất dữ liệu khi đăng nhập | M13 | RE GĐ3 | BA/RE |
| RE-7 | Phương pháp ghi nhận Trong nhà | M03 | RE GĐ1 | BA/RE |
| RE-8 | Công cụ quản trị: quyền, quy trình, giao diện, nhân sự | M16 | RE GĐ4 | BA/RE; PO chỉ định người |
| RE-9 | Ràng buộc quyền riêng tư, GPS, sức khỏe, pháp lý ảnh hưởng thiết kế | XM-01, M02, M07, M10–M15 | **Ngay từ đầu RE và Architecture** | BA/RE + kiến trúc sư; pháp lý tham vấn |
| RE-10 | Khử trùng lặp nguồn dữ liệu | M10, M07 | RE GĐ2 | BA/RE |
| RE-11 | UI Gap U-1…U-23 | Nhiều | Song song RE | UI/UX + BA/RE |
| RE-12 | Chi tiết theo dõi cân nặng | M11 | RE GĐ2 | BA/RE |
| RE-13 | 9 ngôn ngữ: biến thể, bản dịch, định dạng, kiểm duyệt đa ngôn ngữ, văn bản onboarding | M05, M01, M14 | RE GĐ1 | BA/RE + UI/UX |
| RE-14 | Hành vi giao diện Light/Dark/System, Design System | M05 | UI/UX Design và Architecture, trước build GĐ1 | UI/UX + kiến trúc sư |
| RE-15 | Đặc tả Splash và Onboarding | M01 | RE GĐ1 | BA/RE + UI/UX |
| RE-16 | **Đã duyệt (HR-3, HR-4):** Home tối thiểu, Cài đặt rút gọn, Thông tin cá nhân. Còn lại: thiết kế màn (UI/UX); trường dữ liệu, xử lý khi thiếu thông tin (FR) | M06, M05 | Trước build GĐ1 | UI/UX; BA/RE |
| RE-17 | Đối tượng người dùng chi tiết | Mục 2.5 | RE GĐ1 | BA/RE |
| RE-18 | Mục tiêu một buổi tập (quãng đường, thời gian, calo, nâng cao); phân biệt với mục tiêu ngày/tuần/tháng | M03, M09 | FR GĐ2 | BA/RE |
| RE-19 | Ảnh hưởng của sửa/xóa hoạt động đến thống kê, Streak, cộng đồng | M04, M08, M09, M14 | FR và Business Rules | BA/RE |
| RE-20 | Thông tin cá nhân: trường dữ liệu, xử lý khi thiếu thông tin | M05, XM-02, M11 | FR GĐ1 | BA/RE |
| RE-21 | Dữ liệu liên tục từ GĐ1 cho M19/M20; yêu cầu đo lường (sự kiện, đồng ý, thời gian lưu) | CR-01, CR-02 | FR/NFR | BA/RE + kiến trúc sư |

### 10.4 Câu hỏi Deferred to Later / Pending
| ID | Vấn đề | Module | Điều kiện | Chịu trách nhiệm đề xuất |
|---|---|---|---|---|
| L-1 | iOS và nền tảng sức khỏe iOS | M10, phạm vi | Khi kích hoạt roadmap iOS | PO |
| L-2 | Ngưỡng North Star và chỉ số | Mục 8 | Khi có căn cứ | PO + dữ liệu |
| L-3 | Tiêu chí Release Quality Gate | M22 | Trước GĐ6 | PO + QA |
| L-4 | Xác minh pháp lý, **Privacy Policy, Terms of Service**; **chỉ định người phụ trách pháp lý** | XM-01, M22, M21 | Bắt buộc trước phát hành | PO chỉ định pháp lý |
| L-5 | Spec kịch bản Ads | M18 | Trước đặc tả GĐ5 | PO |
| L-6 | Tên thương mại | M22 | Trước phát hành | PO |
| L-7 | Theo dõi dinh dưỡng | Roadmap | Khi có quyết định roadmap | PO |
| L-8 | Chia sẻ sang mạng xã hội/ứng dụng bên ngoài | M14, Roadmap | Khi có quyết định roadmap; cần đánh giá riêng tư vị trí | PO |
| PND-1 | Lịch kiểm chứng giả thuyết H-1…H-7 | Mục 2 | Pending, không chặn; H-3 trước GĐ4 | PO |

### 10.5 Trạng thái các quan sát PRD-01…PRD-11

| ID | Nội dung | Trạng thái | Phần còn lại chuyển |
|---|---|---|---|
| PRD-01 | M19, M20 giai đoạn | **Đã quyết** HR-2 | CR-02 → FR/NFR (RE-21) |
| PRD-02 | Build GĐ1–4 mở tính năng | **Đã quyết** HR-5 | FR; RE-5 |
| PRD-03 | Riêng tư mặc định | **Đã quyết** HR-6 | Business Rules |
| PRD-04 | Cài đặt/Hồ sơ theo giai đoạn | **Đã quyết** R6 | UI/UX (U-22) |
| PRD-05 | Onboarding | **Đã quyết** HR-7 | RE-15, UI/UX |
| PRD-06 | Chi tiết, sửa/xóa | **Đã quyết** HR-8 | FR, Business Rules (RE-19) |
| PRD-07 | Mục tiêu buổi | **Đã quyết** R6 | FR GĐ2 (RE-18) |
| PRD-08 | Phạm vi cộng đồng | **Đã quyết** R6 | FR GĐ4; L-8 |
| PRD-09 | Góp ý | **Đã quyết** R6 | — |
| PRD-10 | Đo lường | **Đã quyết** HR-9 | CR-01; RE-21; RE-9 |
| PRD-11 | Trợ giúp, điều khoản, chính sách | **Đã quyết** R6 | RE-9; L-4; U-23 |

### 10.6 Phân loại: chốt ngay và chuyển Functional Requirements

**A. Cần Human chốt ngay để PRD tiến hành:** **không còn.** 11 quan sát PRD-xx đều đã có quyết định.

**B. Chuyển Functional Requirements / Business Rules (không chặn PRD):** RE-2, RE-4, RE-7, RE-12, RE-13, RE-15, RE-18, RE-19, RE-20, RE-21; ảnh hưởng xóa/sửa; trường thông tin cá nhân; quy tắc riêng tư; luồng chi tiết Core Tracking.

**C. Theo giai đoạn / điều kiện:** các quyết định của Human ở bảng 10.8 và RE/L còn lại.

### 10.7 Phân biệt trạng thái yêu cầu
| Loại | Ví dụ trong PRD |
|---|---|
| **Yêu cầu đã chốt** [DECIDED/BRIEF/HR1] | Mục 3.1–3.5, 7, 10.2; HR-1…HR-10; CR-01…CR-04; module và giai đoạn như 6.1 |
| **Giả định được chấp nhận** [ASSUMED] | Tầm nhìn, bài toán, mục tiêu G-1…G-3, đối tượng U-A…U-C, H-1…H-7 |
| **Đề xuất AI chưa duyệt** [AI] | Chỉ số hỗ trợ mục 8.2; người chịu trách nhiệm theo vai trò; các phương án và đề xuất ở 10.8; BCP-1…BCP-7 (chờ phê duyệt) |
| **Chấp nhận sơ bộ** | Ưu tiên P0/P1/P2 (HR-10) |

### 10.8 Bảng quyết định còn lại cho Human (cấp sản phẩm)

> Không có mục nào chặn PRD hay FR GĐ1. Đề xuất do AI nêu; **chưa phải quyết định**.

| ID | Vấn đề | Đề xuất AI và lý do | Ảnh hưởng nếu chậm | Cần quyết trước |
|---|---|---|---|---|
| D-1 | Chỉ định người phụ trách pháp lý/quyền riêng tư (L-4) | Chỉ định sớm: RE-9 và Privacy Policy cần người chịu trách nhiệm | Không xác minh được nghĩa vụ; chặn phát hành | Trước đặc tả GĐ3 (tài khoản); bắt buộc trước phát hành |
| D-2 | Biến thể ngôn ngữ (Bồ Đào Nha/Brazil; Trung giản thể/phồn thể) (RE-13) | Brazil và giản thể theo thị trường đông nhất; cần xác nhận | Chặn bản dịch | Trước build GĐ1 hoàn tất |
| D-3 | Định nghĩa buổi hoàn thành, ngày vận động (RE-2) | AI đề xuất trong FR (Proposed) | Ảnh hưởng North Star, Streak | Khi duyệt FR GĐ1 |
| D-4 | Người vận hành kiểm duyệt cộng đồng (RE-8) | PO chỉ định vai trò | Không thể kiểm duyệt khi mở cộng đồng | Trước GĐ4 |
| D-5 | Ranh giới Free/Premium gồm cân nặng (RE-5); cơ chế trial (RE-1) | Quyết ở RE GĐ5 | Chặn đặc tả GĐ5 | Trước GĐ5 |
| D-6 | Spec kịch bản quảng cáo (L-5) | PO cung cấp | Chặn đặc tả Ads | Trước GĐ5 |
| D-7 | Tiêu chí Release Quality Gate (L-3) | PO + QA định nghĩa sớm | Không kết thúc GĐ6 | Trước GĐ6 |
| D-8 | Lịch kiểm chứng giả thuyết H-1…H-7 (PND-1) | H-3 trước GĐ4 | Rủi ro xây sai nhu cầu | Trước GĐ4 |

Các quyết định thuộc FR (Proposed/Pending) nằm trong `functional-requirements.md`.

## Phụ lục A – Danh mục ảnh UI (đối chiếu `docs/design/`)

| ID | Tệp | Module chính |
|---|---|---|
| UI-01 | `sc_chuẩn_bi_chạy_GPS_sẵn_sàng.png` | M03 |
| UI-02 | `Màn hình chạy bộ STRIDE chờ định vị-1.png` | M03, M02 |
| UI-03 | `Sẵn sàng chạy_ đếm ngược 3-3.png` | M03 |
| UI-04 | `Đang chạy trong công viên-4.png` | M03 |
| UI-05 | `Chạy bộ tạm dừng trên bản đồ-5.png` | M03 |
| UI-06 | `Hoàn thành buổi chạy, lộ trình xanh-6.png` | M03 |
| UI-07 | `Lưu hoạt động chạy bộ buổi sáng-2.png` | M03, M15 |
| UI-08 | `sc_history_exist_data.png` | M04 |
| UI-09 | `sc_history_not_data.png` | M04 |
| UI-10 | `sc_setting_don_vi_do.png` | M05 |
| UI-11 | `sc_setting_laguages.png` | M05 |
| UI-12 | `sc_setting_quyen_truy_cap.png` | M02 |
| UI-13 | `sc_trang_chu_exist_data.png` | M06, M07 |
| UI-14 | `sc_trang_chu_not_data.png` | M06, M07 |
| UI-15 | `sc_qquãng_đường_hôm_nay.png` | M07, XM-02 |
| UI-16 | `sc_thoi_gian_ban_dong_hom_nay.png` | M07 |
| UI-17 | `sc_hoat_dong_trong_tuan.png` | M07 |
| UI-18 | `sc_tien_do_exist_data.png` | M08 |
| UI-19 | `sc_tien_do_not_data.png` | M08, M07 |
| UI-20 | `Chọn tuần tháng 12-2.png` | M08 |
| UI-21 | `Màn hình kỷ lục cá nhân-7.png` | M08 |
| UI-22 | `sc_Thiết_lập_mục tiêu vận động tuần-1.png` | M09, M11 (tab Cân nặng) |
| UI-23 | `sc_setting_muc_tieu.png` | M09 |
| UI-24 | `sc_setting_nhac_nho_thong_bao.png` | M09 |
| UI-25 | `sc_setting_nguon_du_lieu.png` | M10 |
| UI-26 | `sc_login_google.png` | M12, M13 |
| UI-27 | `sc_ho_so_cat_dat.png` | M12, M05, M17 (cần tách theo PRD-04, U-22) |
| UI-28 | `sc_cong_dong_share.png` | M14 |
| UI-29 | `sc_dang_theo_doi.png` | M14 |
| UI-30 | `sc_buoi_chay_save_ca_nhan.png` | M14 |
| UI-31 | `sc_share_buoi_chay_da_hoan_thanh.png` | M14, M15 |
| UI-32 | `sc_view_ho_so_nguoi_chay_tren_cong_dong.png` | M14, M15 |
| UI-33 | `Gói Premium cho hành trình chạy.png` | M17, M19, M20 |
| UI-34 | `sc_setting_feelback.png` | M21 |
| UI-35 | `sc_setting_rate_app.png` | M21, M05 (nền) |
| UI-36 | `img_logo.png` | M01 |
| UI-37 | `onboarding_1.mp4` | M01 |
| UI-38 | `onboarding_2.mp4` | M01 |
| UI-39 | `onboarding_3.mp4` | M01 |

35 màn PNG + 1 logo + 3 video = **39 tệp**, mỗi tệp được gán cho ít nhất một module.

---

## Phụ lục B – Kiểm tra chất lượng PRD (V1.0)

### B.1 Kiểm tra nội dung (10 hạng mục theo yêu cầu hoàn thiện)
| # | Hạng mục | Kết quả | Bằng chứng |
|---|---|---|---|
| 1 | Toàn bộ module và chức năng | ✅ | 22 + 2 module (mục 4.1); chức năng R5, R6 ánh xạ M03–M06, M09, M12, M14, M17, M21, M22 |
| 2 | In Scope / Out of Scope / Future Roadmap | ✅ | 3.1–3.3; thêm L-8 vào Future Roadmap |
| 3 | Roadmap và dependency | ✅ | 6.1–6.4; phụ thuộc mới R5, R6 |
| 4 | Quyết định Human | ✅ | 1.5 (HR-1…HR-10, R6); 10.2 |
| 5 | Mô hình kinh doanh | ✅ | Mục 7 + 7.5 |
| 6 | Yêu cầu xuyên suốt | ✅ | CR-01…CR-04, XM-01, XM-02 |
| 7 | Quyền riêng tư và bảo mật | ✅ | XM-01, M02, M15, CR-03; PRD-11 |
| 8 | Vấn đề UI còn thiếu | ✅ | U-1…U-23 theo dõi ở RE-11; không thiết kế mới |
| 9 | Traceability | ✅ | Trường nguồn từng module; 10.2; Phụ lục A |
| 10 | Vấn đề chuyển tiếp sang FR | ✅ | 10.3–10.6, 10.8 |

### B.2 10 tiêu chí kiểm tra PRD (không đổi tiêu chí)
| # | Tiêu chí | V0.1 | V0.2 | **V1.0** | Bằng chứng |
|---|---|---|---|---|---|
| 1 | Bám sát Business Context | ✅ | ⚠️ | ✅ | Baseline đồng bộ V1.2; 7 BCP đều trong quyết định và đã áp dụng |
| 2 | Không bỏ sót quyết định Human | ✅ | ✅ | ✅ | 10.2, 1.5 |
| 3 | Không tự mở rộng phạm vi | ⚠️ | ⚠️ | ✅ | Mọi mở rộng do Human quyết và đã vào baseline; PRD-07, PRD-08(b) theo hướng không mở rộng (chia sẻ ngoài → L-8) |
| 4 | Đầy đủ module cấp sản phẩm | ✅ | ✅ | ✅ | 22 + 2 |
| 5 | Module có ID, ánh xạ giai đoạn | ✅ | ✅ | ✅ | 4.1, 6.1 |
| 6 | Phụ thuộc nhận diện | ✅ | ✅ | ✅ | 6.2 |
| 7 | Vấn đề chưa rõ được quản lý | ✅ | ✅ | ✅ | 10.3–10.8; 11 quan sát đã quyết; D-1…D-8 có thời điểm |
| 8 | Truy vết nguồn | ✅ | ✅ | ✅ | Trường nguồn, Phụ lục A |
| 9 | Phân biệt giả định/yêu cầu chính thức | ✅ | ✅ | ✅ | 1.2, 10.7 |
| 10 | Không đi sâu kỹ thuật | ✅ | ✅ | ✅ | Không công nghệ, CSDL, API |

**Tổng: 10 ✅ · 0 ⚠️ · 0 ❌ về tiêu chí.**

### B.3 Phân loại
**PASS WITH CONDITIONS** (đề xuất của AI; **chưa có xác nhận của Human**).

Lý do không phải PASS đầy đủ: còn điều kiện cần theo dõi dù không chặn:
1. Giả thuyết H-1…H-7 chưa kiểm chứng (PND-1).
2. Thiếu thiết kế cho nhiều màn mới (U-18, U-19, U-21, U-22, U-23, U-14, U-15…).
3. D-1…D-8 chưa quyết; D-1 (người phụ trách pháp lý) chưa được chỉ định.
4. Ads spec, Release Quality Gate, tên thương mại chưa có.

Không có vấn đề chặn. Mọi điều kiện còn lại thuộc FR hoặc giai đoạn sau, nên cho phép tạo bản nháp Functional Requirements.

---

*Hết PRD V1.0. Ready for Approval; chưa có phê duyệt của Human.*
