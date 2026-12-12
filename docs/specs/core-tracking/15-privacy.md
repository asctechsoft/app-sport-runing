# Spec – Privacy

| Mục | Giá trị |
|---|---|
| Giai đoạn | GĐ1 Core Tracking |
| Module nguồn | XM01 |
| **Implementation Readiness** | **Blocked** (chi tiết ở `../implementation-readiness.md`) |
| Phiên bản | V0.1 (2026-12-11), sinh từ dữ liệu FR V0.4, BR V0.3, AC V0.3, Design V0.2. **Không thay thế tài liệu nguồn** |
| Quy tắc | Đây là bản đồ đặc tả: ID dẫn về tài liệu nguồn; không lặp lại nội dung. Mâu thuẫn → theo thứ tự ở `../spec-index.md` mục 5 |

## 1. Scope
Phạm vi chức năng gồm các FR ở mục 2. Mọi thứ ngoài danh sách này **không** thuộc spec này. Chức năng GĐ2+ phải bị ẩn (FR-M06-05, R9).

## 2. Yêu cầu chức năng (10): 6 Confirmed, 2 Proposed, 2 Pending
Chi tiết trong `docs/requirements/functional-requirements.md` (tìm theo ID).
| FR | Tên | Trạng thái | Câu hỏi mở |
|---|---|---|---|
| FR-XM01-01 | Thu thập dữ liệu tối thiểu | Confirmed | RE-9 |
| FR-XM01-02 | Dữ liệu cá nhân lưu cục bộ ở GĐ1 | Confirmed | — |
| FR-XM01-03 | Mặc định riêng tư | Confirmed | — |
| FR-XM01-04 | Bảo vệ dữ liệu GPS và sức khỏe | Pending | RE-9 |
| FR-XM01-05 | Thông điệp quyền riêng tư tóm tắt | Proposed | RE-9 |
| FR-XM01-06 | Xóa dữ liệu trên thiết bị | Proposed | RE-9, OD-13 |
| FR-XM01-07 | Không tuyên bố tuân thủ pháp lý | Confirmed | L-4 |
| FR-XM01-08 | Yêu cầu quyền riêng tư xác định từ GĐ1 | Confirmed | RE-9, L-4 |
| FR-XM01-09 | Đo lường sản phẩm xuyên suốt | Pending | RE-21, OD-15 |
| FR-XM01-11 | Analytics không nhận dữ liệu GPS thô và sức khỏe | Confirmed | RE-9 |

## 3. Business Rules liên quan (10)
- **Approved** (7): BR-AL-09, BR-AS-04, BR-PV-01, BR-PV-03, BR-PV-04, BR-PV-05, BR-WT-03
- **Proposed/Pending – không được coi là chốt** (3): BR-PV-06 (Pending), BR-PV-07 (Pending), BR-PV-08 (Proposed)
Nguồn: `docs/business-rules/business-rules.md`.

## 4. Acceptance Criteria GĐ1 liên quan (8)
AC-30, AC-66, AC-67, AC-68, AC-69, AC-70, AC-71, AC-72
Phụ thuộc quyết định chưa đóng: AC-30, AC-68, AC-69, AC-70, AC-71, AC-72. Nguồn: `docs/requirements/acceptance-criteria.md`.

## 5. NFR liên quan
NFR-PR-01, NFR-PR-03, NFR-PR-04, NFR-PR-05, NFR-PR-06, NFR-PR-07, NFR-SE-01, NFR-SE-05, NFR-OB-03, NFR-OB-04 (`docs/requirements/non-functional-requirements.md`; đa số còn "Đề xuất" hoặc "Pending", ngưỡng đo chưa có).

## 6. UI Screen ID
SCR-32 (Giải thích quyền theo ngữ cảnh: Thiết kế một phần), SCR-33 (Xóa dữ liệu trên thiết bị: Chưa có thiết kế)
Đặc tả: `docs/design/screen-specifications.md`; gap: `docs/design/ui-gap-report.md` (16 gap P0 GĐ1 còn mở).

## 7. Architecture và ADR
ADR-014, ADR-015, ADR-018 (`docs/decisions/`). Tài liệu: `docs/architecture/app-architecture.md`, `activity-tracking-architecture.md`, `data-model.md`, `map-architecture.md` theo mục.

## 8. Dependency
Phụ thuộc: `core/platform`, `data/local` (Drift) và các module khác theo FR; chi tiết ở `docs/architecture/source-structure.md`. Không import chéo `data` của feature khác.

## 9. Approved Requirements (có thể triển khai khi readiness cho phép)
FR-XM01-01, FR-XM01-02, FR-XM01-03, FR-XM01-07, FR-XM01-08, FR-XM01-11

## 10. Open Questions / điều chưa chốt
- FR-XM01-04 (bảo vệ dữ liệu GPS/sức khỏe) và FR-XM01-09 (đo lường) còn Pending
- Mô hình đồng ý và xác minh pháp lý chưa làm (RE-9, L-4)
- Auto Backup của Android chưa quyết
FR chưa Confirmed: FR-XM01-04, FR-XM01-05, FR-XM01-06, FR-XM01-09.

## 11. Technical Risks
Rò rỉ tọa độ qua nhật ký/analytics; tuyên bố tuân thủ sai.

## 12. Testing Requirements
Script quét nhật ký tìm tọa độ; widget test mặc định riêng tư; rà soát danh mục sự kiện analytics.
Kiểm thử thiết bị thật không thể thay bằng giả lập (xem `docs/architecture/activity-tracking-architecture.md` mục 12).

## 13. Implementation Readiness
**Blocked**. Điều kiện cụ thể: xem mục 10 và `../implementation-readiness.md`.
