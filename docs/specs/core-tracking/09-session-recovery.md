# Spec – Session Recovery

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M03, M06, M02 |
| **Implementation Readiness** | **Technical Spike Required** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (6): 1 Confirmed, 4 Proposed, 1 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M03-21 | Tắt màn hình/khóa thiết bị khi đang ghi | Proposed | RE-9, OD-12 |
| FR-M03-22 | Ứng dụng chạy nền hoặc bị hệ điều hành dừng | Proposed | OD-04, OD-12 |
| FR-M03-23 | Khôi phục hoạt động chưa hoàn tất | Confirmed | OD-12 (giới hạn nền) |
| FR-M06-09 | Mở lại ứng dụng khi có phiên dở dang | Proposed | OD-04 |
| FR-M02-07 | Quyền khi ghi nền | Pending | RE-9, OD-12 |
| FR-M02-08 | Quyền bị thu hồi khi đang ghi | Proposed | — |

## 3. Business Rules liên quan (1)
- **Approved** (1): BR-AL-05
- **Proposed/Pending – không được coi là chốt** (0): —
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (5)
AC-12, AC-13, AC-39, AC-41, AC-42
Phụ thuộc quyết định chưa đóng: AC-13, AC-39, AC-41. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-BG-03, NFR-BG-04, NFR-RL-01 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-18 (Khôi phục hoạt động dở dang: Chưa có thiết kế), SCR-12 (Mất GPS khi đang ghi (trạng thái): Chưa có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-002, ADR-008, ADR-009 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M03-23

## 10. Open Questions / điều chưa chốt
- Hành vi Force Stop và báo thức chưa xác nhận
- Giới hạn nền (OD-12)
FR chưa Confirmed: FR-M03-21, FR-M03-22, FR-M06-09, FR-M02-07, FR-M02-08.

## 11. Technical Risks
Mất dữ liệu khi tiến trình bị kết thúc; không hứa phục hồi đầy đủ.

## 12. Testing Requirements
Integration: kill tiến trình giữa phiên rồi mở lại; thiết bị thật **S-06 (bắt buộc)** cùng S-01.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Technical Spike Required**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
