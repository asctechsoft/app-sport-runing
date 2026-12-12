# Spec – Activity Lifecycle

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M03 |
| **Implementation Readiness** | **Ready with Conditions** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (11): 7 Confirmed, 4 Proposed, 0 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M03-09 | Tạm dừng | Confirmed | — |
| FR-M03-10 | Tiếp tục | Confirmed | — |
| FR-M03-11 | Tự động tạm dừng | Confirmed | OD-03 (ngưỡng, kiểm thử) |
| FR-M03-12 | Kết thúc hoạt động | Proposed | — |
| FR-M03-14 | Hủy hoạt động | Confirmed | — |
| FR-M03-15 | Hoạt động quá ngắn | Confirmed | OD-01 (đánh giá lại khi kiểm thử) |
| FR-M03-16 | Màn hoàn thành | Confirmed | RE-4, OD-06 |
| FR-M03-17 | Lưu hoạt động | Confirmed | OD-14 |
| FR-M03-18 | Tên hoạt động mặc định | Proposed | OD-14 |
| FR-M03-24 | Lỗi khi lưu | Proposed | — |
| FR-M03-32 | Kiểm tra dữ liệu khi lưu | Proposed | OD-14 |

## 3. Business Rules liên quan (9)
- **Approved** (4): BR-AL-07, BR-AL-08, BR-AL-09, BR-AL-10
- **Proposed/Pending – không được coi là chốt** (5): BR-AL-01 (Proposed), BR-AL-03 (Proposed), BR-AL-04 (Proposed), BR-AL-06 (Proposed), BR-HI-05 (Proposed)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (12)
AC-18, AC-24, AC-25, AC-26, AC-28, AC-29, AC-30, AC-31, AC-32, AC-59, AC-66, AC-76
Phụ thuộc quyết định chưa đóng: AC-18, AC-25, AC-29, AC-30, AC-31, AC-76. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-RL-01, NFR-RL-04, NFR-DI-01 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-11 (Tạm dừng: Đã có thiết kế), SCR-13 (Hoàn thành buổi chạy (tóm tắt): Đã có thiết kế), SCR-14 (Lưu hoạt động: Đã có thiết kế), SCR-15 (Hộp thoại hoạt động quá ngắn: Chưa có thiết kế), SCR-16 (Hộp thoại xác nhận hủy hoạt động: Chưa có thiết kế), SCR-17 (Lỗi lưu hoạt động: Chưa có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-002, ADR-006, ADR-009 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M03-09, FR-M03-10, FR-M03-11, FR-M03-14, FR-M03-15, FR-M03-16, FR-M03-17

## 10. Open Questions / điều chưa chốt
- Hộp thoại chưa có ảnh: đặc tả văn bản được chấp nhận (R9) nhưng gap chưa đóng
- FR-M03-12 và -18, -24, -32 còn Proposed
FR chưa Confirmed: FR-M03-12, FR-M03-18, FR-M03-24, FR-M03-32.

## 11. Technical Risks
Mất dữ liệu khi lưu lỗi; tính sai ba loại thời gian.

## 12. Testing Requirements
Unit: máy trạng thái phiên (tạm dừng/tiếp tục/kết thúc/hủy); ngưỡng 60 giây/100 m (R9); widget test hộp thoại.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Ready with Conditions**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
