# Requirement Quality Gate – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.3** (V0.1 giữ nguyên ở mục 1–7 làm lịch sử; **R8 ở mục 8; R9 ở mục 9**) |
| Bước quy trình | Requirement Engineering – hoàn tất bộ Requirement Package V0.x |
| Đầu vào | `functional-requirements.md` V0.4, `non-functional-requirements.md` V0.1, `user-stories.md` V0.1, `business-rules/business-rules.md` V0.1, `acceptance-criteria.md` V0.1, `traceability-matrix.md` V0.1 |
| Người đánh giá | AI (Senior BA). **Đây là đề xuất của AI; chưa có xác nhận Human.** Không ghi nhận Human Approval. |

## 1. Kết quả

| Phạm vi | Kết quả (đề xuất AI) |
|---|---|
| (1) Yêu cầu tổng thể sản phẩm | **PASS WITH CONDITIONS** |
| (2) Yêu cầu chi tiết Core Tracking (GĐ1) | **PASS WITH CONDITIONS** |

Không đạt PASS vì: còn 12 quyết định cần trước thiết kế, 8 trước triển khai (mục 5); mọi ngưỡng NFR chưa được duyệt; 33 trong 76 AC GĐ1 phụ thuộc quyết định chưa chốt. Không FAIL vì: không có vấn đề nào chặn toàn bộ Core Tracking; GĐ2–6 mở không chặn GĐ1.

## 2. Số liệu

| Chỉ số | Giá trị |
|---|---|
| FR độc lập (loại 2 Merged) | 201: Confirmed 126, Proposed 47, Pending 28 |
| FR GĐ1 | 102: Confirmed 60, Proposed 35, Pending 7 |
| NFR | 63: nguyên tắc đã duyệt 21, đề xuất 23, Pending 19 |
| User Story | 72 (GĐ1: 51); mọi FR không Merged có ít nhất 1 story |
| Business Rule | 94: Approved 46, Proposed 25, Pending 23 |
| Acceptance Criteria | 90 (GĐ1: 76); 33 AC GĐ1 phụ thuộc quyết định chưa chốt |
| FR GĐ1 có AC | 102/102 |
| FR GĐ2–6 có AC | Chủ ý chưa (mức tổng thể); có 14 AC mức cao (AC-77…AC-90) |

## 3. Đánh giá (1) – Yêu cầu tổng thể

| Tiêu chí | Kết quả | Ghi chú |
|---|---|---|
| Completeness | ⚠️ | 22 module + 2 nhóm có FR; GĐ2–6 mức tổng thể; thiếu chi tiết Streak, mục tiêu, đồng bộ, kiểm duyệt, Free/Premium |
| Consistency | ✅ | Đối chiếu với PRD V1.0, Business Context V1.2, quyết định R7; không tìm thấy mâu thuẫn BR (rà tay, chưa có kiểm thử tự động) |
| Testability | ⚠️ | GĐ1 có AC; NFR chưa có ngưỡng duyệt; GĐ2–6 chưa đủ AC |
| Traceability | ✅ | Chuỗi Goal → Module → FR → US → BR → AC hoàn chỉnh cho GĐ1; xem `traceability-matrix.md` |
| Scope | ✅ | Không mở rộng phạm vi, mô hình kinh doanh, 9 ngôn ngữ, roadmap |
| Dependency | ✅ | Phụ thuộc liên giai đoạn được ghi và phân bổ (traceability mục 3) |
| Privacy | ⚠️ | Nguyên tắc rõ (mặc định riêng tư, analytics tối thiểu, không GPS thô/sức khỏe); thiếu danh mục sự kiện, đồng ý, thời gian lưu, xác minh pháp lý. **Không tuyên bố tuân thủ pháp lý** |
| Unresolved decisions | ⚠️ | 28 vấn đề ở mục 5; không có vấn đề chặn toàn bộ |

## 4. Đánh giá (2) – Core Tracking

| Tiêu chí | Kết quả | Ghi chú |
|---|---|---|
| Completeness | ✅ | Có đủ: bắt đầu, tạm dừng, tiếp tục, kết thúc, hủy, mất GPS, mất mạng, nền, khôi phục, lưu, lịch sử, sửa, xóa, Trong nhà, quyền, cài đặt, riêng tư |
| Consistency | ✅ | Quyết định R7 đã áp dụng cho FR, BR, AC; đã hợp nhất 2 FR trùng |
| Testability | ⚠️ | 76 AC Given–When–Then; 33 AC cần chốt ngưỡng/quyết định trước khi kiểm thử đầy đủ |
| Traceability | ✅ | 102/102 FR GĐ1 có story và AC. **Hạn chế:** 41 FR GĐ1 (màn hình, điều hướng, cấu hình) không gắn BR riêng; chưa kiểm chứng đó là hợp lý cho FR-M03-21/22, FR-M02-07/08 (nền, quyền) |
| Scope | ✅ | Ranh giới build GĐ1 ghi tại FR mục 2.6; không hiển thị tính năng chưa triển khai |
| Dependency | ✅ | Dữ liệu GĐ1 phục vụ GĐ5 (CR-02); xóa/sửa ảnh hưởng GĐ2/GĐ4 |
| Privacy | ⚠️ | Như trên; mức bảo vệ dữ liệu cục bộ chờ Architecture/pháp lý |
| Unresolved decisions | ⚠️ | 12 quyết định trước thiết kế; 8 trước triển khai |

**Điều kiện (conditions) để chuyển UI/UX Design Context:** (a) Human trả lời hoặc đồng ý hướng xử lý cho 12 mục "trước thiết kế" tại mục 5 (hoặc cho phép thiết kế với giả định rõ ràng); (b) FR/BR/NFR/AC Proposed/Pending chưa được xem là được duyệt; (c) 3 tệp thiết kế đã có (35 màn + logo + 3 video) được thiết kế lại theo UI Gap.

## 5. Bảng duy nhất: vấn đề còn cần Human quyết định

**Real Blocker (chặn toàn bộ Core Tracking): không có.** Vấn đề chặn phát hành công khai (pháp lý, Release QG) nằm ở các dòng "chuyển giai đoạn sau".

| # | Vấn đề cần Human quyết định | Phân loại | Ảnh hưởng | Liên quan |
|---|---|---|---|---|
| 1 | Ngưỡng hoạt động quá ngắn (hỏi Lưu/Bỏ) | Quyết định trước thiết kế | Luồng kết thúc, AC-29 | OD-01; BR-AL-07 |
| 2 | Hủy hoạt động đang ghi: nút Bỏ có xác nhận | Quyết định trước thiết kế | Màn ghi, AC-28 | OD-08; BR-AL-08 |
| 3 | Splash/Onboarding: thời lượng, nút Bỏ qua, xem lại | Quyết định trước thiết kế | UI-01…03, AC-01…04, AC-60 | OD-10 |
| 4 | Ngưỡng nhận biết đứng yên của Auto Pause | Quyết định trước thiết kế | Màn tùy chọn, AC-25 | OD-03 |
| 5 | Định nghĩa tổng thời gian và thời gian di chuyển; 'buổi hoàn thành'; 'ngày vận động' | Quyết định trước thiết kế | Số liệu hiển thị, pace; mục tiêu GĐ2 | RE-2, D-3; BR-DM-02, BR-GS-05, BR-ST-03 |
| 6 | Điều kiện Trong nhà ước tính từ cảm biến: loại cảm biến, độ tin cậy tối thiểu | Quyết định trước thiết kế | Màn Trong nhà, AC-34 | RE-7; BR-IN-05 |
| 7 | Trường thông tin cá nhân và khoảng giá trị hợp lệ (cân nặng, chiều cao, tuổi, giới) | Quyết định trước thiết kế | Cài đặt, tính calo, AC-57/58 | RE-20; BR-WT-04 |
| 8 | Tiêu chí lọc lịch sử | Quyết định trước thiết kế | Màn Lịch sử, AC-44 | OD-18 |
| 9 | Giới hạn ảnh và số ký tự (tên, ghi chú) | Quyết định trước thiết kế | Màn Lưu, AC-31 | OD-14 |
| 10 | Xóa toàn bộ dữ liệu cục bộ ở GĐ1 | Quyết định trước thiết kế | Cài đặt, AC-69 | OD-13; BR-PV-08 |
| 11 | Văn bản trong 3 video onboarding (tiếng Anh) và ngôn ngữ giọng nói | Quyết định trước thiết kế | Onboarding 9 ngôn ngữ, AC-06, AC-18 | RE-13; BR-LC-07 |
| 12 | Design System Light/Dark và đặc tả Splash/Onboarding | Quyết định trước thiết kế | UI-gap U-1…U-23 | RE-14, RE-15 |
| 13 | Công thức và đầu vào tính calo | Quyết định trước triển khai | XM-02, AC-74 | RE-4; BR-CAL-04 |
| 14 | Ngưỡng lọc điểm GPS nhiễu và sai số quãng đường chấp nhận | Quyết định trước triển khai | AC-37, NFR-GA-01, NFR-GA-02 | R-5; BR-GM-03 |
| 15 | Xóa hoạt động: xóa vĩnh viễn hay có thể khôi phục | Quyết định trước triển khai | AC-48 | OD-07; BR-HI-04 |
| 16 | Mức chi tiết dữ liệu GĐ1 đủ cho phân tích nâng cao và GPX | Quyết định trước triển khai | Mô hình dữ liệu, AC-75 | RE-21; FR-XM02-08 |
| 17 | Danh mục sự kiện đo lường, cơ chế đồng ý, thời gian lưu dữ liệu | Quyết định trước triển khai (đo lường) | Analytics GĐ1, AC-68 | OD-15, RE-9; BR-PV-06, BR-PV-07 |
| 18 | Giới hạn nền của hệ điều hành và cách ứng xử (Architecture) | Quyết định trước triển khai | AC-13, AC-39, AC-41 | OD-12; NFR-BG-* |
| 19 | Ngưỡng hiệu năng, pin, độ tin cậy, tương thích (NFR) | Quyết định trước triển khai | Toàn bộ NFR mức Đề xuất/Pending | NFR-PF, BC, RL, CP |
| 20 | Mức bảo vệ dữ liệu cục bộ, vị trí, sức khỏe | Quyết định trước triển khai | Security, Privacy | NFR-SE-01; RE-9 |
| 21 | Trường hồ sơ công khai cụ thể | Có thể chuyển giai đoạn sau (GĐ4) | M14 | OD-20; BR-CM-03 |
| 22 | Quy tắc Streak chi tiết; mục tiêu chi tiết; nhắc nhở | Có thể chuyển giai đoạn sau (GĐ2) | M09 | RE-3; BR-GS-04 |
| 23 | Ưu tiên nguồn dữ liệu khi nhiều nguồn cùng ghi | Có thể chuyển giai đoạn sau (GĐ2) | M10 | RE-10; BR-ST-05 |
| 24 | Ranh giới Free/Premium của cân nặng, thống kê cơ bản và nâng cao | Có thể chuyển giai đoạn sau (GĐ5) | M11, M17, M19 | RE-5; BR-WT-05, BR-FP-06 |
| 25 | Quy tắc hợp nhất dữ liệu cục bộ và tài khoản; xóa tài khoản | Có thể chuyển giai đoạn sau (GĐ3) | M12, M13 | RE-6; BR-AS-02, BR-AS-03 |
| 26 | Kiểm duyệt: nhân sự, quy trình, quyền hạn; chủ thể vận hành | Có thể chuyển giai đoạn sau (GĐ4) | M16 | RE-8, D-4; BR-CM-09 |
| 27 | Điều kiện trial, hết hạn, hủy, gia hạn; spec quảng cáo | Có thể chuyển giai đoạn sau (GĐ5) | M17, M18 | RE-1, D-5, D-6; BR-FP-03, BR-AD-01 |
| 28 | Chủ thể pháp lý, xác minh pháp lý, Privacy Policy/ToS, tiêu chí Release QG, lịch kiểm chứng giả thuyết, tên thương mại | Có thể chuyển giai đoạn sau (chặn phát hành công khai, không chặn GĐ1) | M21, M22 | D-1, D-7, D-8, L-4, PND-1 |

Thống kê: Real Blocker 0; trước thiết kế 12; trước triển khai 8; chuyển giai đoạn sau 8.

## 6. Handoff

### 6.1 Requirement Package
`functional-requirements.md` V0.2; `non-functional-requirements.md` V0.1; `user-stories.md` V0.1; `business-rules/business-rules.md` V0.1; `acceptance-criteria.md` V0.1; `traceability-matrix.md` V0.1; `requirement-quality-gate.md` V0.1; nền: `PRD.md`, `business-context.md`, `open-questions.md`.

### 6.2 Đã chốt (R7 + trước đó)
Trong nhà không GPS (cảm biến hoặc chỉ thời gian); không số liệu giả; thiếu thông tin cá nhân → '--' và nhắc; mất GPS giữ thời gian, đánh dấu đoạn thiếu, không nội suy; mất Internet vẫn ghi và lưu; khôi phục dở dang Tiếp tục/Lưu/Bỏ; xóa có xác nhận và cập nhật thống kê, mục tiêu, Streak, bài đăng; Auto Pause mặc định tắt; pace cho chạy bộ/đi bộ, tốc độ cho đạp xe; English dự phòng, Português Brasil, 中文 giản thể; giao diện theo hệ thống; một nguồn cân nặng; hồ sơ công khai chỉ dữ liệu cần thiết; Splash `img_logo.png`; onboarding 3 video; xin quyền theo ngữ cảnh; analytics tối thiểu, không GPS thô/sức khỏe; phạm vi, mô hình kinh doanh, 9 ngôn ngữ, roadmap giữ nguyên.

### 6.3 UI Gap (từ Business Context U-1…U-23, cộng điểm mới từ R7)
U-1…U-23 giữ nguyên. Bổ sung từ R7: màn/trạng thái '--' và nhắc bổ sung thông tin cá nhân; đánh dấu đoạn thiếu GPS trên bản đồ và chi tiết; màn khôi phục Tiếp tục/Lưu/Bỏ; hộp xác nhận xóa nêu hệ quả; chỉ báo ghi ở nền; thông báo xin quyền theo ngữ cảnh; hiển thị pace/tốc độ theo loại; Trong nhà chỉ thời gian; Splash dùng `img_logo.png`; onboarding dùng 3 video (văn bản trong video tiếng Anh).

### 6.4 Ràng buộc cho Architecture (không chọn công nghệ)
Ghi và lưu hoàn toàn cục bộ, không cần mạng và tài khoản; không mất dữ liệu khi bị dừng, trong giới hạn hệ điều hành; ghi nền khi tắt màn hình; một phiên tại một thời điểm; một nguồn cân nặng; dữ liệu GĐ1 đủ cho GĐ5 (FR-XM02-08); analytics không nhận GPS thô và dữ liệu sức khỏe; bản đồ nền tùy chọn khi mất mạng; nâng cấp build giữ dữ liệu; chuỗi giao diện 9 ngôn ngữ tách khỏi logic; ngưỡng cấu hình được.

### 6.5 Vấn đề chưa giải quyết
Mục 5 (28 dòng). Ngoài ra: H-1…H-7 vẫn là giả định chưa kiểm chứng; PRD Gate và Requirement Gate là đề xuất AI, chưa Human xác nhận.

### 6.6 Đầu vào cho UI/UX Design Context
`docs/design/` (35 màn, logo, 3 video) + UI-01…UI-39 và U-1…U-23 (PRD phụ lục A, Business Context) + FR GĐ1 (mục 2.6 và tập FR phase 1) + AC GĐ1 + BR nhóm AL, GM, IN, DM, CAL, HI, LC, PV + NFR-AX, NFR-LZ + 12 quyết định "trước thiết kế".

## 7. Hạn chế của chính đánh giá này
Tài liệu GĐ1 do AI soạn từ quyết định Human và PRD; User Story, Business Rule Proposed/Pending, NFR và AC chưa qua Human Review. Kiểm tra mâu thuẫn BR chỉ là rà tay. Chưa có người kiểm chứng thực tế (H-1…H-7).

---
*Hết mục 1–7 (V0.1, giữ nguyên lịch sử). Cập nhật V0.2 ở mục 8.*

## 8. Cập nhật V0.2 – chấp nhận có điều kiện và quyết định R8

### 8.1 Phạm vi phê duyệt có điều kiện
Product Owner chấp nhận định hướng Requirement Package với kết quả **PASS WITH CONDITIONS** và cho phép chuẩn bị UI/UX Design. **Phạm vi:** chỉ các quyết định R8 ghi ở FR V0.3, BR, AC. **Không** phê duyệt các yêu cầu Proposed/Pending, các ngưỡng NFR hay các đề xuất AI. Thiết kế dựa trên giả định phải ghi rõ giả định; màn bị ảnh hưởng bởi quyết định bắt buộc còn mở chỉ là bản nháp, chưa chốt.

### 8.2 Quyết định R8 đã áp dụng
Tổng thời gian, thời gian vận động và thời gian tạm dừng (tạm dừng không tính vào vận động); hủy sau xác nhận; hoạt động quá ngắn có cảnh báo và quy tắc lưu (ngưỡng đề xuất AI); Trong nhà không GPS, chỉ chỉ số hợp lý, không tuyến đường/dữ liệu giả; Splash `img_logo.png`; onboarding 3 video với Tiếp tục/Bỏ qua/Bắt đầu; xin quyền theo ngữ cảnh; thông tin cá nhân không cần đăng nhập; calo thiếu thông tin '--'; giao diện theo hệ thống; mặc định riêng tư; lịch sử xem, lọc, sửa tên, ghi chú, xóa có xác nhận.

### 8.3 Đối chiếu 28 vấn đề (thứ tự như mục 5)

| # | Vấn đề | Sau R8 | Phương án đề xuất AI và giả định (không phải Human Approved) | Màn/tác động | Cách xử lý thiết kế |
|---|---|---|---|---|---|
| 1 | Ngưỡng hoạt động quá ngắn | Một phần | Nguyên tắc cảnh báo và quy tắc lưu đã chốt. **Đề xuất AI (chưa duyệt):** dưới 60 giây hoặc dưới 100 m (Ngoài trời), Trong nhà chỉ xét thời gian; cảnh báo, mặc định Bỏ, cho Vẫn lưu. Giả định: số chỉ cấu hình được | Hộp thoại kết thúc quá ngắn (UI mới) | Thiết kế nháp với giả định |
| 2 | Hủy hoạt động đang ghi | Đã đóng | Hủy sau khi xác nhận (UI-06 đã có 'Hủy bỏ') | Hộp thoại xác nhận hủy | Đóng |
| 3 | Splash/Onboarding | Một phần | Đã chốt: `img_logo.png`; 3 video; Tiếp tục, Bỏ qua, Bắt đầu. **Đề xuất AI:** Splash ≤ 2 giây không chặn; chấm trang; xem lại trong Cài đặt. Đo được từ tệp: mỗi video 6 giây, 1080×1920 | Splash, Onboarding 1–3 | Thiết kế nháp với giả định |
| 4 | Ngưỡng nhận biết đứng yên của Auto Pause | Mở | Mặc định tắt đã chốt. **Đề xuất AI:** nhận biết đứng yên ngoài trời ~10 giây; Trong nhà không áp dụng. UI-01 đang để công tắc BẬT: sai so với R7 (UI Gap) | Màn chuẩn bị (công tắc), thông báo tự tạm dừng | Thiết kế nháp với giả định |
| 5 | Ba loại thời gian; 'buổi hoàn thành'; 'ngày vận động' | Một phần | **Đã chốt:** tổng thời gian buổi tập, thời gian vận động, thời gian tạm dừng; tạm dừng không tính vào thời gian vận động (khớp UI-06: Thời gian di chuyển/Tổng thời gian). Còn mở cho GĐ2: 'buổi hoàn thành', 'ngày vận động' (thiết kế gợi ý 5.000 bước) | Tóm tắt, chi tiết hoạt động | Đóng cho GĐ1; GĐ2 sau |
| 6 | Trong nhà: loại cảm biến và độ tin cậy | Mở | Nguyên tắc chốt: chỉ hiển thị chỉ số đo hoặc ước tính hợp lý, không tuyến đường/dữ liệu giả. **Đề xuất AI:** nếu chưa có ước tính tin cậy thì chỉ hiện thời gian, các ô khác '--'. Giả định: có thể không đủ cảm biến ở nhiều máy | Màn ghi Trong nhà (U-3, thiếu) | Thiết kế nháp với giả định (không chốt) |
| 7 | Trường thông tin cá nhân | Một phần | Đã chốt: thiết lập/sửa không cần đăng nhập; thiếu thì calo '--'. **Đề xuất AI:** bắt buộc cho calo: cân nặng, chiều cao; tùy chọn: năm sinh, giới tính; khoảng hợp lệ chờ duyệt | Màn Thông tin cá nhân (UI-27 có phần) | Thiết kế nháp với giả định |
| 8 | Tiêu chí lọc lịch sử | Một phần | Có lọc đã chốt. **Đề xuất AI:** loại hoạt động + tháng; UI-08 đã có Bộ lọc và chọn tháng | Bottom sheet lọc (thiếu) | Thiết kế nháp với giả định |
| 9 | Giới hạn ảnh và ký tự | Mở | **Đề xuất AI:** tên ≤ 60 ký tự; ghi chú ≤ 500 (đã quan sát 0/500 ở UI-07); ảnh ≤ 1 (UI-07 có 'Thêm ảnh'; UI-31 ghi 'tối đa 3 ảnh' cho chia sẻ) | Màn Lưu hoạt động | Thiết kế nháp với giả định |
| 10 | Xóa toàn bộ dữ liệu cục bộ | Mở | **Đề xuất AI:** mục trong Cài đặt, xác nhận hai bước. Không chặn GĐ1 nếu bỏ ra | Cài đặt (thiếu) | Thiết kế nháp với giả định |
| 11 | Văn bản video onboarding và giọng nói | Mở | Không đọc được nội dung video trong phiên này (không có công cụ giải mã video; chỉ đọc siêu dữ liệu). **Giả định AI:** chữ nằm trong video là một ngôn ngữ; lớp phụ đề/nút do ứng dụng dịch | Onboarding đa ngôn ngữ | Cần PO xác nhận nội dung video |
| 12 | Home tối thiểu; Design System; Dark Mode | Mở | Home GĐ1 đề xuất từ UI-13/14 bỏ thẻ bước, hoạt động tuần, nhắc nhở. Dark Mode không có ảnh nào: đặc tả bằng văn bản, token đề xuất | Home, toàn bộ Dark | Thiết kế nháp với giả định |
| 13 | Công thức calo | Mở | Chuyển Architecture/RE; UI chỉ cần nhãn 'ước tính' và '--' | Không ảnh hưởng bố cục | Trước triển khai |
| 14 | Ngưỡng GPS nhiễu và sai số | Mở | Chuyển Architecture/kiểm thử thực địa | Không ảnh hưởng bố cục | Trước triển khai |
| 15 | Xóa vĩnh viễn hay khôi phục | Một phần | Xóa có xác nhận đã chốt. **Đề xuất AI:** xóa vĩnh viễn, hộp thoại nói rõ không hoàn tác | Hộp thoại xóa | Thiết kế nháp với giả định |
| 16 | Mức chi tiết dữ liệu GĐ1 cho GĐ5 | Mở | Danh sách đề xuất ở FR-XM02-08; không đổi UI | Không ảnh hưởng UI | Trước triển khai |
| 17 | Danh mục sự kiện, đồng ý, thời gian lưu | Một phần | Tối thiểu, không GPS thô/sức khỏe đã chốt. Cần pháp lý | Có thể cần màn đồng ý | Trước triển khai |
| 18 | Giới hạn nền của hệ điều hành | Mở | Architecture | Thông báo/hướng dẫn quyền nền | Trước triển khai |
| 19 | Ngưỡng NFR | Mở | Chưa duyệt ngưỡng nào | — | Trước triển khai |
| 20 | Mức bảo vệ dữ liệu | Mở | Architecture + pháp lý | — | Trước triển khai |
| 21 | Trường hồ sơ công khai | Một phần | Chỉ dữ liệu cần thiết; UI-32 có tên, ảnh, số theo dõi, bài công khai | M14 (GĐ4) | Sau |
| 22 | Streak, mục tiêu, nhắc nhở | Mở | GĐ2 | M09 | Sau |
| 23 | Ưu tiên nguồn dữ liệu | Mở | GĐ2 | M10 | Sau |
| 24 | Ranh giới Free/Premium | Mở | GĐ5 | M17–M19 | Sau |
| 25 | Hợp nhất dữ liệu, xóa tài khoản | Mở | GĐ3 | M12, M13 | Sau |
| 26 | Kiểm duyệt | Mở | GĐ4 | M16 | Sau |
| 27 | Trial, Ads | Mở | GĐ5 | M17, M18 | Sau |
| 28 | Pháp lý, Release QG, tên thương mại | Mở | GĐ6; chặn phát hành công khai | M21, M22 | Sau |

### 8.4 Phân loại lại
| Nhóm | Số | Mục (theo # ở 8.3) |
|---|---|---|
| Đã đóng | 2 | #2; #5 (cho GĐ1, phần GĐ2 còn mở) |
| Thiết kế nháp với giả định, không chốt màn | 10 | #1, 3, 4, 6, 7, 8, 9, 10, 12, 15 |
| Cần PO xác nhận trước khi chốt màn | 1 | #11 (nội dung video) |
| Trước triển khai | 7 | #13, 14, 16, 17, 18, 19, 20 |
| Chuyển giai đoạn sau | 8 | #21–28 |

**Real Blocker = 0.** Không màn nào dừng toàn bộ công việc.

### 8.5 Quyết định thật sự cần Product Owner (rút gọn)
1. Duyệt hoặc đổi **ngưỡng hoạt động quá ngắn** (#1).
2. Xác nhận **nội dung và ngôn ngữ chữ trong 3 video onboarding** (#11).
3. Chốt **tập trường thông tin cá nhân** và khoảng hợp lệ (#7).
4. Chốt **điều kiện Trong nhà ước tính hợp lý** (#6) và **ngưỡng Auto Pause** (#4).
5. Xóa **vĩnh viễn hay khôi phục** (#15).
6. **Đồng ý và pháp lý** cho đo lường (#17); các mục trước triển khai còn lại (#13, 14, 16, 18, 19, 20).

### 8.6 Kết quả sau cập nhật
| Phạm vi | Kết quả (đề xuất AI) |
|---|---|
| Yêu cầu tổng thể | **PASS WITH CONDITIONS** (không đổi) |
| Core Tracking | **PASS WITH CONDITIONS** (không đổi); đủ điều kiện chuẩn bị UI/UX Design Context với các giả định ghi rõ |

Số liệu sau R8: FR độc lập 201 (Confirmed 131, Proposed 44, Pending 26); GĐ1 102 FR (Confirmed 65, Proposed 32, Pending 5); BR 97 (Approved 51, Proposed 25, Pending 21); AC GĐ1 76, trong đó 31 còn phụ thuộc quyết định. Số liệu mục 2 là V0.1.

---
*Hết Requirement Quality Gate V0.2. Không ghi nhận Human Approval cho nội dung chưa được xác nhận.*

## 9. Cập nhật V0.3 – quyết định R9 (chuyển sang Architecture)

### 9.1 Phạm vi chấp nhận
Product Owner chấp nhận chuyển sang Architecture với kết quả **PASS WITH CONDITIONS**. **Chỉ cho phép tiếp tục thiết kế kiến trúc**; **không** đồng nghĩa mọi FR, BR, AC, NFR Pending/Proposed đã được phê duyệt để code. Mục 1–8 giữ nguyên làm lịch sử.

### 9.2 Quyết định R9 đã ghi nhận
| Quyết định | Tác động |
|---|---|
| Giữ 3 video onboarding; thêm lớp văn bản đa ngôn ngữ, nút Tiếp tục/Bỏ qua/Bắt đầu, chỉ báo trang; chưa xác nhận nội dung video | FR-M01-02 Confirmed; #3, #11 còn phần mở |
| Splash dùng `img_logo.png` | Không đổi |
| Dưới 60 giây hoặc Ngoài trời đo được dưới 100 m: cảnh báo, vẫn cho lưu; ngưỡng ban đầu, đánh giá lại khi kiểm thử; không áp dụng quãng đường cho Trong nhà/thiếu GPS | FR-M03-15, BR-AL-07 → Confirmed/Approved; **đóng #1** |
| Thông tin cá nhân: chỉ trường cần thiết, cho phép bỏ qua và bổ sung sau; khoảng hợp lệ phải đề xuất có căn cứ | FR-M05-11; #7 còn khoảng giá trị |
| Trong nhà không GPS; cảm biến khi phù hợp; không đo được thì chỉ ghi dữ liệu khả dụng | Giữ R7/R8; #6 còn điều kiện kỹ thuật (Architecture + kiểm thử) |
| Auto Pause mặc định tắt; ngưỡng qua đánh giá và kiểm thử | FR-M03-11; #4 chuyển sang kiểm thử |
| Xóa hoạt động có xác nhận, cập nhật thống kê và dữ liệu liên quan; không thùng rác ở bản đầu; chi tiết xóa đồng bộ/bản sao/bài đăng phải đặc tả | FR-M04-10, BR-HI-04 Approved; **đóng #15**; BR-HI-08 mới (Pending) |
| Không bắt buộc ảnh UI riêng cho Loading/Empty/Error/Validation/Dialog nếu đã có đặc tả rõ | Cập nhật `ui-gap-report.md`; **không coi gap là hoàn thành** |
| Ẩn chức năng chưa triển khai | Giữ R5/R6 |
| Technology Direction (Flutter, Android first, Firebase Auth, Cloud Firestore, offline-first) | Ghi ở `docs/decisions/technology-constraints.md`; không đổi phạm vi sản phẩm |

### 9.3 Điều kiện còn tồn tại
Mọi điều kiện ở mục 8.5 còn nguyên, trừ #1 và #15 đã đóng. Còn mở trước thiết kế UI chốt: nội dung video (#11), trường và khoảng hợp lệ thông tin cá nhân (#7), điều kiện Trong nhà (#6), ngưỡng Auto Pause (#4, qua kiểm thử). Còn mở trước triển khai: các mục #13, 14, 16–20.

### 9.4 Số liệu sau R9
FR độc lập 201 (Confirmed 132, Proposed 43, Pending 26); GĐ1 102 (Confirmed 66, Proposed 31, Pending 5). BR 98 (Approved 53, Proposed 23, Pending 22). AC GĐ1 76, trong đó 31 còn phụ thuộc quyết định.

### 9.5 Kết quả
Tổng thể và Core Tracking: **PASS WITH CONDITIONS** (đề xuất AI; không đổi). Không ghi nhận Human Approval ngoài phạm vi 9.1.

---
*Hết Requirement Quality Gate V0.3.*
