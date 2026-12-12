# Business Context – Sport Running

| Mục | Giá trị |
|---|---|
| Giai đoạn | Business Context – **HOÀN THÀNH**. Baseline V1.1 (Git commit `8dc7f88`) được Product Owner phê duyệt Quality Gate ngày 2026-12-11. **V1.2** đồng bộ các quyết định Human sau đó (R5, R6). Requirement Engineering đã bắt đầu. |
| Phiên bản | **V1.3** (đồng bộ R7, mục 15; kế thừa V1.2 → V1.1 `8dc7f88` → V1.0 → v0.3 → v0.2 → v0.1; lịch sử ở mục 13; **thay đổi V1.2 ở mục 14**) |
| Tác giả | AI (vai trò Senior BA) |
| Product Owner / người quyết định cuối | Human |
| Tài liệu liên quan | `open-questions.md` V1.3, `business-context-gate.md` V1.1 + phụ lục V1.2 (kèm danh sách bàn giao), `PRD.md`, `docs/design/` |
| Kết quả Quality Gate | **PASS WITH CONDITIONS – đã được Product Owner phê duyệt cho V1.1** (V1.2 không làm đổi kết quả, xem `business-context-gate.md` mục 8); không còn vấn đề chặn toàn bộ Requirement Engineering; các điều kiện còn tồn tại nằm ở mục 12 và `business-context-gate.md` |

## 0. Quy ước

### 0.1 Trạng thái nghiệp vụ
| Trạng thái | Ý nghĩa |
|---|---|
| **Decided** | Human đã chốt. Không tự ý thay đổi. |
| **Approved Assumption** | Giả định được Human chấp nhận làm cơ sở ban đầu; **chưa kiểm chứng thực tế**. |
| **Deferred to RE** | Giao cho Requirement Engineering làm rõ. **Chưa được coi là đã giải quyết.** |
| **Deferred to Later** | Hoãn sang giai đoạn/roadmap sau, có điều kiện xử lý. |
| **Pending** | Chờ Human quyết định. |

### 0.2 Nguồn thông tin
| Nhãn | Ý nghĩa |
|---|---|
| **[PROVIDED]** | Human cung cấp trong brief. |
| **[R1] [R2] [R3] [R4]** | Quyết định của Human vòng 1, 2, 3, 4. |
| **[R5]** | Human Review PRD V0.1 (HR-1…HR-10). |
| **[R6]** | Quyết định chốt PRD-04, 07, 08, 09, 11 và cho phép đồng bộ baseline. |
| **[R7]** | Quyết định Human chốt yêu cầu Core Tracking (Trong nhà, dữ liệu giả, mất GPS/mạng, khôi phục, xóa, Auto Pause, pace/tốc độ, ngôn ngữ dự phòng, giao diện, cân nặng, hồ sơ công khai, quyền theo ngữ cảnh, analytics tối thiểu). Chấp nhận Business Context V1.2 và PRD V1.0 (PASS WITH CONDITIONS). |
| **[UI]** | Quan sát từ `docs/design/`. Có thiết kế hoặc tài nguyên **không đồng nghĩa** nghiệp vụ đã được đặc tả. Khi mâu thuẫn với quyết định, quyết định thắng. |
| **[AI]** | Đề xuất hoặc phân tích của AI; **chưa phải quyết định** nếu chưa được duyệt. |

---

## 1. Product Overview

Ứng dụng vận động di động. **Tên dự án tạm thời: Sport Running.** Tên thương mại sẽ quyết định trước phát hành. "STRIDE" trong ảnh UI chỉ là **tên minh họa** [R4].

| # | Năng lực | Trạng thái | Nguồn |
|---|---|---|---|
| 1 | Ghi nhận hoạt động bằng GPS: **chạy bộ, đi bộ, đạp xe**. | Decided | [PROVIDED][R1][R2] |
| 2 | Chế độ **Trong nhà** không dùng GPS; phương pháp ghi nhận làm rõ ở RE. | Decided; phương pháp: Deferred to RE | [R3] |
| 3 | Tuyến đường trên bản đồ; thống kê quãng đường, thời gian, pace. | Decided | [PROVIDED] |
| 4 | Calo ước tính cho chạy bộ, đi bộ, đạp xe. | Decided | [PROVIDED][R3] |
| 5 | Lịch sử, thống kê luyện tập, kỷ lục cá nhân. | Decided | [PROVIDED][UI] |
| 6 | **Đếm bước chân hằng ngày**, chức năng riêng tách khỏi ghi nhận GPS. | Decided | [R2] |
| 7 | Mục tiêu: **số ngày vận động** và **số buổi luyện tập** là hai chỉ số riêng; mục tiêu bước/ngày. | Decided; định nghĩa: Deferred to RE | [R3] |
| 8 | Streak; nhắc nhở luyện tập. | Decided; quy tắc: Deferred to RE | [PROVIDED][R1] |
| 9 | **Theo dõi cân nặng**: ghi nhận, xem lịch sử và biểu đồ thay đổi. | Decided (GĐ2); chi tiết: Deferred to RE | [R4] |
| 10 | Cộng đồng (**trong ứng dụng**): feed; chia sẻ hoạt động đã hoàn thành; **tìm kiếm người dùng theo tên**; theo dõi/bỏ theo dõi; thích, bình luận; hồ sơ công khai với thông tin tối thiểu; quản lý bài đăng của mình; báo cáo, chặn; kiểm soát quyền riêng tư và hiển thị tuyến đường. Chia sẻ ra mạng xã hội/ứng dụng bên ngoài: Future Roadmap. | Decided | [PROVIDED][R2][R6] |
| 11 | Công cụ quản trị tối thiểu (quản lý báo cáo vi phạm, kiểm duyệt bài/bình luận, gỡ nội dung, quản lý người dùng vi phạm). | Decided hướng; chi tiết: Deferred to RE | [R3] |
| 12 | Đăng nhập tùy chọn (Google), sao lưu/đồng bộ. | Decided | [R1][UI] |
| 13 | Nguồn dữ liệu: cảm biến điện thoại, nền tảng sức khỏe của điện thoại; khử trùng lặp. | Decided | [R1] |
| 14 | Quảng cáo (bản Free) + Premium IAP. | Decided | [R1][R2] |
| 15 | **9 ngôn ngữ** theo thiết kế + tùy chọn theo hệ thống thiết bị (thay thế quyết định EN+VI của R2). | Decided; bản dịch/phạm vi: Deferred to RE | [R4] |
| 16 | **Giao diện Light, Dark, System Default.** | Decided (GĐ1); Design System: Deferred to RE | [R4] |
| 17 | Đơn vị: km/mi, kg/lb, cm và ft/in. | Decided | [R2][R3] |
| 18 | **Chi tiết hoạt động**: xem tuyến đường và chỉ số, sửa tên hoặc ghi chú, xóa hoạt động (GĐ1). Ảnh hưởng của xóa đến thống kê, Streak, cộng đồng: Deferred to RE. | Decided | [R5][R6] |
| 19 | **Thông tin cá nhân** để ước tính calo (GĐ1); chi tiết trường dữ liệu và xử lý khi thiếu thông tin: Deferred to RE. **Không bắt buộc đăng nhập** để ghi nhận hoạt động cá nhân. | Decided | [R5][R6] |
| 20 | **Hoạt động mặc định riêng tư** từ GĐ1; người dùng chủ động chia sẻ (công khai từ GĐ4). | Decided | [R5][R6] |
| 21 | **Đo lường chỉ số sản phẩm xuyên suốt**, thu thập dữ liệu tối thiểu, không đặt KPI khi chưa có căn cứ, chưa chọn công nghệ Analytics. | Decided | [R5][R6] |
| 22 | **Trợ giúp, Điều khoản, Chính sách quyền riêng tư** thuộc phạm vi sản phẩm (hoàn thiện GĐ6; yêu cầu quyền riêng tư/dữ liệu xác định từ GĐ1). | Decided | [R6] |

---

## 2. Business Context

- Dự án ở giai đoạn Business Context; có thiết kế UI/UX; chưa có code [PROVIDED].
- Ứng dụng di động B2C; **thị trường toàn cầu; Android trước, iOS trong roadmap** [R2].
- Doanh thu: quảng cáo + IAP [R1][R2].
- Product Owner là người quyết định cuối cùng [R2].
- **6 giai đoạn**; mỗi giai đoạn có **bản build kiểm thử nội bộ**; **chỉ phát hành công khai sau giai đoạn 6 và đạt Release Quality Gate** [R3][R4].
- *Approved Assumption:* thị trường có đối thủ lớn; chưa có phân tích cạnh tranh (H-6).

## 3. Business Problem – **Approved Assumption** [R3][R4: giữ nguyên]
1. Người tập cần một công cụ đơn giản ghi lại buổi vận động bằng GPS và đếm bước mà không phải dùng nhiều ứng dụng.
2. Người dùng khó duy trì thói quen nếu thiếu nhắc nhở, mục tiêu và cảm giác tiến bộ.
3. Người dùng muốn kết nối cộng đồng nhưng lo ngại lộ vị trí.
4. Doanh nghiệp cần sản phẩm thu hút, giữ chân người dùng và tạo doanh thu.

## 4. Business Goal
| ID | Mục tiêu | Trạng thái |
|---|---|---|
| G-1 | Ghi nhận chính xác, dễ dùng cho chạy bộ, đi bộ, đạp xe; đếm bước hằng ngày; theo dõi cân nặng. | Approved Assumption (phần cân nặng: Decided [R4]) |
| G-2 | Hình thành và duy trì thói quen vận động. | Approved Assumption |
| G-3 | Cộng đồng an toàn, riêng tư, có kiểm duyệt. | Approved Assumption |
| G-4 | Doanh thu từ quảng cáo (Free) và IAP tháng/năm. | **Decided** |
| G-5 | Tiếp cận người dùng toàn cầu qua 9 ngôn ngữ và 3 chế độ giao diện. | **Decided** [R4] |

## 5. Target Users – **Approved Assumption** [R3]
| Persona | Nhu cầu |
|---|---|
| Người mới tập / đi bộ | Dễ dùng, mục tiêu rõ, động lực. |
| Người chạy bộ/đạp xe thường xuyên | GPS chính xác, pace, kỷ lục, so sánh buổi tập. |
| Người dùng xã hội | Cộng đồng, theo dõi, quyền riêng tư. |

Độ tuổi, quốc gia ưu tiên, trình độ: chưa xác định (Deferred to RE).

## 6. User Pain Points – **Approved Assumption** [R3]
P-1 dùng nhiều ứng dụng; P-2 mất động lực; P-3 GPS sai, hao pin; P-4 lo lộ vị trí; P-5 mất lịch sử khi đổi máy; P-6 quảng cáo phiền, tính năng bị khóa; P-7 dữ liệu nhiều nguồn bị trùng/lệch.

## 7. Product Value Proposition – **Approved Assumption** [R3]
> "Một ứng dụng để ghi lại mọi hành trình chạy bộ, đi bộ, đạp xe và số bước hằng ngày; hiểu tiến bộ của mình; giữ vững thói quen – cùng cộng đồng thân thiện và riêng tư."

---

## 8. Initial Product Scope

### 8.1 Phân loại phạm vi

**In Scope (chính thức):** toàn bộ chức năng ở mục 8.3, gồm các bổ sung của R4 (theo dõi cân nặng GĐ2, 9 ngôn ngữ + theo thiết bị, Light/Dark/System GĐ1, Splash dùng `img_logo.png`) và của **R5/R6** (Home tối thiểu, Cài đặt rút gọn, thông tin cá nhân; chi tiết/sửa/xóa hoạt động; phân tích nâng cao và xuất GPX ở GĐ5; mặc định riêng tư; đo lường; phạm vi cộng đồng trong ứng dụng; Trợ giúp, Điều khoản, Chính sách).

**Out of Scope (phiên bản hiện tại):**
- Xe máy.
- Theo dõi dinh dưỡng.
- Mọi chức năng chưa được Human thống nhất.

**Future Roadmap:**
- Theo dõi dinh dưỡng [R4].
- iOS và nền tảng sức khỏe iOS [R2].
- **Chia sẻ sang mạng xã hội hoặc ứng dụng bên ngoài** [R6] (L-8).

### 8.2 Nguyên tắc phát triển [Decided]
- 6 giai đoạn: **1 Core Tracking → 2 Fitness & Health → 3 Account & Cloud → 4 Community → 5 Monetization → 6 Release.**
- Mỗi giai đoạn có bản build kiểm thử nội bộ.
- Phát hành công khai chỉ sau giai đoạn 6 **và** đạt Release Quality Gate (tiêu chí: Deferred to Later).
- **[R5]** Build nội bộ GĐ1–4 mở các tính năng đã triển khai để kiểm thử, **chưa tích hợp Ads và thanh toán Premium**; từ GĐ5 áp dụng chính thức quyền lợi Free/Premium.
- **[R6]** Không hiển thị các chức năng chưa triển khai trong build của giai đoạn trước.
- **[R6]** Build nội bộ dùng kênh góp ý **ngoài ứng dụng**; góp ý, hỗ trợ, đánh giá trong ứng dụng hoàn thiện ở GĐ6.

### 8.3 Ánh xạ chức năng theo giai đoạn
> Ánh xạ do Human duyệt [R3], cập nhật theo R4, R5, R6. Không còn mục [AI] chưa duyệt ở bảng này.

| GĐ | Chức năng trong phạm vi |
|---|---|
| **1 Core Tracking** | Chọn hoạt động (đi bộ/chạy bộ/đạp xe) — **luyện tập tự do** [R6]; chế độ Ngoài trời/Trong nhà; đếm ngược, tạm dừng/tiếp tục/kết thúc, khóa màn hình; bản đồ và thống kê buổi (quãng đường, thời gian, pace, calo ước tính); lưu hoạt động (tên, cảm nhận, ghi chú, ảnh; **mặc định riêng tư**); lịch sử; **chi tiết hoạt động, sửa tên/ghi chú, xóa** [R5]; xin quyền (vị trí, hoạt động thể chất, thông báo); **Cài đặt cơ bản: ngôn ngữ (9 + theo thiết bị), đơn vị, giao diện Light/Dark/System, quyền truy cập, thông tin cá nhân** [R5, R6]; **Home tối thiểu** [R5] (mục 8.5); Splash (`img_logo.png`); onboarding (3 video); **không bắt buộc đăng nhập**; yêu cầu quyền riêng tư và dữ liệu xác định từ GĐ1 |
| **2 Fitness & Health** | Đếm bước hằng ngày; Home đầy đủ; quãng đường/thời gian vận động hôm nay; hoạt động trong tuần; Tiến độ (tuần/tháng/năm); kỷ lục cá nhân; mục tiêu (bước/ngày, số ngày vận động, số buổi luyện tập) **và mục tiêu của một buổi tập (quãng đường, thời gian, calo, mục tiêu nâng cao) được làm rõ ở FR GĐ2** [R6]; Streak; nhắc nhở; nguồn dữ liệu (nền tảng sức khỏe, thiết bị); **theo dõi cân nặng (ghi nhận, lịch sử, biểu đồ)** |
| **3 Account & Cloud** | **Tài khoản, hồ sơ, đăng nhập Google, sao lưu và đồng bộ**; xóa tài khoản và dữ liệu; cập nhật yêu cầu quyền riêng tư theo tài khoản và đồng bộ [R6] |
| **4 Community** | **Hồ sơ cộng đồng, theo dõi và tương tác xã hội** [R6]: chia sẻ hoạt động đã hoàn thành (chọn hoạt động, quyền riêng tư, ẩn điểm đầu/cuối, hiển thị tuyến đường); feed; tìm kiếm người dùng theo tên; theo dõi/bỏ theo dõi; thích, bình luận; hồ sơ công khai tối thiểu; quản lý bài đăng của mình; báo cáo, chặn; công cụ quản trị tối thiểu; cập nhật yêu cầu quyền riêng tư cho cộng đồng |
| **5 Monetization** | **Premium và quản lý gói đăng ký** [R6]: gói Miễn phí 1 tháng, tháng 39.000đ, năm giảm 30%; khôi phục giao dịch; khóa tính năng Premium; **phân tích nâng cao và xuất GPX** [R5]; quảng cáo (theo spec riêng); cập nhật yêu cầu quyền riêng tư cho thanh toán |
| **6 Release** | Góp ý, hỗ trợ và đánh giá ứng dụng (M21); **Trợ giúp, Điều khoản dịch vụ, Chính sách quyền riêng tư hoàn thiện** [R6]; xác minh pháp lý; chốt tên thương mại; Release Quality Gate; bản phát hành công khai |

**Dữ liệu từ giai đoạn đầu [R5]:** dữ liệu tạo ở GĐ1–GĐ4 phải đủ để phục vụ phân tích nâng cao và xuất GPX ở GĐ5, không bị mất hoặc phải ghi lại khi nâng cấp (chi tiết: RE-21).

### 8.4 Free và Premium [Decided R2]
| Free (có quảng cáo) | Premium (không quảng cáo) |
|---|---|
| Ghi nhận hoạt động đầy đủ, lịch sử, thống kê cơ bản, cộng đồng, mục tiêu, Streak, nhắc nhở | Không quảng cáo; phân tích pace chi tiết; so sánh buổi luyện tập; xu hướng dài hạn; báo cáo nâng cao; xuất GPX |

Theo dõi cân nặng thuộc Free hay Premium chưa được quyết (Deferred to RE, cùng ranh giới cơ bản/nâng cao).

### 8.5 Home tối thiểu và Cài đặt rút gọn cho giai đoạn 1 — **Decided [R5]; chưa có thiết kế**
**Quyết định:** bản build Core Tracking có Home tối thiểu và Cài đặt rút gọn, với **luồng sử dụng trọn vẹn: bắt đầu, ghi nhận, kết thúc và xem lại hoạt động**.

**Căn cứ:** thiết kế Home hiện có (`sc_trang_chu_not_data`, `sc_trang_chu_exist_data`) thuộc GĐ2 vì chứa đếm bước, hoạt động tuần, chuông nhắc nhở.

| Thành phần | GĐ1 | Lý do |
|---|---|---|
| Tiêu đề "Hôm nay" và ngày | Giữ | Có trong thiết kế |
| Thẻ "Sẵn sàng chạy bộ? – Bắt đầu chạy" | Giữ; dẫn tới màn chọn hoạt động | Cho phép bắt đầu hoạt động |
| "Buổi chạy gần nhất" (kèm trạng thái rỗng) | Giữ | Dữ liệu từ GĐ1 |
| Thẻ bước chân, hoạt động trong tuần | **Ẩn** | GĐ2 |
| Chuông thông báo | **Ẩn** | Nhắc nhở thuộc GĐ2 |
| Thanh điều hướng | Trang chủ, **Chạy**, Lịch sử, **Cài đặt**; tab Tiến độ ẩn đến GĐ2 | Không hiển thị chức năng chưa triển khai [R6] |

**Tách Cài đặt và Hồ sơ theo giai đoạn [R6, PRD-04]:**
| GĐ | Nội dung |
|---|---|
| 1 | **Cài đặt**: cài đặt cơ bản, ngôn ngữ, đơn vị, giao diện, quyền truy cập, thông tin cá nhân |
| 3 | **Hồ sơ/Tài khoản**: tài khoản, hồ sơ, đăng nhập, sao lưu và đồng bộ |
| 4 | Hồ sơ cộng đồng, theo dõi và tương tác xã hội |
| 5 | Premium và quản lý gói đăng ký |

Màn "Hồ sơ" hiện có (`sc_ho_so_cat_dat`) trộn mục của nhiều giai đoạn; cần tách và ẩn mục chưa triển khai (U-22).

**Còn lại:** không có thiết kế cho Home tối thiểu và Cài đặt rút gọn (U-19, U-22) → UI/UX; chi tiết trường thông tin cá nhân → FR (RE-20).

### 8.6 Kiểm kê thiết kế (cập nhật V1.1)
Trạng thái thư mục `docs/design/` **không đổi** so với lần kiểm đếm V1.0: **39 tệp** = 35 màn PNG + 1 logo + 3 video onboarding. Đã kiểm tra lại số lượng ở lượt này. R4 **không bổ sung thiết kế mới**.

Các tài nguyên quan trọng [UI]:
| Tài nguyên | Hiện trạng | Kết luận |
|---|---|---|
| Splash | Không có màn. `img_logo.png` (icon nền navy, hình người chạy) được Human chọn làm tài nguyên | **Chưa được thiết kế**; chỉ có tài nguyên logo |
| Onboarding | 3 video minh họa, 6 giây, không có văn bản/nút/luồng; chữ trong video bằng tiếng Anh | Có tài nguyên; chưa đặc tả |
| Ngôn ngữ | `sc_setting_laguages` liệt kê 10 dòng: **Theo thiết bị** + 9 ngôn ngữ | Khớp R4 (đối chiếu ở mục 8.7) |
| Giao diện | Chỉ có dòng "Giao diện: Sáng" trong nền ảnh `sc_setting_rate_app` | Chưa có màn chọn 3 chế độ, chưa có Dark |
| Cân nặng | Chỉ có tab "Cân nặng" trong nền ảnh `Thiết_lập_mục tiêu vận động tuần-1` | Chưa có màn ghi nhận/lịch sử/biểu đồ |
| Dinh dưỡng | Tab "Dinh dưỡng" cùng nền ảnh | Ngoài phạm vi; cần ẩn/bỏ khỏi thiết kế |

### 8.7 Đối chiếu danh sách ngôn ngữ với thiết kế [R4]
Theo `sc_setting_laguages.png`, 9 ngôn ngữ và 1 tùy chọn hệ thống:

| # | Mục trong thiết kế |
|---|---|
| 0 | Theo thiết bị (tùy chọn hệ thống) |
| 1 | Tiếng Việt |
| 2 | English |
| 3 | Español |
| 4 | Français |
| 5 | Deutsch |
| 6 | Português |
| 7 | 日本語 |
| 8 | 한국어 |
| 9 | 中文 |

Điểm chưa xác định: biến thể tiếng Bồ Đào Nha (Brazil/Bồ Đào Nha) và tiếng Trung (giản thể/phồn thể); khi nào bản dịch hoàn tất; kiểm duyệt cộng đồng đa ngôn ngữ → **Deferred to RE** (RE-13).

### 8.8 Danh sách màn hình theo giai đoạn
Tổng: 35 màn + 3 video + 1 logo; ánh xạ giữ nguyên như V1.0 (12 + 13 + 2 + 5 + 1 + 2 = 35), điều chỉnh bởi R4:

| GĐ | Màn / tài nguyên | Ghi chú R4 |
|---|---|---|
| 1 | `Màn hình chạy bộ STRIDE chờ định vị-1` · `sc_chuẩn_bi_chạy_GPS_sẵn_sàng` · `Sẵn sàng chạy_ đếm ngược 3-3` · `Đang chạy trong công viên-4` · `Chạy bộ tạm dừng trên bản đồ-5` · `Hoàn thành buổi chạy, lộ trình xanh-6` · `Lưu hoạt động chạy bộ buổi sáng-2` · `sc_history_exist_data` · `sc_history_not_data` · `sc_setting_don_vi_do` · `sc_setting_laguages` · `sc_setting_quyen_truy_cap` · `onboarding_1/2/3.mp4` · `img_logo.png` | Thêm: giao diện (chưa có màn), Splash (tài nguyên), Home tối thiểu (chưa có màn) |
| 2 | `sc_trang_chu_exist_data` · `sc_trang_chu_not_data` · `sc_qquãng_đường_hôm_nay` · `sc_thoi_gian_ban_dong_hom_nay` · `sc_hoat_dong_trong_tuan` · `sc_tien_do_exist_data` · `sc_tien_do_not_data` · `Chọn tuần tháng 12-2` · `Màn hình kỷ lục cá nhân-7` · `sc_Thiết_lập_mục tiêu vận động tuần-1` · `sc_setting_muc_tieu` · `sc_setting_nhac_nho_thong_bao` · `sc_setting_nguon_du_lieu` | Thêm: cân nặng (chưa có màn). Bỏ tab Dinh dưỡng |
| 3 | `sc_login_google` · `sc_ho_so_cat_dat` | Xóa tài khoản/dữ liệu: chưa có màn |
| 4 | `sc_cong_dong_share` · `sc_dang_theo_doi` · `sc_buoi_chay_save_ca_nhan` · `sc_share_buoi_chay_da_hoan_thanh` · `sc_view_ho_so_nguoi_chay_tren_cong_dong` | Quản trị, báo cáo/chặn: chưa có màn |
| 5 | `Gói Premium cho hành trình chạy` | Ads: chưa có |
| 6 | `sc_setting_feelback` · `sc_setting_rate_app` | — |

### 8.9 UI Gap (cập nhật V1.1)
**Đã giải quyết bằng quyết định R4 (loại khỏi gap):**
- Ngôn ngữ (X-1): thiết kế 9 ngôn ngữ nay khớp quyết định.
- Quyết định về tab Dinh dưỡng/Cân nặng (X-2) và Giao diện (X-3).
- Nhận diện tạm thời (X-7): STRIDE là minh họa; `img_logo.png` là tài nguyên tạm.
- Splash: có tài nguyên (không phải đã thiết kế).

**Còn lại (xử lý song song Requirement Engineering và giai đoạn UI/UX Design):**
| # | Gap | Chủ xử lý đề xuất [AI] |
|---|---|---|
| U-1 | Splash: chưa có bố cục, hiệu ứng, thời gian, điều hướng | RE + UI/UX |
| U-2 | Onboarding: chỉ video; thiếu văn bản, nút, luồng xin quyền, bản dịch | RE + UI/UX |
| U-3 | Chế độ Trong nhà: chỉ có công tắc; chưa có màn ghi nhận; công tắc không có trên màn chọn hoạt động | RE |
| U-4 | Luồng đi bộ và đạp xe: các màn đang chạy/hoàn thành/lịch sử/tiến độ/kỷ lục đều theo chạy bộ | RE + UI/UX |
| U-5 | Hai màn trước khi chạy (chọn hoạt động; chuẩn bị chạy) chưa rõ thứ tự luồng | RE |
| U-6 | Streak không có màn | RE |
| U-7 | Quảng cáo: không có vị trí; Free sau trial không có màn trạng thái | Ads spec + RE |
| U-8 | Màn Premium chỉ liệt kê 3 quyền lợi | UI/UX |
| U-9 | Quản trị viên: không có màn | RE + UI/UX |
| U-10 | Báo cáo, chặn, quản lý nội dung cộng đồng (menu ⋮ chưa có nội dung) | RE + UI/UX |
| U-11 | Xóa tài khoản/dữ liệu và màn Quyền riêng tư | RE |
| U-12 | Kiểm tra bố cục cho 9 ngôn ngữ; chưa có thiết kế iOS | UI/UX; iOS: Later |
| U-13 | Trạng thái khóa Premium trên màn thống kê | UI/UX |
| **U-14** | **Giao diện: chưa có Dark Mode, chưa có màn chọn 3 chế độ** | UI/UX (Design System) |
| **U-15** | **Cân nặng: chưa có màn ghi nhận, lịch sử, biểu đồ** | RE + UI/UX |
| **U-16** | **Tab "Dinh dưỡng" còn trong thiết kế Tiến độ, cần ẩn/bỏ** | UI/UX |
| **U-17** | **Hai thiết kế Tiến độ khác nhau**: tab Bước chân/Chạy bộ (`sc_tien_do_*`) và tab Vận động/Dinh dưỡng/Cân nặng (nền ảnh mục tiêu tuần) | UI/UX + RE |
| **U-18** | **Màn Thông tin cá nhân** (đã duyệt [R5]) chưa có, nhưng calo và quãng đường từ bước đang cần | UI/UX; trường dữ liệu: RE |
| **U-19** | **Home tối thiểu và Cài đặt rút gọn cho GĐ1** đã duyệt [R5] nhưng chưa có thiết kế | UI/UX |
| **U-20** | Các màn vẫn mang tên minh họa "STRIDE" | UI/UX, trước phát hành |
| **U-21** | **Màn chi tiết hoạt động** (xem tuyến đường/chỉ số, sửa, xóa; xác nhận xóa) chưa có thiết kế [R5] | UI/UX + RE |
| **U-22** | **Cài đặt và Hồ sơ cần tách theo giai đoạn** [R6]; `sc_ho_so_cat_dat` trộn mục GĐ1/2/3/5/6 | UI/UX |
| **U-23** | **Trợ giúp, Điều khoản, Chính sách quyền riêng tư**: chỉ xuất hiện trong nền ảnh `sc_setting_rate_app`, chưa có màn [R6] | UI/UX + Pháp lý |

### 8.10 Mâu thuẫn còn lại giữa thiết kế và quyết định
| # | Nội dung | Trạng thái |
|---|---|---|
| X-1, X-2, X-3, X-7 | Ngôn ngữ, dinh dưỡng/cân nặng, giao diện, tên | **Giải quyết bằng R4** (thiết kế cần điều chỉnh theo U-14, U-16, U-20) |
| X-4 | "4/5 buổi tập" hiển thị 76% (4/5 là 80%); "buổi tập" lẫn với "ngày vận động"; ngày vận động tính khi đạt 5.000 bước | **Deferred to RE** (RE-2) |
| X-5 | Nhãn "Miễn phí 0đ/1 tháng" (trial) trùng chữ với bản Free có Ads | **Deferred to RE** (RE-1) |
| X-6 | "Thời gian di chuyển" khác "Tổng thời gian" | **Deferred to RE** (RE-2) |
| X-8 | Quãng đường và calo ngày tính từ bước chân | **Deferred to RE** (RE-4) |

---

## 9. Stakeholders
| Stakeholder | Vai trò | Trạng thái |
|---|---|---|
| **Product Owner (Human)** | Quyết định cuối cùng | Decided |
| Người dùng cuối | Chạy bộ, đi bộ, đạp xe, đếm bước, theo dõi cân nặng | Approved Assumption |
| Quản trị viên nội dung | Công cụ quản trị tối thiểu | Decided vai trò; nhân sự: chưa có |
| Đội UI/UX | Cập nhật thiết kế, Design System | Approved Assumption |
| Đội phát triển, QA, kiến trúc | Triển khai theo giai đoạn; Architecture | Approved Assumption |
| Pháp lý, bảo mật, quyền riêng tư | Xác minh pháp lý; ràng buộc thiết kế | Cần có; **chưa chỉ định** |
| Marketing, hỗ trợ khách hàng | Tăng trưởng, góp ý | Approved Assumption |

## 10. Success Metrics
**North Star [Decided R2]:** *Số buổi luyện tập hoàn thành trên mỗi người dùng hoạt động mỗi tuần.*
- Ngưỡng: Deferred to Later (chưa có căn cứ).
- Định nghĩa "buổi hoàn thành", "người dùng hoạt động", mục tiêu ngày/tuần/tháng, Streak, múi giờ, thời điểm chuyển ngày, tổng hợp dữ liệu: Deferred to RE (OQ-17).

**Yêu cầu đo lường xuyên suốt [R5]:** sản phẩm phải đo được các chỉ số đã thống nhất, theo nguyên tắc thu thập dữ liệu tối thiểu và quyền riêng tư; **không đặt KPI khi chưa có căn cứ; chưa chọn công nghệ Analytics** (RE-21).

Chỉ số hỗ trợ [AI] (chưa ngưỡng, chưa duyệt): Activation, Retention D1/D7/D30, % duy trì Streak, % đạt mục tiêu tuần, tỷ lệ buổi lỗi GPS, crash-free, hao pin, % buổi chia sẻ, báo cáo vi phạm và thời gian xử lý, chuyển đổi sau trial, churn gói, yêu cầu xóa dữ liệu, tỷ lệ dùng từng ngôn ngữ/giao diện.

## 11. Assumptions, Constraints, Risks

### 11.1 Ràng buộc
| ID | Ràng buộc | Nguồn |
|---|---|---|
| C-1 | Giai đoạn Business Context: không code, không chọn công nghệ, không thiết kế CSDL/API, chưa PRD, chưa commit/push. *(Lịch sử: PRD đã được tạo ở Requirement Engineering; không code, không công nghệ, không CSDL/API vẫn áp dụng đến bước hiện tại.)* | [R3][R4] |
| C-2 | Calo chỉ là ước tính. | [PROVIDED] |
| C-3 | Dữ liệu: thu thập tối thiểu; xin quyền rõ ràng; bảo vệ dữ liệu GPS và sức khỏe (**gồm cân nặng**); hỗ trợ xóa tài khoản/dữ liệu; ẩn điểm đầu/cuối. | [R2][R4] |
| C-4 | Không tuyên bố tuân thủ pháp lý khi chưa xác minh; xác minh đầy đủ trước phát hành. | [R2][R3] |
| C-5 | Ràng buộc quyền riêng tư, GPS, dữ liệu sức khỏe, pháp lý ảnh hưởng thiết kế phải xem xét **ngay tại Requirement Engineering và Architecture**. | [R3][R4] |
| C-6 | Android trước; iOS roadmap. | [R2] |
| C-7 | Giá thực tế theo thị trường; tham chiếu năm 327.600đ. | [R2] |
| C-8 | Phát hành công khai chỉ sau GĐ6 và Release Quality Gate. | [R3][R4] |
| C-9 | Không tự chuyển sang Requirement Engineering; chờ Product Owner. *(Đã thỏa: Product Owner phê duyệt ngày 2026-12-11; Requirement Engineering đã bắt đầu.)* | [R3][R4] |
| C-10 | Không đổi tên thư mục và repository hiện tại; tên dự án tạm thời "Sport Running". | [R4] |
| C-11 | Không mở rộng phạm vi ngoài quyết định đã chốt; dinh dưỡng thuộc Future Roadmap. | [R4] |
| C-12 | Hoạt động mặc định riêng tư; người dùng chủ động chia sẻ; không bắt buộc đăng nhập để ghi nhận hoạt động cá nhân; thu thập dữ liệu đo lường tối thiểu; không tuyên bố tuân thủ pháp lý khi chưa xác minh (C-4). | [R5][R6] |

### 11.2 Giả thuyết được chấp nhận, **chưa kiểm chứng** (Approved Assumption)
| ID | Giả thuyết | Cách kiểm chứng đề xuất [AI] |
|---|---|---|
| H-1 | Vấn đề kinh doanh (mục 3) đúng | Phỏng vấn/khảo sát |
| H-2 | Ba persona đại diện đúng | Khảo sát, dữ liệu build nội bộ |
| H-3 | Pain point đúng, nhất là lo ngại lộ vị trí | Phỏng vấn, thử nghiệm |
| H-4 | Value Proposition thu hút | Kiểm thử thông điệp/onboarding |
| H-5 | Trial 1 tháng rồi về Free có Ads cho chuyển đổi chấp nhận được | Dữ liệu thử nghiệm (GĐ5) |
| H-6 | Có chỗ đứng khác biệt so với đối thủ | Phân tích cạnh tranh |
| H-7 | Có nhu cầu thực sự ở 9 ngôn ngữ/thị trường toàn cầu (**mới, R4**) | Dữ liệu thị trường, thử nghiệm |

Lịch kiểm chứng chính thức do Product Owner quyết định (**Pending, không chặn**).

### 11.3 Rủi ro
R-1 phạm vi lớn dù chia giai đoạn; R-2 pháp lý toàn cầu cho dữ liệu GPS/sức khỏe/cân nặng và mạng xã hội công khai chưa được đánh giá; R-3 cộng đồng cần kiểm duyệt, chưa có nhân sự/quy trình, nay trong 9 ngôn ngữ; R-4 quảng cáo giảm trải nghiệm, kịch bản chưa có; R-5 độ chính xác calo/bước/GPS; R-6 chuyển trial→Free gây phản ứng; R-7 thiết kế chưa khớp quyết định (U-1…U-23); R-8 giả thuyết H-1…H-7 chưa kiểm chứng; **R-9 (mới) chi phí và chất lượng bản địa hóa 9 ngôn ngữ, bố cục khác nhau theo ngôn ngữ; R-10 (mới) Dark Mode và Light Mode nhân đôi công việc thiết kế/kiểm thử UI ngay từ GĐ1; R-11 (mới) cân nặng là dữ liệu sức khỏe, tăng nghĩa vụ riêng tư; R-12 (mới V1.2) thiếu dữ liệu từ GĐ1 sẽ không thể phục vụ phân tích nâng cao và xuất GPX ở GĐ5 hoặc phải ghi lại.**

---

## 12. Tổng hợp vấn đề Deferred

> Người chịu trách nhiệm là **đề xuất theo vai trò [AI]**, chưa được Product Owner chỉ định; tên người cụ thể chưa có. "PO" = Product Owner. "BA/RE" = người làm Requirement Engineering.

### 12.1 Deferred to RE
| ID | Vấn đề | Người chịu trách nhiệm (đề xuất) | Điều kiện / thời điểm xử lý |
|---|---|---|---|
| RE-1 | Cơ chế trial 1 tháng và gia hạn; nhãn "Miễn phí" nhập nhằng | BA/RE; PO duyệt | Trước đặc tả GĐ5; có thể làm sớm hơn |
| RE-2 | Định nghĩa buổi hoàn thành, người dùng hoạt động, mục tiêu ngày/tuần/tháng, múi giờ, chuyển ngày, tổng hợp; thuật ngữ "buổi tập" vs "ngày vận động"; hai loại thời gian (OQ-17) | BA/RE; PO duyệt | Trước khi đóng RE GĐ1 (ảnh hưởng Streak GĐ2) |
| RE-3 | Quy tắc Streak | BA/RE | Sau RE-2; trước RE GĐ2 |
| RE-4 | Calo cho từng hoạt động (gồm đi bộ), calo ngày từ bước chân, calo Trong nhà, dữ liệu cá nhân cần cho ước tính | BA/RE | RE GĐ1–GĐ2 |
| RE-5 | Ranh giới thống kê cơ bản/nâng cao và Free/Premium (gồm cân nặng) | PO quyết; BA/RE chi tiết | Trước RE GĐ5 |
| RE-6 | Hợp nhất dữ liệu cục bộ khi đăng nhập | BA/RE | RE GĐ3 |
| RE-7 | Phương pháp ghi nhận Trong nhà (không GPS) | BA/RE | RE GĐ1 |
| RE-8 | Công cụ quản trị: quyền, quy trình, giao diện, nhân sự (OQ-18) | BA/RE; PO chỉ định người vận hành | RE GĐ4 |
| RE-9 | Ràng buộc quyền riêng tư, GPS, sức khỏe, pháp lý ảnh hưởng thiết kế: loại dữ liệu, thời gian lưu, quy trình xóa, đồng ý; **yêu cầu quyền riêng tư và dữ liệu xác định từ GĐ1, cập nhật khi triển khai tài khoản, đồng bộ, cộng đồng, thanh toán; nội dung Trợ giúp/Điều khoản/Chính sách [R6]** | BA/RE + kiến trúc sư; Pháp lý tham vấn | **Ngay từ đầu RE và Architecture** |
| RE-10 | Khử trùng lặp nguồn dữ liệu | BA/RE | RE GĐ2 |
| RE-11 | UI Gap U-1…U-23 (mục 8.9) | UI/UX lead + BA/RE | Song song RE theo giai đoạn |
| RE-12 | Theo dõi cân nặng: nguồn nhập (thủ công/nền tảng sức khỏe), lịch sử, biểu đồ, mục tiêu cân nặng nếu có, quan hệ với cân nặng trong hồ sơ, riêng tư | BA/RE | RE GĐ2 |
| RE-13 | 9 ngôn ngữ: biến thể Bồ Đào Nha/Trung, thời điểm hoàn tất bản dịch, định dạng ngày/số, kiểm duyệt đa ngôn ngữ, văn bản onboarding | BA/RE + UI/UX | RE GĐ1 |
| RE-14 | Giao diện Light/Dark/System: hành vi chuyển đổi, Design System | UI/UX + kiến trúc sư | UI/UX Design và Architecture, trước build GĐ1 |
| RE-15 | Đặc tả Splash và Onboarding (bố cục, hiệu ứng, thời gian, điều hướng, văn bản, nút, thời điểm xin quyền). **Đã chốt [R5]: dùng `img_logo.png` và 3 video đã cung cấp làm tài nguyên thiết kế**; phần còn lại vẫn mở | BA/RE + UI/UX | RE GĐ1 |
| RE-16 | **Home tối thiểu và Cài đặt rút gọn GĐ1: đã duyệt [R5]**; còn lại: thiết kế màn (U-19, U-22) và luồng chi tiết ở FR | UI/UX; BA/RE | Trước build nội bộ GĐ1 |
| RE-17 | Đối tượng người dùng chi tiết (độ tuổi, quốc gia ưu tiên, trình độ) | BA/RE | RE GĐ1 |
| RE-18 | Mục tiêu của một buổi tập (quãng đường, thời gian, calo, nâng cao) và phân biệt với mục tiêu ngày/tuần/tháng [R6] | BA/RE | FR GĐ2 |
| RE-19 | Ảnh hưởng của sửa/xóa hoạt động đến thống kê, Streak, cộng đồng [R5] | BA/RE | FR và Business Rules |
| RE-20 | Thông tin cá nhân: trường dữ liệu, xử lý khi thiếu thông tin, quan hệ với cân nặng ở theo dõi cân nặng [R5] | BA/RE | FR GĐ1 |
| RE-21 | Yêu cầu dữ liệu liên tục từ GĐ1 cho phân tích nâng cao/xuất GPX; yêu cầu đo lường xuyên suốt (sự kiện, đồng ý, thời gian lưu) [R5] | BA/RE + kiến trúc sư | FR/NFR |

### 12.2 Deferred to Later
| ID | Vấn đề | Người chịu trách nhiệm (đề xuất) | Điều kiện xử lý |
|---|---|---|---|
| L-1 | iOS và nền tảng sức khỏe iOS | PO | Khi roadmap iOS được kích hoạt |
| L-2 | Ngưỡng mục tiêu North Star và chỉ số hỗ trợ | PO + dữ liệu | Khi có căn cứ đánh giá (sau build kiểm thử) |
| L-3 | Tiêu chí Release Quality Gate | PO + QA | Trước GĐ6 |
| L-4 | Xác minh đầy đủ nghĩa vụ pháp lý; **hoàn thiện Privacy Policy và Terms of Service** [R6]; không tuyên bố tuân thủ khi chưa xác minh | Pháp lý (**chưa chỉ định; PO phải chỉ định**) | **Bắt buộc trước phát hành** |
| L-5 | Spec kịch bản quảng cáo | PO | Trước đặc tả GĐ5 |
| L-6 | Tên thương mại | PO | Trước phát hành |
| L-7 | Theo dõi dinh dưỡng (Future Roadmap) | PO | Khi có quyết định roadmap |
| L-8 | Chia sẻ sang mạng xã hội hoặc ứng dụng bên ngoài (Future Roadmap) [R6] | PO | Khi có quyết định roadmap; cần đánh giá riêng tư vị trí |

### 12.3 Pending (không chặn)
| ID | Vấn đề | Người quyết định |
|---|---|---|
| PND-1 | Lịch và phương pháp kiểm chứng giả thuyết H-1…H-7 | PO |

---

## 13. Lịch sử quyết định
| Vòng | Nội dung chính |
|---|---|
| Brief | Chạy bộ, đạp xe, xe máy; GPS, thống kê, lịch sử, chia sẻ, nhắc nhở, Streak; có UI/UX. |
| R1 | Ads + IAP 3 gói; toàn cầu; phạm vi = toàn bộ UI + splash + onboarding; bỏ xe máy; dữ liệu sức khỏe từ nền tảng điện thoại; chấp nhận đề xuất AI cho nhiều OQ. |
| R2 | Sau trial → Free có Ads; Premium không Ads; giá tham chiếu 327.600đ; Android trước; **EN+VI**, km/mi, kg/lb; chạy bộ + đi bộ + đạp xe; đếm bước riêng; quyền lợi Free/Premium; quản trị viên; nguyên tắc dữ liệu/pháp lý; PO; North Star; 6 giai đoạn. |
| R3 | Approved Assumption cho Problem/Goal/Persona/Pain Points/Value Proposition; duyệt 6 giai đoạn, build nội bộ, phát hành sau GĐ6 + Release Quality Gate; đi bộ có calo; Trong nhà không GPS; cm và ft/in; hai mục tiêu riêng; OQ-17, OQ-18 sang RE; ràng buộc pháp lý tại RE và Architecture. |
| **R4** | **9 ngôn ngữ + theo thiết bị (thay thế EN+VI của R2)**; **cân nặng trong phạm vi, GĐ2**; **dinh dưỡng ngoài phạm vi, Future Roadmap**; **Light/Dark/System, GĐ1**; Splash dùng `img_logo.png` (không coi là đã thiết kế); tên tạm Sport Running, STRIDE chỉ minh họa, tên thương mại quyết định sau; giữ nguyên các quyết định còn lại. |

| **R5** | **Human Review PRD V0.1 (HR-1…HR-10):** chấp nhận 22+2 module; M19, M20 ở GĐ5 và yêu cầu dữ liệu từ giai đoạn đầu; Home tối thiểu, Cài đặt rút gọn, thông tin cá nhân GĐ1; không bắt buộc đăng nhập; build nội bộ GĐ1–4 mở tính năng, chưa Ads/IAP; mặc định riêng tư; 3 video onboarding làm tài nguyên thiết kế; chi tiết hoạt động, sửa/xóa; đo lường xuyên suốt; ưu tiên P0/P1/P2 sơ bộ. |
| **R6** | **Chốt PRD-04** (tách Cài đặt GĐ1 / Hồ sơ GĐ3 / cộng đồng GĐ4 / Premium GĐ5; không hiển thị chức năng chưa triển khai); **PRD-07** (GĐ1 luyện tập tự do; mục tiêu buổi làm rõ ở FR GĐ2); **PRD-08** (phạm vi cộng đồng trong ứng dụng; chia sẻ ngoài vào Future Roadmap); **PRD-09** (kênh góp ý ngoài ứng dụng cho build nội bộ; M21 ở GĐ6); **PRD-11** (Trợ giúp/Điều khoản/Chính sách trong phạm vi; Privacy Policy, ToS và xác minh pháp lý trước phát hành); cho phép đồng bộ baseline V1.2. |

Chi tiết từng câu hỏi: `open-questions.md`.

---

## 14. Thay đổi V1.2 (đồng bộ quyết định Human R5, R6)

> **Lịch sử:** V1.1 giữ nguyên ở Git commit `8dc7f88` (không viết lại lịch sử Git). V1.2 chưa được commit. Mọi thay đổi dưới đây đến từ quyết định Human; **không có thay đổi nào do AI tự thêm**.

### 14.1 Các đề xuất BCP trong PRD V0.2
| BCP | Nội dung | Xem xét | Kết quả | Nơi cập nhật | Nguồn |
|---|---|---|---|---|---|
| BCP-1 | Chi tiết hoạt động, sửa tên/ghi chú, xóa (GĐ1) | Nằm trong quyết định xác nhận | **Áp dụng** | 1 (#18), 8.1, 8.3, U-21, RE-19 | R5 (HR-8), R6 |
| BCP-2 | Home tối thiểu, Cài đặt rút gọn, Thông tin cá nhân: [AI] → Decided | Nằm trong quyết định | **Áp dụng** | 1 (#19), 8.3, 8.5, U-18, U-19, RE-16, RE-20 | R5 (HR-3, HR-4), R6 |
| BCP-3 | Phân tích nâng cao, xuất GPX ở GĐ5; dữ liệu từ giai đoạn đầu | Nằm trong quyết định | **Áp dụng** | 8.3, R-12, RE-21 | R5 (HR-2), R6 |
| BCP-4 | Đo lường xuyên suốt | Nằm trong quyết định | **Áp dụng** | 1 (#21), 10, RE-21 | R5 (HR-9), R6 |
| BCP-5 | Mặc định riêng tư GĐ1, chia sẻ công khai GĐ4 | Nằm trong quyết định | **Áp dụng** | 1 (#20), 8.3, C-12 | R5 (HR-6), R6 |
| BCP-6 | Build nội bộ GĐ1–4 mở tính năng, chưa Ads/IAP | Nằm trong quyết định | **Áp dụng** | 8.2 | R5 (HR-5), R6 |
| BCP-7 | Giữ 3 video onboarding làm tài nguyên | Nằm trong quyết định; chỉ ghi phần tài nguyên, nội dung/nút/điều hướng vẫn ở RE-15 | **Áp dụng phần tài nguyên** | RE-15 | R5 (HR-7), R6 |

Không BCP nào vượt ngoài quyết định đã xác nhận.

### 14.2 Quyết định R6 bổ sung (ngoài BCP)
| ID | Thay đổi | Nơi cập nhật |
|---|---|---|
| PRD-04 | Tách Cài đặt (GĐ1) và Hồ sơ (GĐ3/4/5); không hiển thị chức năng chưa triển khai | 8.2, 8.3, 8.5, U-22 |
| PRD-07 | GĐ1 luyện tập tự do; mục tiêu buổi ở FR GĐ2 | 8.3, RE-18 |
| PRD-08 | Phạm vi cộng đồng trong ứng dụng; chia sẻ ngoài vào Future Roadmap | 1 (#10), 8.1, 8.3, L-8 |
| PRD-09 | Góp ý ngoài ứng dụng cho build nội bộ; M21 ở GĐ6 | 8.2, 8.3 |
| PRD-11 | Trợ giúp/Điều khoản/Chính sách trong phạm vi; yêu cầu quyền riêng tư từ GĐ1 | 1 (#22), 8.3, U-23, RE-9, L-4 |

### 14.3 Không thay đổi (giữ nguyên)
Mọi quyết định R1–R4; giả thuyết **H-1…H-7 vẫn chưa kiểm chứng**; rủi ro R-1…R-11; điều kiện chuyển tiếp (RE-9 ngay từ đầu RE, PO chỉ định người phụ trách pháp lý L-4, PND-1, L-3, L-5, L-6); UI Gap còn lại; RE-1…RE-14, RE-17; L-1…L-3, L-5…L-7.

## 15. Thay đổi V1.3 (đồng bộ quyết định Human R7)

> V1.1 giữ ở Git `8dc7f88`; V1.2, V1.3 chưa commit. Chỉ ghi quyết định Human R7; không mở rộng phạm vi, mô hình kinh doanh, 9 ngôn ngữ, roadmap. H-1…H-7 vẫn là giả định chưa kiểm chứng.

| RE | Thay đổi | Trạng thái |
|---|---|---|
| RE-7 (Trong nhà) | Không GPS; ước tính từ cảm biến nếu phù hợp, không đủ dữ liệu thì chỉ ghi thời gian; không tạo dữ liệu giả. Loại cảm biến và độ tin cậy còn mở | Một phần Decided [R7] |
| RE-4 / RE-20 (calo, thông tin cá nhân) | Thiếu thông tin cá nhân: hiển thị '--' và nhắc bổ sung; công thức còn mở | Một phần Decided [R7] |
| RE-12 (cân nặng) | Một nguồn dữ liệu thống nhất giữa hồ sơ và theo dõi | Decided [R7] |
| RE-13 (ngôn ngữ) | Dự phòng English; Portuguese Brazil; Chinese Simplified; văn bản trong video còn mở | Một phần Decided [R7] |
| RE-14 (giao diện) | Mặc định theo hệ thống | Decided [R7] |
| RE-19 (xóa hoạt động) | Có xác nhận; cập nhật thống kê, mục tiêu, Streak; xử lý bài đăng; quy tắc chi tiết ở Business Rules | Nguyên tắc Decided [R7] |
| RE-21 (đo lường) | Dữ liệu tối thiểu; không GPS thô và dữ liệu sức khỏe vào analytics thông thường; danh mục sự kiện, đồng ý còn mở | Một phần [R7] |
| RE-15 (quyền) | Xin quyền theo ngữ cảnh chức năng | Decided [R7] |
