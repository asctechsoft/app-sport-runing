# Spec – GPS & Map

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M03 |
| **Implementation Readiness** | **Technical Spike Required** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (3): 1 Confirmed, 1 Proposed, 1 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M03-03 | Trạng thái GPS trước khi bắt đầu | Proposed | OD-02 |
| FR-M03-20 | Mất tín hiệu GPS khi đang ghi | Confirmed | — |
| FR-M03-29 | Điểm GPS không hợp lệ | Pending | RE-9 |

## 3. Business Rules liên quan (3)
- **Approved** (2): BR-GM-02, BR-GM-04
- **Proposed/Pending – không được coi là chốt** (1): BR-GM-03 (Pending)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (3)
AC-16, AC-36, AC-37
Phụ thuộc quyết định chưa đóng: AC-37. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-OF-02, NFR-GA-03, NFR-PF-03 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-12 (Mất GPS khi đang ghi (trạng thái): Chưa có thiết kế), SCR-09 (Đang ghi Ngoài trời: Đã có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-008, ADR-009, ADR-010 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M03-20

## 10. Open Questions / điều chưa chốt
- Google Maps: SKU và điều khoản caching/ngoại tuyến chưa xác minh
- Không có bản đồ ngoại tuyến ở GĐ1 (đã quyết R10)
FR chưa Confirmed: FR-M03-03, FR-M03-29.

## 11. Technical Risks
Chi phí/điều khoản Google; hiệu năng polyline dài; mất nền bản đồ không được dừng ghi.

## 12. Testing Requirements
Widget test MapView giả; **S-08** (mất mạng/nền bản đồ khi ghi), **S-09** (polyline 20.000 điểm).
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Technical Spike Required**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
