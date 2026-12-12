# Spec – Home

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M06 |
| **Implementation Readiness** | **Ready with Conditions** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (8): 6 Confirmed, 2 Proposed, 0 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M06-01 | Điều hướng chính GĐ1 | Confirmed | U-19 |
| FR-M06-02 | Home tối thiểu | Confirmed | U-19 |
| FR-M06-03 | Thẻ bắt đầu hoạt động | Confirmed | — |
| FR-M06-04 | Hoạt động gần nhất | Confirmed | — |
| FR-M06-05 | Ẩn mục GĐ2 | Confirmed | — |
| FR-M06-06 | Nút Chạy trung tâm | Proposed | — |
| FR-M06-07 | Luồng GĐ1 trọn vẹn | Confirmed | — |
| FR-M06-08 | Loading và lỗi Home | Proposed | — |

## 3. Business Rules liên quan (0)
- **Approved** (0): —
- **Proposed/Pending – không được coi là chốt** (0): —
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (5)
AC-61, AC-62, AC-63, AC-64, AC-65
Phụ thuộc quyết định chưa đóng: —. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-PF-01 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-05 (Trang chủ GĐ1 (tối thiểu): Thiết kế một phần)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-005, ADR-007 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M06-01, FR-M06-02, FR-M06-03, FR-M06-04, FR-M06-05, FR-M06-07

## 10. Open Questions / điều chưa chốt
- Home GĐ1 chỉ thiết kế một phần; mục GĐ2 phải ẩn (FR-M06-05)
FR chưa Confirmed: FR-M06-06, FR-M06-08.

## 11. Technical Risks
Ẩn đúng tính năng chưa triển khai theo cờ giai đoạn.

## 12. Testing Requirements
Widget test: không hiện mục GĐ2+; trạng thái trống/lỗi.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Ready with Conditions**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
