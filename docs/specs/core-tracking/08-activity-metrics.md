# Spec – Activity Metrics

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | XM02, M03, M04 |
| **Implementation Readiness** | **Ready with Conditions** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (12): 9 Confirmed, 3 Proposed, 0 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-XM02-01 | Quãng đường | Confirmed | RE-7 |
| FR-XM02-02 | Thời gian | Confirmed | D-3 (chỉ cho 'buổi hoàn thành' GĐ2) |
| FR-XM02-03 | Pace và tốc độ | Confirmed | — |
| FR-XM02-04 | Calo ước tính | Confirmed | RE-4, OD-06 |
| FR-XM02-05 | Calo Trong nhà | Proposed | RE-4, RE-7 |
| FR-XM02-06 | Calo khi thiếu thông tin cá nhân | Confirmed | RE-20 |
| FR-XM02-07 | Hiển thị và làm tròn | Proposed | RE-13 |
| FR-XM02-08 | Dữ liệu đủ chi tiết cho phân tích nâng cao | Confirmed | RE-21 |
| FR-M03-27 | Pace và tốc độ theo hoạt động | Confirmed | — |
| FR-M03-28 | Thời gian di chuyển và tổng thời gian | Confirmed | — |
| FR-M04-12 | Hiển thị đơn vị | Confirmed | — |
| FR-M04-13 | Giá trị không khả dụng | Proposed | — |

## 3. Business Rules liên quan (14)
- **Approved** (8): BR-CAL-01, BR-CAL-02, BR-CAL-03, BR-DM-01, BR-DM-02, BR-DM-03, BR-DM-05, BR-IN-03
- **Proposed/Pending – không được coi là chốt** (6): BR-CAL-04 (Pending), BR-CAL-05 (Proposed), BR-CAL-06 (Proposed), BR-DM-04 (Proposed), BR-DM-06 (Proposed), BR-LC-06 (Proposed)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (12)
AC-21, AC-22, AC-23, AC-34, AC-35, AC-50, AC-51, AC-59, AC-73, AC-74, AC-75, AC-76
Phụ thuộc quyết định chưa đóng: AC-34, AC-74, AC-75, AC-76. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-GA-04, NFR-DI-02, NFR-DI-04, NFR-DI-05, NFR-LZ-03 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-09 (Đang ghi Ngoài trời: Đã có thiết kế), SCR-13 (Hoàn thành buổi chạy (tóm tắt): Đã có thiết kế), SCR-23 (Chi tiết hoạt động: Chưa có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-009, ADR-006 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-XM02-01, FR-XM02-02, FR-XM02-03, FR-XM02-04, FR-XM02-06, FR-XM02-08, FR-M03-27, FR-M03-28, FR-M04-12

## 10. Open Questions / điều chưa chốt
- Công thức calo chưa có nguồn đã rà soát (OD-06, RE-4) — **phần calo bị chặn**
- Làm tròn/hiển thị chỉ số: Proposed
FR chưa Confirmed: FR-XM02-05, FR-XM02-07, FR-M04-13.

## 11. Technical Risks
Công thức sai; pace nhảy; calo khi thiếu cân nặng.

## 12. Testing Requirements
Unit: bộ tuyến mẫu (kỳ vọng tính tay), đổi đơn vị không đổi dữ liệu gốc, '--' khi thiếu dữ liệu.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Ready with Conditions**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
