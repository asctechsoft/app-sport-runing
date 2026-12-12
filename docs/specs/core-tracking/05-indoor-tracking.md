# Spec – Indoor Tracking

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M03, XM02 |
| **Implementation Readiness** | **Technical Spike Required** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (3): 2 Confirmed, 1 Proposed, 0 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M03-19 | Ghi nhận Trong nhà | Confirmed | RE-7 |
| FR-M03-30 | Trong nhà thiếu dữ liệu: chỉ ghi thời gian | Confirmed | — |
| FR-XM02-05 | Calo Trong nhà | Proposed | RE-4, RE-7 |

## 3. Business Rules liên quan (6)
- **Approved** (4): BR-IN-01, BR-IN-02, BR-IN-03, BR-IN-06
- **Proposed/Pending – không được coi là chốt** (2): BR-CAL-05 (Proposed), BR-IN-05 (Pending)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (3)
AC-33, AC-34, AC-35
Phụ thuộc quyết định chưa đóng: AC-33, AC-34. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-DI-05, NFR-OF-01 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-10 (Đang ghi Trong nhà: Chưa có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-009, ADR-017 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M03-19, FR-M03-30

## 10. Open Questions / điều chưa chốt
- Chưa có thiết kế SCR-10
- Điều kiện đo Trong nhà và calo Trong nhà (RE-7, RE-4) chưa chốt
FR chưa Confirmed: FR-XM02-05.

## 11. Technical Risks
Ước tính quãng đường Trong nhà có thể sai; không được bịa số liệu.

## 12. Testing Requirements
Unit: thiếu dữ liệu → '--'; thiết bị thật **S-03**.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Technical Spike Required**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
