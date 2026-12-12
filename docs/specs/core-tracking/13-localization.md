# Spec – Localization

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M05, M01 |
| **Implementation Readiness** | **Ready with Conditions** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (4): 2 Confirmed, 1 Proposed, 1 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M05-06 | Chọn ngôn ngữ | Confirmed | RE-13 (bản dịch) |
| FR-M05-07 | Theo thiết bị | Confirmed | — |
| FR-M05-08 | Đổi ngôn ngữ áp dụng ngay | Proposed | — |
| FR-M01-05 | Ngôn ngữ onboarding | Pending | RE-13, OD-09 |

## 3. Business Rules liên quan (4)
- **Approved** (3): BR-LC-01, BR-LC-02, BR-LC-03
- **Proposed/Pending – không được coi là chốt** (1): BR-LC-07 (Pending)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (3)
AC-06, AC-54, AC-55
Phụ thuộc quyết định chưa đóng: AC-06. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-LZ-01, NFR-LZ-02, NFR-LZ-03, NFR-LZ-04 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-28 (Ngôn ngữ: Đã có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-016 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M05-06, FR-M05-07

## 10. Open Questions / điều chưa chốt
- Bản dịch 9 ngôn ngữ: ai dịch, quy trình duyệt (RE-13) chưa quyết
- FR-M01-05 Pending (ngôn ngữ onboarding)
FR chưa Confirmed: FR-M05-08, FR-M01-05.

## 11. Technical Risks
Chuỗi dài vỡ bố cục; thiếu chuỗi dịch.

## 12. Testing Requirements
Script kiểm tra thiếu khóa; widget test vài locale (dài/RTL nếu có trong danh sách).
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Ready with Conditions**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
