# Spec – Settings

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M05 |
| **Implementation Readiness** | **Ready with Conditions** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (7): 5 Confirmed, 2 Proposed, 0 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M05-01 | Màn Cài đặt rút gọn | Confirmed | U-19, U-22 |
| FR-M05-02 | Đơn vị khoảng cách | Confirmed | — |
| FR-M05-03 | Đơn vị cân nặng | Confirmed | — |
| FR-M05-04 | Đơn vị chiều cao | Confirmed | — |
| FR-M05-05 | Đơn vị mặc định lần đầu | Proposed | — |
| FR-M05-14 | Hoạt động không cần đăng nhập | Confirmed | — |
| FR-M05-15 | Xem lại onboarding | Proposed | OD-10 |

## 3. Business Rules liên quan (3)
- **Approved** (3): BR-AS-05, BR-DM-05, BR-LC-05
- **Proposed/Pending – không được coi là chốt** (0): —
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (5)
AC-51, AC-52, AC-53, AC-57, AC-60
Phụ thuộc quyết định chưa đóng: AC-57, AC-60. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-DI-02 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-26 (Cài đặt GĐ1: Thiết kế một phần), SCR-27 (Đơn vị đo: Đã có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-005, ADR-007 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M05-01, FR-M05-02, FR-M05-03, FR-M05-04, FR-M05-14

## 10. Open Questions / điều chưa chốt
- Xem lại onboarding (FR-M05-15) Proposed; ảnh nhắc đồng bộ giữa Cài đặt và mục tiêu GĐ2 sau
FR chưa Confirmed: FR-M05-05, FR-M05-15.

## 11. Technical Risks
Đơn vị mặc định theo locale; không đổi dữ liệu gốc.

## 12. Testing Requirements
Widget test đổi đơn vị; unit đổi đơn vị không mất dữ liệu.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Ready with Conditions**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
