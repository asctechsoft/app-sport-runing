# Spec – Permissions

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M02 |
| **Implementation Readiness** | **Technical Spike Required** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (7): 6 Confirmed, 1 Proposed, 0 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M02-01 | Giải thích trước khi xin quyền | Confirmed | RE-9 |
| FR-M02-02 | Xin quyền vị trí | Confirmed | — |
| FR-M02-03 | Xin quyền hoạt động thể chất | Confirmed | — |
| FR-M02-04 | Xin quyền thông báo | Confirmed | — |
| FR-M02-05 | Xem trạng thái quyền và mở cài đặt hệ thống | Confirmed | — |
| FR-M02-06 | Xử lý từ chối quyền vị trí | Proposed | OD-11 |
| FR-M02-09 | Xin quyền theo ngữ cảnh | Confirmed | — |

## 3. Business Rules liên quan (2)
- **Approved** (1): BR-PV-02
- **Proposed/Pending – không được coi là chốt** (1): BR-GM-01 (Proposed)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (5)
AC-07, AC-08, AC-09, AC-10, AC-11
Phụ thuộc quyết định chưa đóng: —. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-PR-02 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-30 (Quyền truy cập: Đã có thiết kế), SCR-32 (Giải thích quyền theo ngữ cảnh: Thiết kế một phần)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-008, ADR-014 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M02-01, FR-M02-02, FR-M02-03, FR-M02-04, FR-M02-05, FR-M02-09

## 10. Open Questions / điều chưa chốt
- Quyền vị trí nền có cần hay không (FR-M02-07, OD-12) phụ thuộc kết quả S-01
FR chưa Confirmed: FR-M02-06.

## 11. Technical Risks
Cấp quyền khác nhau theo hãng/phiên bản Android; từ chối vĩnh viễn; Play yêu cầu khai báo.

## 12. Testing Requirements
Widget test luồng xin quyền theo ngữ cảnh; thử thật: cấp/từ chối/thu hồi trên Android 14, 15, 16.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Technical Spike Required**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
