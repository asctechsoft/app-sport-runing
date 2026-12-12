# Spec – Theme

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M05 |
| **Implementation Readiness** | **Ready with Conditions** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (2): 2 Confirmed, 0 Proposed, 0 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M05-09 | Chọn giao diện | Confirmed | RE-14, U-14 |
| FR-M05-10 | Giao diện mặc định | Confirmed | RE-14 |

## 3. Business Rules liên quan (1)
- **Approved** (1): BR-LC-04
- **Proposed/Pending – không được coi là chốt** (0): —
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (1)
AC-56
Phụ thuộc quyết định chưa đóng: AC-56. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-AX-01, NFR-CP-03 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-29 (Giao diện Light/Dark/System: Chưa có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-016 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M05-09, FR-M05-10

## 10. Open Questions / điều chưa chốt
- Không có ảnh Dark (G-01); token Dark chỉ là đề xuất, chưa duyệt
FR chưa Confirmed: —.

## 11. Technical Risks
Tương phản Dark; nhấp nháy khi khởi động.

## 12. Testing Requirements
Widget test Light/Dark/System; kiểm tra tương phản.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Ready with Conditions**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
