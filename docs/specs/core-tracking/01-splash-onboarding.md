# Spec – Splash & Onboarding

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | M01 |
| **Implementation Readiness** | **Ready with Conditions** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (7): 2 Confirmed, 4 Proposed, 1 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-M01-01 | Hiển thị Splash | Proposed | RE-15, OD-10 |
| FR-M01-02 | Onboarding lần đầu | Confirmed | OD-10 (bố cục); RE-13 (nội dung video) |
| FR-M01-03 | Không lặp onboarding | Proposed | OD-10 |
| FR-M01-04 | Nội dung onboarding phù hợp build | Proposed | RE-15 |
| FR-M01-05 | Ngôn ngữ onboarding | Pending | RE-13, OD-09 |
| FR-M01-06 | Không yêu cầu đăng nhập | Confirmed | — |
| FR-M01-07 | Điều hướng sau onboarding | Proposed | RE-15 |

## 3. Business Rules liên quan (3)
- **Approved** (2): BR-AL-11, BR-LC-02
- **Proposed/Pending – không được coi là chốt** (1): BR-LC-07 (Pending)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (7)
AC-01, AC-02, AC-03, AC-04, AC-05, AC-06, AC-08
Phụ thuộc quyết định chưa đóng: AC-01, AC-02, AC-03, AC-04, AC-05, AC-06. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-PF-01, NFR-LZ-01, NFR-AX-01 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-01 (Splash: Thiết kế một phần), SCR-02 (Onboarding 1: Thiết kế một phần), SCR-03 (Onboarding 2: Thiết kế một phần), SCR-04 (Onboarding 3 (Bắt đầu): Thiết kế một phần)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-005, ADR-007, ADR-016 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-M01-02, FR-M01-06

## 10. Open Questions / điều chưa chốt
- Nội dung hình và chữ trong 3 video chưa xác nhận (RE-13); chưa xem video
- Bố cục lớp văn bản/chỉ báo trang chưa có thiết kế (G-22)
FR chưa Confirmed: FR-M01-01, FR-M01-03, FR-M01-04, FR-M01-05, FR-M01-07.

## 11. Technical Risks
Video onboarding phát được trên thiết bị yếu; lớp văn bản 9 ngôn ngữ dài chữ.

## 12. Testing Requirements
Widget test: 3 trang, nút Tiếp tục/Bỏ qua/Bắt đầu, không lặp lần sau; chạy thật trên thiết bị thấp cấp.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Ready with Conditions**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
