# Open Questions – Sport Running (Business Context)

| Mục | Giá trị |
|---|---|
| Phiên bản | **V1.4** (đồng bộ R9 ở mục cuối; V1.3 R7; kế thừa V1.2 → V1.1 `8dc7f88` → V1.0 → v0.3 → v0.1; V1.1 giữ ở Git, không viết lại) |
| Liên quan | `business-context.md` V1.3, `business-context-gate.md` V1.1 + phụ lục V1.2, `PRD.md` |
| Quy tắc | AI chỉ đề xuất. Không đánh dấu giải quyết những gì chưa xác minh. Lịch sử quyết định được giữ theo từng câu. Không mở thêm câu hỏi Business Context nếu vấn đề giải quyết được tại Requirement Engineering. |

## Trạng thái
| Trạng thái | Ý nghĩa |
|---|---|
| **Decided** | Human đã chốt. |
| **Approved Assumption** | Human chấp nhận làm cơ sở; chưa kiểm chứng thực tế. |
| **Deferred to RE** | Giao cho Requirement Engineering; **chưa giải quyết**. |
| **Deferred to Later** | Hoãn sang giai đoạn/roadmap sau. |
| **Pending** | Chờ Human quyết định. |

## Tổng hợp V1.2

| ID | Chủ đề | Decided | Approved Assumption | Deferred to RE | Deferred to Later | Pending |
|---|---|---|---|---|---|---|
| OQ-01/01a | Mô hình kinh doanh, gói | ✔ | | RE-1 | L-5 Ads spec | |
| OQ-02/02a | Thị trường, nền tảng | ✔ | | | L-1 iOS | |
| OQ-03 | Phạm vi, giai đoạn | ✔ | | | | |
| OQ-04/04a | Loại hoạt động | ✔ | | | | |
| OQ-05 | Đếm bước chân | ✔ | | | | |
| OQ-06 | Tài khoản | ✔ | | RE-6 | | |
| OQ-07/07a | Premium | ✔ | | RE-5 | | |
| OQ-08/08a | Cộng đồng | ✔ | | OQ-18 | | |
| OQ-09 | Nguồn dữ liệu | ✔ | | RE-10 | L-1 | |
| OQ-10 | Streak, mục tiêu, kỷ lục | ✔ | | RE-2, RE-3 | | |
| OQ-11 | Ngôn ngữ, đơn vị | ✔ (**cập nhật R4**) | | RE-13 | | |
| OQ-12 | Product Owner | ✔ | | | | |
| OQ-13 | Chỉ số thành công | ✔ | | RE-2 | L-2 | |
| OQ-14/14a | Quyền riêng tư, pháp lý | ✔ nguyên tắc | | RE-9 | L-4 | |
| OQ-15 | Calo | ✔ | | RE-4 | | |
| OQ-16 | Vai trò UI | ✔ | | | | |
| OQ-17 | Chỉ số luyện tập | | | ✔ RE-2, RE-3 | | |
| OQ-18 | Quản trị cộng đồng | ✔ hướng | | ✔ RE-8 | | |
| OQ-19 | Tình trạng UI/UX | ✔ | | RE-11 | | |
| OQ-20 | Phạm vi, chiến lược phát triển | ✔ | | | L-3 | |
| OQ-21 | Cơ sở nghiệp vụ | | ✔ | | | PND-1 |
| OQ-22 | Phạm vi: ngôn ngữ, cân nặng, giao diện | **✔ (R4)** | | RE-12, RE-13, RE-14 | L-7 | |
| OQ-23 | Splash Screen | **✔ (R4)** | | RE-15 | | |
| OQ-24 | Tên và nhận diện | **✔ (R4)** | | | L-6 | |
| OQ-25 | Bổ sung từ Human Review PRD (HR-1…HR-10) | **✔ (R5)** | | RE-16 (thiết kế), RE-19, RE-20, RE-21 | | |
| OQ-26 | Cài đặt và Hồ sơ theo giai đoạn (PRD-04) | **✔ (R6)** | | | | |
| OQ-27 | Mục tiêu buổi luyện tập (PRD-07) | **✔ (R6)** | | RE-18 | | |
| OQ-28 | Phạm vi cộng đồng (PRD-08) | **✔ (R6)** | | RE-8 | L-8 | |
| OQ-29 | Góp ý và hỗ trợ (PRD-09) | **✔ (R6)** | | | | |
| OQ-30 | Trợ giúp, điều khoản, chính sách (PRD-11) | **✔ (R6)** | | RE-9 | L-4 | |

**V1.2:** OQ-25…OQ-30 ghi nhận quyết định Human sau khi đóng baseline V1.1; không câu hỏi nào bị đóng bằng giả định. **Còn Pending:** chỉ PND-1 (lịch kiểm chứng giả thuyết, không chặn). Không còn câu hỏi Business Context nào chặn Requirement Engineering.

---

## OQ-01 / OQ-01a – Mục tiêu kinh doanh, gói và trial
- **Nội dung:** Mô hình kiếm tiền; cấu trúc gói; xử lý sau trial; quảng cáo cho người trả phí.
- **Tại sao cần:** Quyết định luồng thanh toán, doanh thu, quyền lợi.
- **Phương án:** Freemium; chỉ quảng cáo; kết hợp; hết trial thì khóa hoặc về Free.
- **Đề xuất AI:** Kết hợp Ads + IAP; về Free có Ads sau trial.
- **Lịch sử:** R1 Ads (spec riêng) + IAP; 3 gói: Miễn phí (1 tháng), tháng 39.000đ, năm giảm 30%. R2 sau 1 tháng Premium → Free có Ads; Premium không Ads; giá tham chiếu năm 327.600đ; giá theo thị trường. R3 giữ giá và quyền lợi; Ads bằng spec riêng.
- **Trạng thái:** **Decided** (mô hình, gói, giá). **Deferred to RE:** cơ chế trial/gia hạn (RE-1). **Deferred to Later:** spec Ads (L-5).
- **Human Decision:** Decided.

## OQ-02 / OQ-02a – Thị trường, nền tảng, ngôn ngữ, đơn vị
- **Tại sao cần:** Chính sách cửa hàng, pháp lý, bản địa hóa.
- **Phương án:** Việt Nam hoặc toàn cầu; Android, iOS hoặc cả hai.
- **Đề xuất AI:** Toàn cầu thì cần iOS; chấp nhận Android trước.
- **Lịch sử:**
  - R1 toàn cầu.
  - R2 Android trước, iOS roadmap, tiếng Anh + Việt, km/mi, kg/lb.
  - R3 thêm cm và ft/in.
  - **R4: phần "chỉ tiếng Anh và tiếng Việt" bị thay thế bởi 9 ngôn ngữ + theo thiết bị** (xem OQ-11, OQ-22).
- **Trạng thái:** **Decided** (toàn cầu, Android trước, đơn vị). **Deferred to Later:** thời điểm iOS (L-1).
- **Human Decision:** Decided.

## OQ-03 – Phạm vi
- **Lịch sử:** R1 toàn bộ màn trong design + splash + onboarding; R2 6 giai đoạn; R3 build nội bộ mỗi giai đoạn, phát hành sau GĐ6 + Release Quality Gate; R4 giữ nguyên và phân loại In Scope / Out of Scope / Future Roadmap (`business-context.md` mục 8.1).
- **Trạng thái:** **Decided.**
- **Human Decision:** Decided.

## OQ-04 / OQ-04a – Loại hoạt động
- **Lịch sử:** R1 bỏ xe máy (nêu "khả năng"); R2 xác nhận loại xe máy; chạy bộ + đi bộ + đạp xe; đếm bước là chức năng riêng.
- **Trạng thái:** **Decided.**
- **Human Decision:** Decided.

## OQ-05 – Đếm bước chân
- **Lịch sử:** R2 chức năng riêng, tách khỏi ghi nhận GPS.
- **Trạng thái:** **Decided.**
- **Human Decision:** Decided.

## OQ-06 – Tài khoản và đồng bộ
- **Lịch sử:** R1 đăng nhập tùy chọn; bắt buộc khi dùng cộng đồng/đồng bộ.
- **Trạng thái:** **Decided.** **Deferred to RE:** hợp nhất dữ liệu cục bộ (RE-6).
- **Human Decision:** Decided.

## OQ-07 / OQ-07a – Premium và quảng cáo
- **Lịch sử:** R1 Ads + IAP; R2 quyền lợi Free/Premium; R3 giữ giá và quyền lợi đã chốt.
- **Trạng thái:** **Decided.** **Deferred to RE:** ranh giới cơ bản/nâng cao, gồm theo dõi cân nặng (RE-5).
- **Human Decision:** Decided.

## OQ-08 / OQ-08a – Cộng đồng và kiểm duyệt
- **Lịch sử:** R1 chấp nhận đề xuất; R2 báo cáo, bình luận, chặn, quản lý nội dung, quyền riêng tư, quản trị viên; R3 công cụ quản trị tối thiểu.
- **Trạng thái:** **Decided.** Chi tiết: OQ-18.
- **Human Decision:** Decided.

## OQ-09 – Nguồn dữ liệu và nền tảng sức khỏe
- **Lịch sử:** R1 tích hợp nền tảng sức khỏe của điện thoại.
- **Trạng thái:** **Decided.** **Deferred to RE:** khử trùng lặp (RE-10). **Deferred to Later:** iOS (L-1).
- **Human Decision:** Decided.

## OQ-10 – Streak, mục tiêu, kỷ lục
- **Lịch sử:** R1 Streak theo tuần theo mục tiêu tuần; R3 số ngày vận động và số buổi luyện tập là hai chỉ số riêng.
- **Trạng thái:** **Decided** (nguyên tắc). **Deferred to RE:** quy tắc (RE-2, RE-3).
- **Human Decision:** Decided.

## OQ-11 – Ngôn ngữ, đơn vị, góp ý
- **Lịch sử:** R1 tiếng Việt + Anh, km/mi; R2 thêm kg/lb; R3 cm và ft/in; **R4: hỗ trợ đầy đủ 9 ngôn ngữ theo thiết kế + tùy chọn theo thiết bị, thay thế quyết định cũ**.
- **Quyết định hiện hành (đối chiếu thiết kế `sc_setting_laguages.png`):** Theo thiết bị; Tiếng Việt, English, Español, Français, Deutsch, Português, 日本語, 한국어, 中文.
- **Trạng thái:** **Decided.** **Deferred to RE:** biến thể Bồ Đào Nha/Trung, thời điểm hoàn tất bản dịch, định dạng, kiểm duyệt đa ngôn ngữ (RE-13).
- **Human Decision:** Decided (R4 thay thế R2 ở phần ngôn ngữ).

## OQ-12 – Product Owner
- **Lịch sử:** R2 Human là PO và người quyết định cuối.
- **Trạng thái:** **Decided.**
- **Human Decision:** Decided.

## OQ-13 – Chỉ số thành công
- **Lịch sử:** R2 North Star: số buổi luyện tập hoàn thành trên mỗi người dùng hoạt động mỗi tuần.
- **Trạng thái:** **Decided.** **Deferred to RE:** định nghĩa (RE-2). **Deferred to Later:** ngưỡng (L-2).
- **Human Decision:** Decided.

## OQ-14 / OQ-14a – Quyền riêng tư và pháp lý
- **Lịch sử:** R1 nền tảng sức khỏe điện thoại; R2 nguyên tắc dữ liệu tối thiểu, xin quyền, bảo vệ GPS/sức khỏe, xóa dữ liệu, ẩn điểm đầu/cuối, không tuyên bố tuân thủ; R3 xác định ràng buộc ảnh hưởng thiết kế tại RE và Architecture, xác minh pháp lý trước phát hành; R4 nhắc lại và nhấn mạnh GPS, dữ liệu sức khỏe, pháp lý.
- **Trạng thái:** **Decided** (nguyên tắc). **Deferred to RE:** RE-9. **Deferred to Later:** xác minh pháp lý trước phát hành (L-4); **chưa chỉ định người phụ trách pháp lý**.
- **Lưu ý V1.1:** cân nặng (R4) là dữ liệu sức khỏe, chịu cùng nguyên tắc.
- **Human Decision:** Decided. Không có tuyên bố đã tuân thủ.

## OQ-15 – Calo ước tính
- **Lịch sử:** R1 giá trị mặc định, nhãn "ước tính"; R3 đi bộ có calo.
- **Trạng thái:** **Decided.** **Deferred to RE:** RE-4.
- **Human Decision:** Decided.

## OQ-16 – Vai trò thiết kế UI
- **Lịch sử:** R1 xét từng mục; quyết định thắng thiết kế khi mâu thuẫn; R3 có thiết kế không đồng nghĩa đã đặc tả.
- **Trạng thái:** **Decided.** R4 là ví dụ áp dụng (quyết định điều chỉnh thiết kế, không ngược lại).
- **Human Decision:** Decided.

## OQ-17 – Chỉ số luyện tập
- **Chuyển RE (R3):** buổi luyện tập hoàn thành; người dùng hoạt động; mục tiêu ngày/tuần/tháng; Streak; múi giờ và chuyển ngày; tổng hợp dữ liệu.
- **Điểm AI ghi nhận cho RE:** X-4, X-6 (`business-context.md` mục 8.10).
- **Trạng thái:** **Deferred to RE** (RE-2, RE-3).
- **Human Decision:** Chuyển Requirement Engineering.

## OQ-18 – Quản trị cộng đồng
- **Hướng (R3):** công cụ tối thiểu: quản lý báo cáo vi phạm; kiểm duyệt bài viết và bình luận; gỡ nội dung; quản lý người dùng vi phạm.
- **Trạng thái:** **Decided** (hướng). **Deferred to RE:** quyền hạn, quy trình, giao diện, nhân sự (RE-8).
- **Human Decision:** Chuyển Requirement Engineering.

## OQ-19 – Tình trạng UI/UX
- **Lịch sử:** R3 rà soát 35 màn + 3 video + 1 logo. R4: **không bổ sung thiết kế mới**; số lượng được kiểm tra lại (39 tệp), không đổi.
- **Trạng thái:** **Decided.** **Deferred to RE:** UI Gap U-1…U-20 (RE-11).
- **Human Decision:** Decided.

## OQ-20 – Phạm vi và chiến lược phát triển
- **Lịch sử:** R3 duyệt 6 giai đoạn, build nội bộ mỗi giai đoạn, phát hành sau GĐ6 + Release Quality Gate; R4 giữ nguyên.
- **Trạng thái:** **Decided.** **Deferred to Later:** tiêu chí Release Quality Gate (L-3).
- **Human Decision:** Decided.

## OQ-21 – Cơ sở nghiệp vụ ban đầu
- **Lịch sử:** R3 chấp nhận Problem, Goal, Persona, Pain Points, Value Proposition làm cơ sở. R4: giữ Approved Assumption.
- **Trạng thái:** **Approved Assumption** (H-1…H-7, chưa kiểm chứng). **Pending:** lịch kiểm chứng (PND-1, không chặn).
- **Human Decision:** Approved Assumption.

## OQ-22 – Quyết định về phạm vi sản phẩm (X-1, X-2, X-3)
- **Câu hỏi gốc (V1.0):** Thiết kế vượt phạm vi đã chốt: 9 ngôn ngữ; tab Dinh dưỡng và Cân nặng; tùy chọn Giao diện.
- **Đề xuất AI (V1.0):** Giữ phạm vi đã chốt (phương án A). **Human đã chọn khác đề xuất; AI ghi nhận quyết định của Human.**
- **Human Decision R4 – Decided:**
  - **X-1 Ngôn ngữ:** hỗ trợ đầy đủ 9 ngôn ngữ theo thiết kế; có tùy chọn theo hệ thống thiết bị; **thay thế** quyết định EN+VI cũ.
  - **X-2 Dinh dưỡng và cân nặng:** theo dõi dinh dưỡng ngoài phạm vi phiên bản hiện tại, **Future Roadmap**. Theo dõi cân nặng **trong phạm vi chính thức**: ghi nhận cân nặng, xem lịch sử và biểu đồ thay đổi; **giai đoạn 2 – Fitness & Health**.
  - **X-3 Giao diện:** 3 chế độ Light, Dark, System Default; **giai đoạn 1**.
- **Còn lại:** **Deferred to RE:** chi tiết cân nặng (RE-12), bản dịch (RE-13), hành vi và Design System giao diện (RE-14). **Deferred to Later:** dinh dưỡng (L-7).
- **Hệ quả đã đồng bộ:** C-3 (cân nặng là dữ liệu sức khỏe), R-9, R-10, R-11, H-7, UI Gap U-14, U-15, U-16, U-17, U-18.

## OQ-23 – Splash Screen
- **Câu hỏi gốc (V1.0):** Không thấy màn Splash trong thư mục thiết kế.
- **Human Decision R4 – Decided:** dùng `img_logo.png` làm tài nguyên thiết kế Splash; không yêu cầu bổ sung ảnh Splash riêng lúc này.
- **Lưu ý nghiêm ngặt:** **Splash chưa được coi là đã thiết kế hoàn chỉnh**; chỉ có tài nguyên logo.
- **Deferred to RE:** bố cục, hiệu ứng, thời gian hiển thị, điều hướng (RE-15, U-1).

## OQ-24 – Tên và nhận diện sản phẩm
- **Câu hỏi gốc (V1.0):** Tên hiển thị cuối cùng; "STRIDE" xuất hiện trong UI.
- **Human Decision R4 – Decided:**
  - Tên dự án tạm thời: **Sport Running**.
  - Tên thương mại quyết định sau, **trước khi phát hành**.
  - "STRIDE" trong ảnh UI chỉ là tên minh họa.
  - `img_logo.png` là tài nguyên nhận diện tạm thời.
  - **Không đổi tên thư mục hoặc repository.**
- **Deferred to Later:** chốt tên thương mại (L-6). Các màn còn mang chữ "STRIDE": U-20.

## OQ-25 – Bổ sung từ Human Review PRD V0.1 (HR-1…HR-10)
- **Nguồn:** Human Review ngày 2026-12-11, xác nhận lại ở vòng R6.
- **Human Decision R5 – Decided:**
  - Home tối thiểu, Cài đặt rút gọn, thông tin cá nhân ở GĐ1; bản build Core Tracking có luồng trọn vẹn bắt đầu → ghi nhận → kết thúc → xem lại. Không bắt buộc đăng nhập để ghi nhận.
  - Phân tích nâng cao và xuất GPX ở GĐ5; yêu cầu dữ liệu nhận diện từ giai đoạn đầu để không mất/đổi dữ liệu khi nâng cấp.
  - Build nội bộ GĐ1–4 mở tính năng đã triển khai, chưa Ads/IAP; GĐ5 áp quyền lợi Free/Premium chính thức.
  - Hoạt động mặc định riêng tư từ GĐ1; chia sẻ công khai ở GĐ4.
  - Giữ 3 video onboarding làm tài nguyên thiết kế (nội dung, nút, điều hướng, thời điểm xin quyền ở RE và UI/UX).
  - Màn chi tiết hoạt động: xem tuyến đường, chỉ số, sửa tên/ghi chú, xóa.
  - Đo lường chỉ số xuyên suốt; thu thập tối thiểu; không đặt KPI khi chưa có căn cứ; chưa chọn công nghệ Analytics.
- **Còn lại:** Deferred to RE: thiết kế màn (RE-16, U-18, U-19, U-21), ảnh hưởng của xóa/sửa (RE-19), thông tin cá nhân (RE-20), dữ liệu liên tục và đo lường (RE-21), RE-15, RE-9.

## OQ-26 – Cài đặt và Hồ sơ theo giai đoạn (PRD-04)
- **Đề xuất AI (PRD V0.2):** phương án B, tách Cài đặt và Hồ sơ.
- **Human Decision R6 – Decided:** chấp nhận tách. GĐ1: Cài đặt cơ bản, ngôn ngữ, đơn vị, giao diện, quyền truy cập, thông tin cá nhân. GĐ3: tài khoản, hồ sơ, đăng nhập, sao lưu, đồng bộ. GĐ4: hồ sơ cộng đồng, theo dõi, tương tác xã hội. GĐ5: Premium, quản lý gói. **Không hiển thị chức năng chưa triển khai** trong build giai đoạn trước.
- **Còn lại:** thiết kế (U-22) → UI/UX.

## OQ-27 – Mục tiêu buổi luyện tập (PRD-07)
- **Human Decision R6 – Decided:** GĐ1 hỗ trợ luyện tập tự do cho chạy bộ, đi bộ, đạp xe; hỗ trợ Trong nhà theo phạm vi đã chốt; mục tiêu quãng đường, thời gian, calo và mục tiêu nâng cao làm rõ ở FR GĐ2; phân biệt mục tiêu của một buổi với mục tiêu ngày/tuần/tháng.
- **Deferred to RE:** RE-18.

## OQ-28 – Phạm vi cộng đồng (PRD-08)
- **Human Decision R6 – Decided:** feed; chia sẻ hoạt động đã hoàn thành; tìm kiếm người dùng theo tên; theo dõi/bỏ theo dõi; thích, bình luận; hồ sơ công khai tối thiểu; quản lý bài đăng của mình; báo cáo; chặn; kiểm duyệt và quản trị; kiểm soát quyền riêng tư và hiển thị tuyến đường. Hoạt động mặc định riêng tư; người dùng chủ động chia sẻ. **Ưu tiên chia sẻ trong ứng dụng; chia sẻ ra mạng xã hội/ứng dụng ngoài vào Future Roadmap (L-8).**
- **Deferred to RE:** RE-8 (quản trị), thiết kế báo cáo/chặn (U-10).

## OQ-29 – Góp ý và hỗ trợ (PRD-09)
- **Human Decision R6 – Decided:** build nội bộ dùng kênh góp ý ngoài ứng dụng; M21 hoàn thiện ở GĐ6. Roadmap không đổi.

## OQ-30 – Trợ giúp, điều khoản, chính sách (PRD-11)
- **Human Decision R6 – Decided:** thuộc phạm vi sản phẩm; yêu cầu quyền riêng tư và dữ liệu xác định từ GĐ1; cập nhật khi triển khai tài khoản, đồng bộ, cộng đồng, thanh toán; hoàn thiện Privacy Policy, Terms of Service và xác minh nghĩa vụ pháp lý trước phát hành; **không tuyên bố tuân thủ khi chưa xác minh**.
- **Còn lại:** RE-9; L-4 (chưa có người phụ trách pháp lý); thiết kế màn (U-23).

## Đồng bộ V1.3 – quyết định R7

Chỉ ghi quyết định Human R7; không đóng câu hỏi nào bằng giả định. Câu hỏi cấp yêu cầu chi tiết được theo dõi tại `functional-requirements.md` mục 5 (OD-01…OD-20) và bảng tổng hợp tại `requirement-quality-gate.md` mục 5.

| Chủ đề | Kết quả R7 | Còn mở |
|---|---|---|
| Trong nhà (OD-05) | Không GPS; cảm biến nếu phù hợp, nếu không chỉ thời gian; không dữ liệu giả | Loại cảm biến, độ tin cậy |
| Mất GPS (OD-02) | Giữ thời gian, đánh dấu đoạn thiếu, không nội suy | — |
| Khôi phục (OD-04) | Tiếp tục/Lưu/Bỏ trong giới hạn hệ điều hành | Giới hạn nền (OD-12, Architecture) |
| Auto Pause (OD-03) | Mặc định tắt | Ngưỡng |
| Thiếu thông tin cá nhân (OD-06) | '--' và nhắc bổ sung | Trường dữ liệu, công thức |
| Xóa hoạt động (OD-07) | Xác nhận; cập nhật thống kê, mục tiêu, Streak, bài đăng | Vĩnh viễn hay khôi phục |
| Pace/tốc độ (OD-16) | Chạy/đi bộ pace; đạp xe tốc độ | — |
| Ngôn ngữ (OD-09, D-2) | English dự phòng; pt-BR; zh-Hans | Văn bản video |
| Giao diện (OD-17) | Theo hệ thống | — |
| Cân nặng (OD-19) | Một nguồn thống nhất | — |
| Hồ sơ công khai (OD-20) | Chỉ dữ liệu cần thiết | Trường cụ thể |
| Quyền (OD-11) | Theo ngữ cảnh | — |
| Analytics (OD-15) | Tối thiểu; không GPS thô/sức khỏe | Danh mục sự kiện, đồng ý, thời gian lưu |

## Đồng bộ V1.4 – quyết định R9

| Chủ đề | Kết quả R9 | Còn mở |
|---|---|---|
| Hoạt động quá ngắn (OD-01) | Dưới 60 giây hoặc Ngoài trời đo được dưới 100 m: cảnh báo, vẫn cho lưu; không áp ngưỡng quãng đường cho Trong nhà/thiếu GPS; ngưỡng ban đầu, đánh giá lại khi kiểm thử | Hiệu chỉnh khi kiểm thử |
| Onboarding (OD-10) | 3 video hiện có + lớp văn bản đa ngôn ngữ + chỉ báo trang + Tiếp tục/Bỏ qua/Bắt đầu | Nội dung video chưa xác nhận |
| Thông tin cá nhân (RE-20) | Chỉ trường cần thiết; cho bỏ qua, bổ sung sau | Khoảng giá trị hợp lệ có căn cứ |
| Auto Pause (OD-03) | Mặc định tắt | Ngưỡng qua kiểm thử |
| Xóa hoạt động (OD-07) | Xác nhận; cập nhật thống kê và dữ liệu liên quan; không thùng rác ở bản đầu | Xóa đồng bộ, bản sao, bài đăng |
| Công nghệ | Flutter, Android first, Firebase Auth, Cloud Firestore, offline-first (ghi ở `docs/decisions/technology-constraints.md`) | Dịch vụ Firebase khác: đề xuất ở kiến trúc |

Không có câu hỏi Business Context nào được đóng bằng giả định.
