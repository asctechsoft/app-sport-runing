# Business Context – Sport Running

| Mục | Giá trị |
|---|---|
| Giai đoạn | Business Context – **HOÀN THÀNH** (baseline V1.1); Product Owner đã phê duyệt Quality Gate ngày 2026-12-11; sẵn sàng chuyển sang Requirement Engineering |
| Phiên bản | **V1.1** (kế thừa v0.1 → v0.2 → v0.3 → V1.0; lịch sử ở mục 13) |
| Tác giả | AI (vai trò Senior BA) |
| Product Owner / người quyết định cuối | Human |
| Tài liệu liên quan | `open-questions.md` V1.1, `business-context-gate.md` V1.1 (kèm danh sách bàn giao sang Requirement Engineering), `docs/design/` |
| Kết quả Quality Gate | **PASS WITH CONDITIONS – đã được Product Owner phê duyệt**; không còn vấn đề chặn toàn bộ Requirement Engineering; các điều kiện còn tồn tại nằm ở mục 12 và `business-context-gate.md` |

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
| 10 | Chia sẻ và cộng đồng; báo cáo, chặn, quản lý nội dung, quyền riêng tư. | Decided | [PROVIDED][R2] |
| 11 | Công cụ quản trị tối thiểu (quản lý báo cáo vi phạm, kiểm duyệt bài/bình luận, gỡ nội dung, quản lý người dùng vi phạm). | Decided hướng; chi tiết: Deferred to RE | [R3] |
| 12 | Đăng nhập tùy chọn (Google), sao lưu/đồng bộ. | Decided | [R1][UI] |
| 13 | Nguồn dữ liệu: cảm biến điện thoại, nền tảng sức khỏe của điện thoại; khử trùng lặp. | Decided | [R1] |
| 14 | Quảng cáo (bản Free) + Premium IAP. | Decided | [R1][R2] |
| 15 | **9 ngôn ngữ** theo thiết kế + tùy chọn theo hệ thống thiết bị (thay thế quyết định EN+VI của R2). | Decided; bản dịch/phạm vi: Deferred to RE | [R4] |
| 16 | **Giao diện Light, Dark, System Default.** | Decided (GĐ1); Design System: Deferred to RE | [R4] |
| 17 | Đơn vị: km/mi, kg/lb, cm và ft/in. | Decided | [R2][R3] |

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

**In Scope (chính thức):** toàn bộ chức năng ở mục 8.3, gồm các bổ sung của R4: theo dõi cân nặng (GĐ2), 9 ngôn ngữ + theo thiết bị, giao diện Light/Dark/System (GĐ1), Splash dùng `img_logo.png`.

**Out of Scope (phiên bản hiện tại):**
- Xe máy.
- Theo dõi dinh dưỡng.
- Mọi chức năng chưa được Human thống nhất.

**Future Roadmap:**
- Theo dõi dinh dưỡng [R4].
- iOS và nền tảng sức khỏe iOS [R2].

### 8.2 Nguyên tắc phát triển [Decided]
- 6 giai đoạn: **1 Core Tracking → 2 Fitness & Health → 3 Account & Cloud → 4 Community → 5 Monetization → 6 Release.**
- Mỗi giai đoạn có bản build kiểm thử nội bộ.
- Phát hành công khai chỉ sau giai đoạn 6 **và** đạt Release Quality Gate (tiêu chí: Deferred to Later).

### 8.3 Ánh xạ chức năng theo giai đoạn
> Ánh xạ mức sơ bộ do Human duyệt [R3], cập nhật theo R4. Mục có nhãn [AI] là đề xuất **chưa được duyệt**.

| GĐ | Chức năng trong phạm vi |
|---|---|
| **1 Core Tracking** | Chọn hoạt động (đi bộ/chạy bộ/đạp xe); chế độ Ngoài trời/Trong nhà; đếm ngược, tạm dừng/tiếp tục/kết thúc, khóa màn hình; bản đồ và thống kê buổi (quãng đường, thời gian, pace, calo ước tính); lưu hoạt động (tên, cảm nhận, ghi chú, ảnh, quyền riêng tư); lịch sử; xin quyền (vị trí, hoạt động thể chất, thông báo); đơn vị đo; **9 ngôn ngữ + theo thiết bị**; **giao diện Light/Dark/System**; Splash (tài nguyên `img_logo.png`); onboarding; **Home tối thiểu [AI]** (mục 8.5); **Thông tin cá nhân (chiều cao, cân nặng) [AI]** vì calo cần dữ liệu này |
| **2 Fitness & Health** | Đếm bước hằng ngày; Home đầy đủ; quãng đường/thời gian vận động hôm nay; hoạt động trong tuần; Tiến độ (tuần/tháng/năm); kỷ lục cá nhân; mục tiêu (bước/ngày, số ngày vận động, số buổi luyện tập); Streak; nhắc nhở; nguồn dữ liệu (nền tảng sức khỏe, thiết bị); **theo dõi cân nặng (ghi nhận, lịch sử, biểu đồ)** |
| **3 Account & Cloud** | Đăng nhập Google; Hồ sơ tài khoản; sao lưu/đồng bộ; xóa tài khoản và dữ liệu |
| **4 Community** | Chia sẻ buổi tập (chọn buổi, quyền riêng tư, ẩn điểm đầu/cuối); feed Khám phá/Đang theo dõi; theo dõi, like, bình luận; hồ sơ người chạy; báo cáo, chặn, quản lý nội dung; công cụ quản trị tối thiểu |
| **5 Monetization** | Quảng cáo (theo spec riêng); Premium: gói Miễn phí 1 tháng, tháng 39.000đ, năm giảm 30%; khôi phục giao dịch; khóa tính năng Premium |
| **6 Release** | Góp ý và hỗ trợ; đánh giá ứng dụng; xác minh pháp lý; chốt tên thương mại; Release Quality Gate; bản phát hành công khai |

### 8.4 Free và Premium [Decided R2]
| Free (có quảng cáo) | Premium (không quảng cáo) |
|---|---|
| Ghi nhận hoạt động đầy đủ, lịch sử, thống kê cơ bản, cộng đồng, mục tiêu, Streak, nhắc nhở | Không quảng cáo; phân tích pace chi tiết; so sánh buổi luyện tập; xu hướng dài hạn; báo cáo nâng cao; xuất GPX |

Theo dõi cân nặng thuộc Free hay Premium chưa được quyết (Deferred to RE, cùng ranh giới cơ bản/nâng cao).

### 8.5 Đề xuất Home tối thiểu cho giai đoạn 1 — **[AI] CHƯA ĐƯỢC DUYỆT**
**Mục đích:** để bản build nội bộ đầu tiên cho phép người dùng bắt đầu một hoạt động.

**Căn cứ:** thiết kế Home hiện có (`sc_trang_chu_not_data`, `sc_trang_chu_exist_data`) thuộc GĐ2 vì chứa đếm bước, hoạt động tuần, chuông nhắc nhở.

| Thành phần | Đề xuất cho GĐ1 | Lý do |
|---|---|---|
| Tiêu đề "Hôm nay" và ngày | Giữ | Có trong thiết kế |
| Thẻ "Sẵn sàng chạy bộ? – Bắt đầu chạy" | Giữ; dẫn tới màn chọn hoạt động | Cho phép bắt đầu hoạt động |
| "Buổi chạy gần nhất" (kèm trạng thái rỗng "Chưa có buổi chạy nào") | Giữ | Có trong thiết kế; dữ liệu từ GĐ1 |
| Thẻ bước chân, hoạt động trong tuần | **Ẩn** | GĐ2 |
| Chuông thông báo | **Ẩn** | Nhắc nhở thuộc GĐ2 |
| Thanh điều hướng | Trang chủ, **Chạy**, Lịch sử, **Cài đặt** (đơn vị, ngôn ngữ, quyền, giao diện); tab **Tiến độ ẩn** đến GĐ2 | Hồ sơ đầy đủ (đăng nhập, Premium) thuộc GĐ3/GĐ5 |

**Phương án thay thế [AI]:** không có Home ở GĐ1; ứng dụng mở thẳng vào màn Chạy. Đề xuất chính là phương án Home tối thiểu ở trên.

**Trạng thái:** không có thiết kế nào cho Home tối thiểu và màn Cài đặt rút gọn (U-19). Chờ Product Owner duyệt hoặc chuyển RE quyết định.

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
| **U-18** | **Màn Thông tin cá nhân** (chiều cao, cân nặng) chưa có, nhưng calo và quãng đường từ bước đang cần | RE + UI/UX |
| **U-19** | **Home tối thiểu và Cài đặt rút gọn cho GĐ1** chưa có | PO duyệt đề xuất 8.5 |
| **U-20** | Các màn vẫn mang tên minh họa "STRIDE" | UI/UX, trước phát hành |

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

Chỉ số hỗ trợ [AI] (chưa ngưỡng, chưa duyệt): Activation, Retention D1/D7/D30, % duy trì Streak, % đạt mục tiêu tuần, tỷ lệ buổi lỗi GPS, crash-free, hao pin, % buổi chia sẻ, báo cáo vi phạm và thời gian xử lý, chuyển đổi sau trial, churn gói, yêu cầu xóa dữ liệu, tỷ lệ dùng từng ngôn ngữ/giao diện.

## 11. Assumptions, Constraints, Risks

### 11.1 Ràng buộc
| ID | Ràng buộc | Nguồn |
|---|---|---|
| C-1 | Giai đoạn này: không code, không chọn công nghệ, không thiết kế CSDL/API, chưa PRD, chưa commit/push. | [R3][R4] |
| C-2 | Calo chỉ là ước tính. | [PROVIDED] |
| C-3 | Dữ liệu: thu thập tối thiểu; xin quyền rõ ràng; bảo vệ dữ liệu GPS và sức khỏe (**gồm cân nặng**); hỗ trợ xóa tài khoản/dữ liệu; ẩn điểm đầu/cuối. | [R2][R4] |
| C-4 | Không tuyên bố tuân thủ pháp lý khi chưa xác minh; xác minh đầy đủ trước phát hành. | [R2][R3] |
| C-5 | Ràng buộc quyền riêng tư, GPS, dữ liệu sức khỏe, pháp lý ảnh hưởng thiết kế phải xem xét **ngay tại Requirement Engineering và Architecture**. | [R3][R4] |
| C-6 | Android trước; iOS roadmap. | [R2] |
| C-7 | Giá thực tế theo thị trường; tham chiếu năm 327.600đ. | [R2] |
| C-8 | Phát hành công khai chỉ sau GĐ6 và Release Quality Gate. | [R3][R4] |
| C-9 | Không tự chuyển sang Requirement Engineering; chờ Product Owner. | [R3][R4] |
| C-10 | Không đổi tên thư mục và repository hiện tại; tên dự án tạm thời "Sport Running". | [R4] |
| C-11 | Không mở rộng phạm vi ngoài quyết định đã chốt; dinh dưỡng thuộc Future Roadmap. | [R4] |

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
R-1 phạm vi lớn dù chia giai đoạn; R-2 pháp lý toàn cầu cho dữ liệu GPS/sức khỏe/cân nặng và mạng xã hội công khai chưa được đánh giá; R-3 cộng đồng cần kiểm duyệt, chưa có nhân sự/quy trình, nay trong 9 ngôn ngữ; R-4 quảng cáo giảm trải nghiệm, kịch bản chưa có; R-5 độ chính xác calo/bước/GPS; R-6 chuyển trial→Free gây phản ứng; R-7 thiết kế chưa khớp quyết định (U-1…U-20); R-8 giả thuyết H-1…H-7 chưa kiểm chứng; **R-9 (mới) chi phí và chất lượng bản địa hóa 9 ngôn ngữ, bố cục khác nhau theo ngôn ngữ; R-10 (mới) Dark Mode và Light Mode nhân đôi công việc thiết kế/kiểm thử UI ngay từ GĐ1; R-11 (mới) cân nặng là dữ liệu sức khỏe, tăng nghĩa vụ riêng tư.**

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
| RE-9 | Ràng buộc quyền riêng tư, GPS, sức khỏe, pháp lý ảnh hưởng thiết kế: loại dữ liệu, thời gian lưu, quy trình xóa, đồng ý | BA/RE + kiến trúc sư; Pháp lý tham vấn | **Ngay từ đầu RE và Architecture** |
| RE-10 | Khử trùng lặp nguồn dữ liệu | BA/RE | RE GĐ2 |
| RE-11 | UI Gap U-1…U-20 (mục 8.9) | UI/UX lead + BA/RE | Song song RE theo giai đoạn |
| RE-12 | Theo dõi cân nặng: nguồn nhập (thủ công/nền tảng sức khỏe), lịch sử, biểu đồ, mục tiêu cân nặng nếu có, quan hệ với cân nặng trong hồ sơ, riêng tư | BA/RE | RE GĐ2 |
| RE-13 | 9 ngôn ngữ: biến thể Bồ Đào Nha/Trung, thời điểm hoàn tất bản dịch, định dạng ngày/số, kiểm duyệt đa ngôn ngữ, văn bản onboarding | BA/RE + UI/UX | RE GĐ1 |
| RE-14 | Giao diện Light/Dark/System: hành vi chuyển đổi, Design System | UI/UX + kiến trúc sư | UI/UX Design và Architecture, trước build GĐ1 |
| RE-15 | Đặc tả Splash và Onboarding (bố cục, hiệu ứng, thời gian, điều hướng, văn bản, nút) | BA/RE + UI/UX | RE GĐ1 |
| RE-16 | Home tối thiểu GĐ1 và Cài đặt rút gọn (mục 8.5) | PO duyệt; BA/RE | Trước build nội bộ GĐ1 |
| RE-17 | Đối tượng người dùng chi tiết (độ tuổi, quốc gia ưu tiên, trình độ) | BA/RE | RE GĐ1 |

### 12.2 Deferred to Later
| ID | Vấn đề | Người chịu trách nhiệm (đề xuất) | Điều kiện xử lý |
|---|---|---|---|
| L-1 | iOS và nền tảng sức khỏe iOS | PO | Khi roadmap iOS được kích hoạt |
| L-2 | Ngưỡng mục tiêu North Star và chỉ số hỗ trợ | PO + dữ liệu | Khi có căn cứ đánh giá (sau build kiểm thử) |
| L-3 | Tiêu chí Release Quality Gate | PO + QA | Trước GĐ6 |
| L-4 | Xác minh đầy đủ nghĩa vụ pháp lý | Pháp lý (**chưa chỉ định; PO phải chỉ định**) | **Bắt buộc trước phát hành** |
| L-5 | Spec kịch bản quảng cáo | PO | Trước đặc tả GĐ5 |
| L-6 | Tên thương mại | PO | Trước phát hành |
| L-7 | Theo dõi dinh dưỡng (Future Roadmap) | PO | Khi có quyết định roadmap |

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

Chi tiết từng câu hỏi: `open-questions.md`.
