# Business Context Quality Gate – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V1.1** (kế thừa V1.0, V0.3); **phụ lục V1.2 ở mục 8** (nội dung V1.1 giữ nguyên) |
| Đối tượng đánh giá | `business-context.md` V1.1, `open-questions.md` V1.1, `docs/design/` (39 tệp) |
| Người đánh giá | AI (Senior BA) – **đề xuất**; Product Owner phê duyệt kết quả cuối |
| Bộ tiêu chí | **13 tiêu chí của V0.3, giữ nguyên tên và thứ tự; không thêm, bớt hay đổi nghĩa để đạt PASS** |
| Kết quả đề xuất | **PASS WITH CONDITIONS** |
| **Human Approval** | **ĐÃ PHÊ DUYỆT** bởi Product Owner, ngày 2026-12-11 (xem mục 0) |
| **Trạng thái Business Context** | **HOÀN THÀNH – sẵn sàng chuyển sang Requirement Engineering** (baseline V1.1) |
| Đề xuất | **Đóng Business Context** và bàn giao sang Requirement Engineering (mục 6); không còn vấn đề chặn toàn bộ Requirement Engineering |

Ký hiệu: ✅ đạt · ⚠️ đạt một phần · ❌ chưa đạt.

## 0. Human Approval

| Mục | Giá trị |
|---|---|
| Người phê duyệt | Product Owner (Human) |
| Ngày | 2026-12-11 |
| Đối tượng phê duyệt | Kết quả Quality Gate V1.1: **PASS WITH CONDITIONS** (10 ✅ · 3 ⚠️ · 0 ❌), theo đánh giá cuối cùng đã được review |
| Phạm vi phê duyệt | Bao gồm **các điều kiện chuyển tiếp còn tồn tại** (mục 5) và các hạng mục Deferred to RE / Deferred to Later |
| Kết quả | Giai đoạn Business Context **đã hoàn thành**; **sẵn sàng chuyển sang Requirement Engineering** |

**Điều kiện chuyển tiếp còn tồn tại (đã được phê duyệt kèm theo, chưa được giải quyết):**
1. RE-9: ràng buộc quyền riêng tư, GPS, dữ liệu sức khỏe, pháp lý xác định ngay từ đầu RE và Architecture.
2. RE-16: PO duyệt/điều chỉnh Home tối thiểu và Thông tin cá nhân GĐ1 trước build nội bộ GĐ1.
3. L-4: chỉ định người phụ trách pháp lý; xác minh pháp lý trước phát hành.
4. PND-1: lịch kiểm chứng giả thuyết H-1…H-7.
5. L-5, L-3, L-6: spec Ads (trước GĐ5), Release Quality Gate (trước GĐ6), tên thương mại (trước phát hành).

**Phê duyệt không có nghĩa:** các giả thuyết H-1…H-7 đã được kiểm chứng; pháp lý đã tuân thủ; các hạng mục [AI] chưa duyệt đã có hiệu lực; Requirement Engineering đã bắt đầu. Việc bắt đầu Requirement Engineering là bước tiếp theo, thực hiện khi PO yêu cầu.

## 1. Kết quả tổng hợp

| # | Tiêu chí (V0.3) | V0.3 | V1.0 | **V1.1** |
|---|---|---|---|---|
| 1 | Product Overview rõ và phân biệt nguồn | ✅ | ✅ | ✅ |
| 2 | Business Problem và Goal được Human xác nhận | ⚠️ | ✅ | ✅ |
| 3 | Target Users và Pain Points có căn cứ | ❌ | ⚠️ | ⚠️ |
| 4 | Value Proposition rõ | ⚠️ | ✅ | ✅ |
| 5 | Scope đã chốt, có ranh giới | ⚠️ | ⚠️ | ✅ |
| 5a | Mô hình kinh doanh và gói đã chốt | ✅ | ✅ | ✅ |
| 6 | Stakeholder và người quyết định xác định | ⚠️ | ⚠️ | ⚠️ |
| 7 | Success Metrics có định nghĩa và đo được | ⚠️ | ⚠️ | ⚠️ |
| 8 | Assumptions, Constraints, Rủi ro minh bạch | ✅ | ✅ | ✅ |
| 9 | Không có mâu thuẫn nội bộ | ✅ | ⚠️ | ✅ |
| 10 | Câu hỏi mở được quản lý, phân loại | ✅ | ✅ | ✅ |
| 11 | Tôn trọng ràng buộc giai đoạn | ✅ | ✅ | ✅ |
| 12 | Truy vết quyết định về nguồn | ✅ | ✅ | ✅ |

**V1.1: 10 ✅ · 3 ⚠️ · 0 ❌** (V1.0: 8/5/0; V0.3: 7/5/1). Hai tiêu chí tăng (5, 9) vì quyết định R4 giải quyết các điểm đã làm chúng giảm ở V1.0. Không đổi tiêu chí.

## 2. Bằng chứng từng tiêu chí

### 1. Product Overview rõ và phân biệt nguồn – ✅
- `business-context.md` mục 0.2: nhãn [PROVIDED][R1–R4][UI][AI].
- Mục 1: 17 năng lực, mỗi dòng ghi trạng thái và nguồn; các mục R4 ghi rõ.

### 2. Business Problem và Goal được Human xác nhận – ✅ (có lưu ý)
- R3 và R4: Problem/Goal giữ **Approved Assumption** (mục 3, 4). G-4 và G-5 **Decided**.
- **Lưu ý:** "được xác nhận" là Human chấp nhận làm cơ sở; **chưa kiểm chứng thực tế** (H-1).

### 3. Target Users và Pain Points có căn cứ – ⚠️
- Căn cứ duy nhất là sự chấp nhận của Human (R3, R4: giữ Approved Assumption).
- Không có nghiên cứu người dùng, dữ liệu thị trường (H-2, H-3 chưa kiểm chứng). Lịch kiểm chứng là PND-1.
- **Không nâng lên ✅** vì các giả thuyết chưa được xác minh; R4 cũng yêu cầu giữ nguyên trạng thái này.

### 4. Value Proposition rõ – ✅
- Mục 7: một câu định vị, Human chấp nhận (R3); nhất quán với năng lực mục 1. Hiệu quả chưa kiểm chứng (H-4).

### 5. Scope đã chốt, có ranh giới – ✅ (nâng từ ⚠️)
- Mục 8.1: **In Scope / Out of Scope / Future Roadmap** được phân loại rõ.
  - Out of Scope: xe máy; dinh dưỡng (phiên bản hiện tại).
  - Future Roadmap: dinh dưỡng; iOS.
- Mục 8.3: ánh xạ chức năng theo 6 giai đoạn, gồm các thay đổi R4 (cân nặng GĐ2; giao diện và 9 ngôn ngữ GĐ1; Splash dùng `img_logo.png`).
- Mục 8.8: 35 màn + 3 video + 1 logo; 12+13+2+5+1+2 = 35.
- Ba điểm làm tiêu chí giảm ở V1.0 (OQ-22) và OQ-23, OQ-24 đã **Decided** (R4).
- **Lưu ý:** Home tối thiểu và Thông tin cá nhân ở GĐ1 là **đề xuất của AI chưa được duyệt** (mục 8.5), được tách riêng và không tính là phạm vi đã chốt. Thiếu Ads spec, tiêu chí Release Quality Gate, và chi tiết Splash/onboarding là chi tiết đặc tả đã chuyển RE/Later, không phải ranh giới phạm vi.

### 5a. Mô hình kinh doanh và gói đã chốt – ✅
- R1/R2: Ads + IAP; 3 gói; 39.000đ/tháng; năm giảm 30%, tham chiếu 327.600đ; giá theo thị trường.
- Màn Premium mới khớp (39.000đ; 327.600đ gạch 468.000đ; 27.300đ/tháng = 327.600 ÷ 12).
- Cơ chế trial/gia hạn → RE-1; spec Ads → L-5.

### 6. Stakeholder và người quyết định xác định – ⚠️
- Product Owner: Decided (R2).
- **Chưa có:** người phụ trách pháp lý/quyền riêng tư; nhân sự vận hành quản trị cộng đồng; tên các vai trò kiến trúc/UI/UX (`business-context.md` mục 9, 12). Người chịu trách nhiệm ở mục 12 là **đề xuất theo vai trò**, chưa được PO chỉ định.
- Không chặn RE; pháp lý là điều kiện bắt buộc trước phát hành (L-4).

### 7. Success Metrics có định nghĩa và đo được – ⚠️
- North Star Decided (R2).
- **Chưa có:** định nghĩa "buổi hoàn thành", "người dùng hoạt động" (RE-2, theo R3 chuyển RE); ngưỡng (L-2, theo quyết định chưa có căn cứ).
- Bằng chứng khó đo: X-4 (4/5 hiển thị 76%; "buổi tập" lẫn "ngày vận động"), X-6 (hai loại thời lượng).
- Đây là phần Human đã chủ động giao cho RE nên không bị coi là sót, nhưng tiêu chí "có định nghĩa và đo được" **chưa đạt hoàn toàn**.

### 8. Assumptions, Constraints, Rủi ro minh bạch – ✅
- Mục 11: 11 ràng buộc (C-1…C-11); 7 giả thuyết chưa kiểm chứng (H-1…H-7) kèm cách kiểm chứng; 11 rủi ro (R-1…R-11), trong đó R-9, R-10, R-11 mới do R4.
- C-4: không tuyên bố tuân thủ pháp lý khi chưa xác minh.

### 9. Không có mâu thuẫn nội bộ – ✅ (nâng từ ⚠️)
- **Quyết định với quyết định:** R4 thay thế R2 ở phần ngôn ngữ; việc thay thế được ghi rõ trong mục 1 (dòng 15), mục 13, và `open-questions.md` OQ-02, OQ-11, OQ-22. Kiểm tra bằng tìm kiếm văn bản: các chỗ còn nhắc "EN+VI/tiếng Anh + Việt" đều nằm trong lịch sử quyết định.
- **Thiết kế với quyết định:** X-1, X-2, X-3, X-7 đã được R4 giải quyết (thiết kế cần điều chỉnh: U-14, U-16, U-20).
- **Còn lại, đã ghi nhận và giao chủ xử lý, không phải mâu thuẫn giữa các quyết định:** X-4, X-5, X-6, X-8; U-17 (hai thiết kế Tiến độ khác nhau). Các mục này thuộc về chi tiết thiết kế/đặc tả, được giao RE (RE-1, RE-2, RE-4, RE-11).
- **Giới hạn:** bằng chứng dựa trên rà soát văn bản và rà soát ảnh; không có công cụ tự động kiểm tra tính nhất quán.

### 10. Câu hỏi mở được quản lý, phân loại – ✅
- `open-questions.md`: 24 câu hỏi (OQ-01…OQ-24), bảng tổng hợp theo 5 trạng thái.
- Còn Pending chỉ PND-1 (không chặn). Deferred to RE: RE-1…RE-17; Deferred to Later: L-1…L-7; mỗi mục có người chịu trách nhiệm (đề xuất) và điều kiện (`business-context.md` mục 12).

### 11. Tôn trọng ràng buộc giai đoạn – ✅
- Tìm kiếm trong 3 tài liệu: không có tên công nghệ, CSDL, API, mã nguồn.
- Không có tệp mã nguồn trong repo (kiểm tra bằng tìm tệp theo đuôi `.py .dart .js .kt`).
- `git status`: chỉ có `docs/` chưa theo dõi; 1 commit ("first commit"); không push.
- Chưa tạo PRD; chưa chuyển sang Requirement Engineering (C-9).
- Không mở rộng phạm vi: dinh dưỡng được đưa vào Future Roadmap thay vì phạm vi; các đề xuất AI (Home tối thiểu, Thông tin cá nhân) được gắn nhãn chưa duyệt.

### 12. Truy vết quyết định về nguồn – ✅
- `business-context.md` mục 13: lịch sử Brief → R1 → R2 → R3 → R4.
- `open-questions.md`: mỗi câu có "Lịch sử", "Trạng thái"; quyết định bị thay thế (EN+VI) vẫn được giữ trong lịch sử.
- Mỗi quan sát thiết kế gắn tên tệp.

## 3. Giới hạn của lần đánh giá
1. R4 **không bổ sung thiết kế mới**. Kiểm tra lại thư mục: 39 tệp (36 PNG + 3 MP4), thời gian sửa đổi mới nhất 10:12, không có tệp mới sau lần rà V1.0.
2. Video onboarding: chỉ lấy 5 khung hình mỗi video; không có âm thanh.
3. Thiết kế chỉ là ảnh rời, không có luồng điều hướng; thứ tự màn là suy luận.
4. Dữ liệu minh họa trong ảnh (km, bước, tên người) không phải dữ liệu thật.
5. Người chịu trách nhiệm ở mục 12 `business-context.md` là đề xuất theo vai trò.
6. **Giả thuyết H-1…H-7 chưa được xác minh; không có tiêu chí nào đánh dấu chúng là đã xác minh.**

## 4. Vấn đề còn chặn Requirement Engineering
**Không còn vấn đề nào chặn toàn bộ Requirement Engineering.**

Tình trạng các vấn đề từng được xếp vào nhóm chặn:
| Vấn đề V1.0 | Kết quả V1.1 |
|---|---|
| BLK-1 (OQ-22: ngôn ngữ, dinh dưỡng/cân nặng, giao diện) | **Đã giải quyết** bằng R4 |
| OQ-23 Splash | **Đã giải quyết** ở mức tài nguyên; chi tiết: RE-15 |
| OQ-24 Tên | **Đã giải quyết**; tên thương mại: L-6 |

## 5. Điều kiện của PASS WITH CONDITIONS
| # | Điều kiện | Thời điểm | Chặn RE? |
|---|---|---|---|
| 1 | Ràng buộc quyền riêng tư, GPS, dữ liệu sức khỏe (gồm cân nặng), pháp lý được xác định **ngay từ đầu RE và Architecture** (RE-9) | Ngay khi bắt đầu RE | Không; là nội dung RE |
| 2 | PO duyệt hoặc điều chỉnh đề xuất Home tối thiểu GĐ1 và Thông tin cá nhân (RE-16) | Trước build nội bộ GĐ1 | Không |
| 3 | PO chỉ định người phụ trách pháp lý; xác minh pháp lý đầy đủ trước phát hành (L-4) | Chỉ định sớm; xác minh trước phát hành | Không; **chặn phát hành** |
| 4 | PO quyết định lịch kiểm chứng giả thuyết H-1…H-7 (PND-1) | Trước GĐ4 với H-3 | Không |
| 5 | Spec Ads (L-5) trước GĐ5; Release Quality Gate (L-3) trước GĐ6; tên thương mại (L-6) trước phát hành | Theo mốc | Không |

**Lý do PASS WITH CONDITIONS, không phải PASS:** 3 tiêu chí còn ⚠️ (3, 6, 7); giả thuyết nghiệp vụ chưa kiểm chứng; chưa có người phụ trách pháp lý và vận hành cộng đồng; chỉ số chưa đủ định nghĩa.
**Lý do không FAIL:** không có tiêu chí ❌; không có vấn đề chặn; quyết định cốt lõi đã chốt.

## 6. Đề xuất đóng Business Context và danh sách đầu vào bàn giao sang Requirement Engineering

> **Đề xuất [AI]:** đóng Business Context ở V1.1. **Product Owner đã phê duyệt (mục 0).** Danh sách bên dưới là baseline bàn giao. Requirement Engineering chưa bắt đầu; AI không tự chuyển bước.

### 6.1 Tài liệu đầu vào
| # | Tài liệu | Vai trò |
|---|---|---|
| 1 | `docs/requirements/business-context.md` V1.1 | Nguồn chính: phạm vi, ánh xạ, ràng buộc, giả thuyết, danh sách Deferred |
| 2 | `docs/requirements/open-questions.md` V1.1 | Lịch sử quyết định theo từng câu |
| 3 | `docs/requirements/business-context-gate.md` V1.1 | Kết quả Gate, điều kiện |
| 4 | `docs/design/` (35 màn + 1 logo + 3 video) | Tài nguyên thiết kế; **không** đồng nghĩa đã đặc tả |

### 6.2 Quyết định đã chốt RE phải tuân thủ (tóm tắt)
Hoạt động: chạy bộ, đi bộ, đạp xe (không xe máy). Trong nhà không GPS. Calo ước tính cho cả ba hoạt động. Đếm bước là chức năng riêng. Hai mục tiêu ngày vận động và buổi luyện tập tách biệt. Theo dõi cân nặng ở GĐ2; dinh dưỡng ngoài phạm vi. 9 ngôn ngữ + theo thiết bị. Light/Dark/System ở GĐ1. Km/mi, kg/lb, cm và ft/in. Ads + IAP (Free có Ads, Premium không Ads); giá năm tham chiếu 327.600đ, theo thị trường. Android trước. Cộng đồng có báo cáo/chặn/quản lý nội dung/quyền riêng tư; công cụ quản trị tối thiểu. 6 giai đoạn, build nội bộ mỗi giai đoạn, phát hành sau GĐ6 + Release Quality Gate. Tên dự án tạm Sport Running; không đổi tên thư mục/repository.

### 6.3 Hạng mục RE phải làm (nguồn: `business-context.md` mục 12.1)
**Nhóm cần bắt đầu ngay khi RE khởi động (liên quan GĐ1):**
RE-9 (ràng buộc quyền riêng tư/pháp lý), RE-2 (định nghĩa chỉ số luyện tập), RE-7 (Trong nhà), RE-4 (calo), RE-13 (9 ngôn ngữ), RE-14 (Light/Dark/System), RE-15 (Splash, onboarding), RE-16 (Home tối thiểu), RE-17 (đối tượng chi tiết).

**Nhóm theo giai đoạn:** RE-3, RE-10, RE-12 (GĐ2); RE-6 (GĐ3); RE-8 (GĐ4); RE-1, RE-5 (GĐ5); RE-11 (song song, UI Gap U-1…U-20).

### 6.4 Hạng mục chưa có đầu vào (RE không được tự giả định)
Spec Ads (L-5); tiêu chí Release Quality Gate (L-3); ngưỡng North Star (L-2); người phụ trách pháp lý (L-4); tên thương mại (L-6); lịch kiểm chứng giả thuyết (PND-1); thiết kế iOS (L-1).

### 6.5 Quy tắc bàn giao
1. Approved Assumption (H-1…H-7) **không phải sự thật đã kiểm chứng**; RE không dùng làm bằng chứng yêu cầu.
2. Có thiết kế hoặc tài nguyên không đồng nghĩa nghiệp vụ đã đặc tả.
3. Khi thiết kế mâu thuẫn quyết định, quyết định thắng (OQ-16).
4. Không bổ sung chức năng ngoài phạm vi đã chốt; dinh dưỡng và iOS thuộc Future Roadmap.
5. Đề xuất [AI] (Home tối thiểu, Thông tin cá nhân GĐ1, người chịu trách nhiệm theo vai trò, cách kiểm chứng giả thuyết) chỉ có hiệu lực khi PO duyệt.
6. Không tuyên bố tuân thủ pháp lý khi chưa xác minh.

## 7. Đề xuất kết quả cuối cùng

**PASS WITH CONDITIONS.** Đề xuất đóng Business Context V1.1 và bàn giao theo mục 6.

**Product Owner đã phê duyệt Quality Gate (mục 0). Business Context hoàn thành, baseline V1.1.** Chưa chuyển sang Requirement Engineering.

---

## 8. Phụ lục V1.2 – Đồng bộ baseline sau Human Review PRD

> Mục 0–7 là lịch sử V1.1 (commit `8dc7f88`), **không sửa**. Mục này chỉ ghi tác động của việc đồng bộ baseline lên V1.2.

### 8.1 Phạm vi thay đổi
`business-context.md` và `open-questions.md` lên V1.2 để phản ánh quyết định Human R5, R6 (chi tiết: `business-context.md` mục 14). Cả 7 đề xuất BCP trong PRD V0.2 đều nằm trong quyết định đã xác nhận và được áp dụng; không BCP nào bị loại vì vượt quyết định.

### 8.2 Đánh giá lại 13 tiêu chí (cùng bộ tiêu chí)
| # | V1.1 | V1.2 | Ghi chú |
|---|---|---|---|
| 1 | ✅ | ✅ | Mục 1 `business-context.md` thêm năng lực #18–#22 kèm nguồn [R5][R6] |
| 2 | ✅ | ✅ | Không đổi |
| 3 | ⚠️ | ⚠️ | H-1…H-7 vẫn **chưa kiểm chứng** |
| 4 | ✅ | ✅ | |
| 5 | ✅ | ✅ | In/Out/Future cập nhật; Home tối thiểu chuyển [AI] → Decided; chia sẻ ngoài vào Future Roadmap (L-8) |
| 5a | ✅ | ✅ | |
| 6 | ⚠️ | ⚠️ | Vẫn chưa chỉ định người phụ trách pháp lý, vận hành cộng đồng |
| 7 | ⚠️ | ⚠️ | Thêm yêu cầu đo lường xuyên suốt nhưng định nghĩa chỉ số (RE-2) và ngưỡng (L-2) vẫn chưa có |
| 8 | ✅ | ✅ | Thêm C-12, R-12; không bỏ giả thuyết/rủi ro nào |
| 9 | ✅ | ✅ | Đã đối chiếu với PRD; C-1, C-9 ghi chú trạng thái lịch sử |
| 10 | ✅ | ✅ | OQ-25…OQ-30; RE-1…RE-21; L-1…L-8 |
| 11 | ✅ | ✅ | Không công nghệ/CSDL/API/code |
| 12 | ✅ | ✅ | Mục 13 thêm R5, R6; mục 14 ghi từng thay đổi và nguồn |

**Kết quả: không đổi – 10 ✅ · 3 ⚠️ · 0 ❌ – PASS WITH CONDITIONS.** Không có vấn đề chặn.

### 8.3 Điều kiện chuyển tiếp sau V1.2
| Điều kiện (mục 5) | Trạng thái |
|---|---|
| RE-9 ngay từ đầu RE và Architecture | **Còn**; mở rộng theo PRD-11 |
| RE-16 duyệt Home tối thiểu | **Đã duyệt [R5]**; còn thiết kế màn (UI/UX) |
| L-4 chỉ định người phụ trách pháp lý; xác minh trước phát hành | **Còn**; thêm Privacy Policy, ToS |
| PND-1 lịch kiểm chứng giả thuyết | **Còn** |
| L-5, L-3, L-6 | **Còn** |

### 8.4 Lưu ý về phê duyệt
Phê duyệt Quality Gate ngày 2026-12-11 áp dụng cho **V1.1**. V1.2 chỉ ghi nhận quyết định Human, không làm đổi kết quả; **chưa có xác nhận Quality Gate riêng cho V1.2** và tài liệu này không ghi như đã có.

## 9. Phụ lục V1.3 – đồng bộ quyết định R7, R8

> Mục 0–8 giữ nguyên làm lịch sử, gồm Human Approval ngày 2026-12-11 cho V1.1. Phụ lục này không ghi nhận Human Approval mới cho V1.2 hoặc V1.3.

- Business Context hiện hành: **V1.3** (đồng bộ R7, mục 15 của `business-context.md`). Quyết định R8 (ba loại thời gian, hủy sau xác nhận, hoạt động quá ngắn, onboarding, lọc lịch sử, thông tin cá nhân không cần đăng nhập) ghi tại FR V0.3 và `requirement-quality-gate.md` mục 8, không làm đổi phạm vi, mô hình kinh doanh, 9 ngôn ngữ hay roadmap.
- 13 tiêu chí: kết quả **không đổi** (10 ✅ / 3 ⚠️ / 0 ❌, PASS WITH CONDITIONS). H-1…H-7 vẫn là giả định chưa kiểm chứng.
- Product Owner đã chấp nhận Business Context V1.2 và PRD V1.0 (PASS WITH CONDITIONS) ở bước R7; chấp nhận định hướng Requirement Package ở R8. Phạm vi chấp nhận: có điều kiện, theo `requirement-quality-gate.md` mục 8.1.
