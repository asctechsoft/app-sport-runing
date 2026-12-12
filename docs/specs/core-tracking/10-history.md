# Spec – History

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M04 |
| **Implementation Readiness** | **Ready with Conditions** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (11): 9 Confirmed, 2 Proposed, 0 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M04-01 | Danh sách lịch sử theo tháng | Confirmed | — |
| FR-M04-02 | Thẻ hoạt động | Confirmed | — |
| FR-M04-03 | Lọc lịch sử | Confirmed | OD-18 (tiêu chí) |
| FR-M04-04 | Trạng thái chưa có dữ liệu | Confirmed | — |
| FR-M04-05 | Trạng thái loading và lỗi | Proposed | — |
| FR-M04-06 | Sắp xếp | Proposed | — |
| FR-M04-07 | Xem chi tiết hoạt động | Confirmed | U-21 |
| FR-M04-08 | Sửa tên | Confirmed | — |
| FR-M04-09 | Sửa ghi chú | Confirmed | — |
| FR-M04-10 | Xóa hoạt động | Confirmed | RE-19 (xóa đồng bộ/bản sao/bài đăng) |
| FR-M04-11 | Hệ quả của sửa/xóa lên thống kê | Confirmed | RE-19 |

## 3. Business Rules liên quan (9)
- **Approved** (4): BR-GS-06, BR-HI-03, BR-HI-04, BR-HI-07
- **Proposed/Pending – không được coi là chốt** (5): BR-HI-01 (Proposed), BR-HI-02 (Proposed), BR-HI-06 (Proposed), BR-HI-08 (Pending), BR-IN-04 (Proposed)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (7)
AC-43, AC-44, AC-45, AC-46, AC-47, AC-48, AC-49
Phụ thuộc quyết định chưa đóng: AC-44, AC-48. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-PF-04, NFR-SC-01, NFR-DI-01, NFR-OF-01 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-19 (Lịch sử: Đã có thiết kế), SCR-20 (Lịch sử – trống: Đã có thiết kế), SCR-21 (Bộ lọc lịch sử: Chưa có thiết kế), SCR-22 (Chọn tháng: Thiết kế một phần), SCR-23 (Chi tiết hoạt động: Chưa có thiết kế), SCR-24 (Sửa tên và ghi chú: Chưa có thiết kế), SCR-25 (Hộp thoại xác nhận xóa: Chưa có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-006, ADR-018 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M04-01, FR-M04-02, FR-M04-03, FR-M04-04, FR-M04-07, FR-M04-08, FR-M04-09, FR-M04-10, FR-M04-11

## 10. Open Questions / điều chưa chốt
- Chi tiết xóa đồng bộ/bản sao/bài đăng (RE-19, BR-HI-08) là việc của GĐ3–4; GĐ1 chỉ xóa cục bộ
- SCR-21, 23, 24, 25 chưa có ảnh thiết kế
FR chưa Confirmed: FR-M04-05, FR-M04-06.

## 11. Technical Risks
Hiệu năng danh sách lớn; thống kê không cập nhật sau sửa/xóa.

## 12. Testing Requirements
Unit/DAO test thống kê sau xóa; widget test danh sách trống/lỗi; thử 10.000 hoạt động.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Ready with Conditions**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
