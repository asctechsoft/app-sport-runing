# Spec Index – bản đồ tri thức dự án Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** (2026-12-11) |
| Mục đích | Điểm vào duy nhất để AI và người tìm đúng tài liệu cho một nhiệm vụ. **Không** lặp lại nội dung tài liệu nguồn |
| Cách dùng | Xác định task → tra mục 4 → đọc **chỉ** tài liệu liên quan → kiểm tra `implementation-readiness.md` |
| Trạng thái phê duyệt | Không có Gate cuối cùng nào được PO phê duyệt. Quyết định Human nằm ở `frozen-rules.md` |

## 1. Nguồn nghiệp vụ chính thức
| Tài liệu | Đường dẫn | Phiên bản | Trạng thái |
|---|---|---|---|
| Business Context | `docs/requirements/business-context.md` | V1.3 | Baseline V1.1 do PO duyệt (commit `8dc7f88`); V1.2–V1.3 đồng bộ R7 |
| PRD | `docs/requirements/PRD.md` | V1.1 | Đồng bộ quyết định R6–R7; Gate chưa phê duyệt cuối |
| Open Questions | `docs/requirements/open-questions.md` | V1.4 | Câu hỏi mở còn nguyên nếu chưa nêu đóng |
| Functional Requirements | `docs/requirements/functional-requirements.md` | V0.4 | 201 FR độc lập: 132 Confirmed, 43 Proposed, 26 Pending (GĐ1: 102 = 66/31/5) |
| Non-functional Requirements | `docs/requirements/non-functional-requirements.md` | V0.1 | 63 NFR: nguyên tắc đã duyệt/đề xuất/Pending; **chưa có ngưỡng đo** |
| User Stories | `docs/requirements/user-stories.md` | V0.1 | 72 story |
| Business Rules | `docs/business-rules/business-rules.md` | V0.3 | 98 BR: 53 Approved, 23 Proposed, 22 Pending |
| Acceptance Criteria | `docs/requirements/acceptance-criteria.md` | V0.3 | 90 AC (GĐ1: 76; 31 phụ thuộc quyết định chưa đóng) |
| Traceability Matrix | `docs/requirements/traceability-matrix.md` | V0.3 | — |
| Requirement Quality Gate | `docs/requirements/requirement-quality-gate.md` | V0.3 | PASS WITH CONDITIONS (đề xuất AI) |

## 2. UI/UX
| Tài liệu | Đường dẫn | Phiên bản |
|---|---|---|
| Design Context | `docs/design/design-context.md` | V0.2 |
| Screen Inventory, Specifications, Gap Report | `docs/design/screen-inventory.md`, `screen-specifications.md`, `ui-gap-report.md` | — (37 gap, 16 P0 GĐ1 còn mở) |
| User Flow, Navigation Map, Design System | `docs/design/user-flow.md`, `navigation-map.md`, `design-system.md` | — |
| Design Quality Gate | `docs/design/design-quality-gate.md` | V0.2 – PASS WITH CONDITIONS |
| Ảnh, video thiết kế (gốc, **không sửa**) | `docs/design/*.png`, `*.mp4`, `img_logo.png` | Ảnh là **tham chiếu quan sát**, không phải yêu cầu (có chỗ mâu thuẫn quyết định, ví dụ Auto Pause BẬT) |

## 3. Architecture, ADR, Gate
| Tài liệu | Đường dẫn | Trạng thái |
|---|---|---|
| Kiến trúc tổng thể + quyết định D-A | `docs/architecture/architecture.md` (V0.2, mục 5A) | Approved Architecture Direction; **không** đồng nghĩa Implementation Readiness |
| Technology stack, app, tracking, map, data, firebase, sync, contracts, security, cost, source | `docs/architecture/*.md` | V0.1; phần lớn Proposed trừ mục đã nêu ở 5A |
| Ràng buộc công nghệ | `docs/decisions/technology-constraints.md` (V0.2) | Quyết định PO |
| ADR | `docs/decisions/ADR-000-index.md` (18 ADR) | Accepted / Accepted Direction / Proposed |
| Architecture Quality Gate | `docs/architecture/architecture-quality-gate.md` (V0.2) | PASS WITH CONDITIONS (AI); chưa execution-ready |
| Specification | `docs/specs/` (thư mục này) | V0.1 |
| Harness | `AGENTS.md`, `CLAUDE.md`, `.claude/`, `scripts/`, `docs/harness/harness-quality-gate.md` | V0.1 |

## 4. Tra cứu context theo loại nhiệm vụ (không đọc toàn bộ docs)
| Nhiệm vụ | Đọc | Tìm thêm |
|---|---|---|
| Tính năng GĐ1 | `core-tracking/<module>.md` + `implementation-readiness.md` | FR/AC theo ID trong tài liệu nguồn; `screen-specifications.md` theo SCR |
| Ghi GPS/nền/khôi phục | `core-tracking/04, 07, 09` + `activity-tracking-architecture.md` + ADR-008/009 | Spike S-01/02/06 |
| Dữ liệu/Drift | `data-model.md`, ADR-006 | `sync-strategy.md` nếu liên quan GĐ3 |
| Firebase/Rules/Functions | `firebase-architecture.md`, `security-privacy.md`, `integration-contracts.md` | ADR-011/012/013/018 |
| UI | `design-system.md`, `screen-specifications.md`, `ui-gap-report.md` | ảnh liên quan (xem `screen-inventory.md`) |
| Bản đồ | `map-architecture.md`, ADR-010 | — |
| Bảo mật/quyền riêng tư | `security-privacy.md`, `frozen-rules.md` mục 4 | NFR-PR/SE/OB |
| Sửa lỗi nhỏ | File lỗi + AC/FR liên quan nếu có | Không cần PRD |
| Phát hành | `architecture-quality-gate.md`, `docs/harness/` | Chính sách Play (kiểm tra lại khi phát hành) |
Công cụ: `scripts/find-context.ps1 -Query <ID hoặc từ khóa>`.

## 5. Thứ tự ưu tiên khi tài liệu mâu thuẫn
1. **Quyết định Human** đã ghi (`frozen-rules.md`, `technology-constraints.md`, mục "R-x" trong tài liệu nguồn).
2. Business Context → PRD.
3. FR **Confirmed**, BR **Approved**, AC → NFR đã duyệt.
4. FR/BR/NFR Proposed (chỉ là đề xuất, không ràng buộc).
5. Kiến trúc/ADR (Accepted > Accepted Direction > Proposed). Kiến trúc **không** được ghi đè hành vi nghiệp vụ.
6. Đặc tả UI bằng văn bản; **ảnh thiết kế thấp nhất** (chỉ tham chiếu).
7. Đề xuất AI (nhãn [AI]) — không có quyền ràng buộc.
Khi mâu thuẫn không giải quyết được bằng thứ tự này: **dừng và hỏi Human**; không tự chọn.

## 6. Trạng thái phê duyệt (từ vựng)
FR: Confirmed/Proposed/Pending/Merged. BR: Approved/Proposed/Pending. NFR: nguyên tắc đã duyệt/đề xuất/Pending. ADR: Accepted/Accepted Direction/Proposed. **Chỉ Confirmed/Approved/Accepted là cơ sở triển khai.** Accepted Direction cần điều kiện đi kèm.

## 7. Điều chưa quyết ảnh hưởng nhiều module
RE-20 (thông tin cá nhân), OD-06/RE-4 (calo), BR-HI-08, D-A8 (region), D-A12 (nhiều project), mô hình đồng ý/pháp lý (RE-9, L-4), nội dung video (RE-13).

## 8. Xung đột đã biết
| Xung đột | Cách xử lý |
|---|---|
| Ảnh thiết kế Auto Pause BẬT | Theo FR-M03-11: mặc định TẮT |
| Ảnh có tab Dinh dưỡng và 5 tab | Theo yêu cầu: không có Dinh dưỡng; điều hướng theo giai đoạn |
| FR-M03-15 từng ghi ngưỡng "đề xuất" | Đã chốt ban đầu ở R9 (60 giây / 100 m ngoài trời) |

## 9. Tài nguyên thiết kế ≈ 52 MB: phương án quản lý Git (đề xuất, chưa thực hiện)
Hiện: 35 ảnh PNG, `img_logo.png`, 3 video MP4 (≈ 1,4–3,0 MB mỗi video); tệp lớn nhất ≈ 3 MB. **Không di chuyển hay xóa.**
| Phương án | Ưu | Nhược |
|---|---|---|
| **A. Git thường** | Đơn giản; kích thước nhỏ so với khuyến nghị thông thường (chưa xác minh với tài liệu GitHub hiện hành) | Mỗi lần thay ảnh làm phình lịch sử vĩnh viễn |
| B. Git LFS cho `docs/design/**/*.png,*.mp4` | Lịch sử gọn khi thiết kế thay đổi nhiều; máy đã có `git-lfs` 3.5.1 | Cần `.gitattributes`, hạn mức lưu trữ/băng thông LFS của máy chủ (chưa xác minh), clone phức tạp hơn, CI cần LFS |
| C. Lưu ngoài repo (drive thiết kế) | Repo nhẹ | Mất truy vết phiên bản, khó cho AI đọc |
**Khuyến nghị:** nếu tài nguyên gần như ghi một lần, dùng **A**. Nếu dự kiến xuất lại nhiều lần, dùng **B** và bật `git lfs track` **trước commit đầu tiên chứa chúng** (hiện các tệp chưa được commit nên chuyển sang LFS không cần viết lại lịch sử). **PO quyết; `.gitattributes` chưa được tạo.**
