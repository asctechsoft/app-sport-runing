# AGENTS.md – Sport Running (hướng dẫn dùng chung cho AI agent)

Tên dự án là tạm thời. Người quyết định: **Product Owner (PO)**. Agent **không** tự phê duyệt thay PO.

## 1. Product Overview
Ứng dụng theo dõi chạy bộ, đi bộ, đạp xe. **Flutter/Dart, Android First** (iOS sau), **offline-first** (thiết bị là nguồn dữ liệu chính), 9 ngôn ngữ, Light/Dark/System. Firebase (Auth, Firestore, Storage, Functions, App Check, Analytics có đồng ý, Crashlytics, FCM) từ GĐ3. 6 giai đoạn: 1 Core Tracking → 2 Fitness & Health → 3 Account & Cloud → 4 Community → 5 Monetization → 6 Release. **Hiện chỉ GĐ1 được lập đặc tả.** Chưa có mã nguồn Flutter.

## 2. Context Discovery (không đọc toàn bộ `docs/`)
1. Đọc `docs/specs/spec-index.md` (bản đồ, thứ tự ưu tiên khi mâu thuẫn).
2. Xác định module/ID của task; chạy `powershell -NoProfile -File scripts/find-context.ps1 -Query <ID|từ khóa>`.
3. Đọc `docs/specs/core-tracking/<module>.md` và đúng các mục nguồn nó trỏ tới.
4. Đọc `docs/specs/implementation-readiness.md` cho module đó.
5. **Không tìm thấy spec → dừng và hỏi PO**, không đoán.

## 3. Source of Truth và thứ tự ưu tiên
Quyết định Human (`docs/specs/frozen-rules.md`, `docs/decisions/technology-constraints.md`) > Business Context/PRD > FR **Confirmed**/BR **Approved**/AC > FR/BR/NFR Proposed (chỉ là đề xuất) > ADR (Accepted > Accepted Direction > Proposed) > đặc tả UI > ảnh thiết kế > đề xuất AI. **Không đưa Proposed/Pending thành quy tắc.** Mâu thuẫn không giải được → hỏi PO.

## 4. Workflow chuẩn
Request → Identify Project & Task → Load Relevant Context → Check Spec Readiness → Plan → Implement → Test → Review → Quality Gate → Development Handoff → QA → Human Approval → Build/Release.

| Loại task | Bắt buộc | Có thể bỏ |
|---|---|---|
| Documentation | Context, sửa tài liệu, `scripts/check-docs.ps1` | Test code, build |
| Small Bug Fix | Tái hiện, sửa tối thiểu, test hồi quy, format+analyze+test | PRD, kế hoạch dài |
| Feature Development | Readiness = Ready/Ready with Conditions (điều kiện đã thỏa), kế hoạch ngắn, test, review, Quality Gate | — |
| High-risk Change (GPS nền, khôi phục, dữ liệu, bảo mật, Firebase Rules, thanh toán) | Như Feature + Security/Architect review + test thiết bị thật + Human Approval | — |
| Technical Spike | Mục tiêu và tiêu chí chấp nhận định trước; kết quả ghi lại; **mã spike không thành mã sản phẩm** | Quality Gate đầy đủ |
| Release | Gate đầy đủ + build + Human Approval + kiểm tra lại chính sách Play | — |

## 5. Approved Scope
Chỉ làm trong phạm vi task được giao và spec **Ready/Ready with Conditions**. **Technical Spike Required** hoặc **Blocked** → không triển khai chính thức. Không mở rộng phạm vi sản phẩm; ẩn tính năng chưa triển khai theo giai đoạn. **S-01, S-02, S-06 bắt buộc** trước khi triển khai chính thức ghi GPS nền và khôi phục phiên.

## 6. Business Rules
Nguồn: `docs/business-rules/business-rules.md`. Điểm cốt lõi đã chốt: ghi hoạt động không cần đăng nhập; riêng tư mặc định; Trong nhà không GPS; giá trị không đo được hiển thị "--", **không bịa**; ba loại thời gian (tổng, di chuyển, tạm dừng); mất GPS → giữ thời gian, đánh dấu đoạn thiếu, không nội suy; một phiên tại một thời điểm; hoạt động dưới 60 giây hoặc Ngoài trời đo được dưới 100 m có cảnh báo nhưng vẫn lưu được; xóa có xác nhận, không thùng rác.

## 7. Architecture Rules
Feature-first, phân lớp thực dụng; Riverpod; go_router; Drift/SQLite; Repository (đọc/ghi local trước); Google Maps sau `MapView` (không bản đồ ngoại tuyến GĐ1). **Ghi GPS độc lập mạng/bản đồ/Firebase.** Không ghi từng điểm GPS lên Firestore; tuyến đồng bộ bằng tệp nén. Chi tiết: `docs/architecture/`, `.claude/rules/architecture.md`.

## 8. Coding Standards và Testing
Quy tắc ở `.claude/rules/coding.md` và `testing.md`. Tối thiểu: `dart format`, `flutter analyze` sạch, test cho logic domain, không chuỗi cứng trong UI, không bắt lỗi rồi nuốt.

## 9. Git Safety
Không push, không merge `main`, không commit nếu PO chưa yêu cầu, không `--force`, không `--no-verify`, không xóa đệ quy, không `git add -f`. Chi tiết: `.claude/rules/git.md`. Cơ chế cứng: `.claude/settings.json` (permissions) và hooks `scripts/hooks/`.

## 10. Security & Privacy
Không đọc, sửa, in, commit `google-services.json`, `.env*`, keystore, `key.properties`, service account. Không đưa GPS thô, dữ liệu sức khỏe, bí mật vào nhật ký hay analytics. Không tạo/sửa Firebase project, không deploy, không bật dịch vụ trả phí, **không kích hoạt billing/Blaze**, không tạo hay đổi region. Không tuyên bố tuân thủ pháp lý. Chi tiết: `.claude/rules/security.md`, `firebase.md`.

## 11. Quality Gate
`scripts/check-docs.ps1` (tài liệu), `scripts/quality-gate.ps1 -Task <loại>` (phát triển), `scripts/build-app.ps1`. Kết quả: PASS/FAIL/NOT RUN/NOT APPLICABLE; **thiếu điều kiện bắt buộc → INCOMPLETE, không PASS**. Không sửa script/hook/cấu hình kiểm soát để vượt gate. Hiện chưa có dự án Flutter nên các bước Flutter là NOT APPLICABLE.

## 12. Human Approval
Cần PO cho: Gate cuối cùng, phát hành, `flutter create`, thêm package, thay đổi Firebase/billing/region, commit/push, quyết định Proposed/Pending. Agent chỉ **đề xuất**. Bản ghi duyệt `.harness/approvals/<TaskId>.json` do PO tạo.

## 13. Reporting Format
Báo cáo cuối mỗi task: (1) Đã làm gì (file), (2) Spec/FR/AC liên quan, (3) Kiểm tra đã chạy **với exit code thực tế** và kiểm tra **chưa chạy**, (4) Rủi ro/điều chưa kiểm chứng, (5) Quyết định cần PO. Không tuyên bố "xong" nếu có điều kiện NOT RUN bắt buộc.

## 14. Công cụ Harness
Rules `.claude/rules/`; skills `.claude/skills/` (analyze-requirement, plan-feature, develop-feature, fix-bug, code-review, run-quality-gate, qa-testing, build-app, prepare-release); subagents `.claude/agents/` (architect-reviewer, code-reviewer, test-engineer, security-reviewer, qa-engineer) — dùng khi cần, không bắt buộc cho mọi task. Mô tả và kiểm chứng: `docs/harness/harness-quality-gate.md`.
