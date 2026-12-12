# Spec – Outdoor Tracking

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M03 |
| **Implementation Readiness** | **Technical Spike Required** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (15): 8 Confirmed, 6 Proposed, 1 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M03-01 | Chọn loại hoạt động | Confirmed | — |
| FR-M03-02 | Chọn chế độ Ngoài trời / Trong nhà | Confirmed | RE-7 |
| FR-M03-03 | Trạng thái GPS trước khi bắt đầu | Proposed | OD-02 |
| FR-M03-04 | Luyện tập tự do | Confirmed | RE-18 |
| FR-M03-05 | Tùy chọn trước khi chạy | Proposed | RE-13 |
| FR-M03-06 | Đếm ngược | Proposed | — |
| FR-M03-07 | Bắt đầu ghi Ngoài trời | Confirmed | — |
| FR-M03-08 | Hiển thị số liệu trực tiếp | Confirmed | — |
| FR-M03-13 | Khóa màn hình ứng dụng | Proposed | — |
| FR-M03-25 | Mất Internet | Confirmed | — |
| FR-M03-26 | Một phiên ghi tại một thời điểm | Proposed | — |
| FR-M03-27 | Pace và tốc độ theo hoạt động | Confirmed | — |
| FR-M03-28 | Thời gian di chuyển và tổng thời gian | Confirmed | — |
| FR-M03-29 | Điểm GPS không hợp lệ | Pending | RE-9 |
| FR-M03-31 | Thiết bị thiếu GPS hoặc cảm biến | Proposed | — |

## 3. Business Rules liên quan (10)
- **Approved** (6): BR-AL-10, BR-AL-11, BR-DM-02, BR-DM-03, BR-GM-05, BR-GS-02
- **Proposed/Pending – không được coi là chốt** (4): BR-AL-01 (Proposed), BR-AL-02 (Proposed), BR-GM-01 (Proposed), BR-GM-03 (Pending)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (14)
AC-14, AC-15, AC-16, AC-17, AC-18, AC-19, AC-20, AC-21, AC-22, AC-27, AC-37, AC-38, AC-40, AC-63
Phụ thuộc quyết định chưa đóng: AC-18, AC-37. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-PF-02, NFR-PF-03, NFR-GA-01, NFR-GA-02, NFR-GA-04, NFR-BC-01, NFR-BG-01, NFR-BG-02, NFR-OF-01, NFR-OF-02 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-06 (Chọn hoạt động: Thiết kế một phần), SCR-07 (Chuẩn bị ghi: Thiết kế một phần), SCR-08 (Đếm ngược: Đã có thiết kế), SCR-09 (Đang ghi Ngoài trời: Đã có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-002, ADR-004, ADR-006, ADR-008, ADR-009, ADR-010 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M03-01, FR-M03-02, FR-M03-04, FR-M03-07, FR-M03-08, FR-M03-25, FR-M03-27, FR-M03-28

## 10. Open Questions / điều chưa chốt
- Điểm GPS không hợp lệ (FR-M03-29) còn Pending
- Auto Pause: ngưỡng xác định qua kiểm thử
FR chưa Confirmed: FR-M03-03, FR-M03-05, FR-M03-06, FR-M03-13, FR-M03-26, FR-M03-29, FR-M03-31.

## 11. Technical Risks
Ghi nền không tin cậy trên một số hãng; pin; nhiễu GPS; hiệu năng ghi lô.

## 12. Testing Requirements
Unit: bộ lọc, chỉ số bằng tuyến mẫu; integration với GPS giả; **thiết bị thật S-01, S-02, S-04, S-07, S-08**.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Technical Spike Required**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
