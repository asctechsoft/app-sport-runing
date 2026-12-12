# Harness Quality Gate – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.2** (2026-12-11; V0.1 = vòng 1, V0.2 thêm mục 8–9) |
| Người đánh giá | AI (đề xuất). **Không có Human Approval nào được ghi nhận** cho Harness này |
| Phiên bản Claude Code đã dùng | 2.1.195 (cấu hình đối chiếu với tài liệu chính thức qua subagent; một số tính năng tài liệu cần bản mới hơn: xem mục 6) |
| Giai đoạn | Harness Review. Dừng trước Task Planning và các Technical Spike |
| Kết luận | **PASS WITH CONDITIONS** cho phần Harness có thể kiểm chứng khi chưa có Flutter project. Các bước Flutter là **NOT APPLICABLE**, không phải PASS |

## 1. Ba lớp bảo vệ (phân biệt rõ)
| Lớp | Cơ chế | Tính chất | Ghi chú |
|---|---|---|---|
| 1. Hướng dẫn bằng văn bản | `AGENTS.md`, `CLAUDE.md`, `.claude/rules/`, skills, agents | **Không ép buộc**; agent có thể làm sai | Định hướng hành vi, giảm lỗi |
| 2. Giới hạn của Claude Code | `.claude/settings.json`: `permissions` (allow/ask/deny, `defaultMode: default`, không bypass) và `hooks` | Ép buộc **trong phiên Claude Code**, tại điểm gọi công cụ | Hook là heuristic khớp chuỗi; có thể bị lách bằng cách viết lệnh khác; **nếu hook không khởi chạy được thì Claude Code coi là lỗi không chặn (fail-open)**, khi đó chỉ còn `permissions.deny` |
| 3. Giới hạn cấp hệ điều hành | Chưa có | — | Không có sandbox, không tài khoản hạn chế. Một chương trình do agent chạy (ví dụ Python) vẫn có quyền của người dùng. Bảo vệ thật sự ở lớp này cần PO cấu hình ngoài phạm vi (tài khoản riêng, sandbox, quyền thư mục, bảo vệ nhánh trên máy chủ Git) |
Chuỗi `ExecutionPolicy RemoteSigned` trong lệnh hook chỉ là chính sách chạy script PowerShell cục bộ, **không liên quan** tới chế độ bypass permissions của Claude Code (không dùng).

## 2. Thành phần Harness và trạng thái thực tế
| Thành phần | Đường dẫn | Trạng thái | Bằng chứng |
|---|---|---|---|
| Hướng dẫn chung | `AGENTS.md`, `CLAUDE.md` (`@AGENTS.md`) | **Đã tạo**; cấu trúc kiểm tra bằng script | Việc Claude Code nạp thật `@AGENTS.md` ở phiên mới **chưa kiểm chứng** |
| Rules | `.claude/rules/` (8 file; 5 có `paths`) | **Đã tạo** | **Đã quan sát nạp thật:** sau khi ghi file trong `docs/`, Claude Code tự đưa nội dung `.claude/rules/documentation.md` vào ngữ cảnh. Các rule `paths` khác chưa quan sát |
| Skills | `.claude/skills/` (9) | **Đã tạo**, đủ mục Input/Workflow/Output/Stop conditions/Done when | Kích hoạt tự động **chưa thử**; `build-app`, `prepare-release` đặt `disable-model-invocation: true` |
| Subagents | `.claude/agents/` (5) | **Đã tạo** | Chưa gọi thử |
| Permissions | `.claude/settings.json` | **Đã nạp** (Claude Code không báo lỗi cấu hình; hook chạy được) | Ngữ nghĩa từng luật allow/ask/deny **chưa thử trực tiếp** (không thử Read các tệp bí mật vì sẽ đọc tệp) |
| Hook PreToolUse (Bash) | `scripts/hooks/pretool-bash-guard.ps1` | **Hoạt động trong Claude Code** | Lệnh thật `git merge-base HEAD HEAD` bị chặn với thông báo `PreToolUse:Bash hook error ... [git-merge]`; dòng ghi vào `.harness/logs/hook-decisions.jsonl` đúng thời điểm |
| Hook PreToolUse (file) | `scripts/hooks/pretool-file-guard.ps1` | **Hoạt động trong Claude Code** | Lệnh Write thật tới `D:\App_Start\harness-live-test.txt` bị chặn `[outside-project]` |
| Hook PostToolUse (Bash) | `scripts/hooks/posttool-evidence.ps1` | **Hoạt động** | `.harness/logs/evidence.jsonl` có dòng với `tool_use_id` thật. Hook chỉ ghi "đã chạy", **không phán đúng/sai** |
| Quality Gate tài liệu | `scripts/check-docs.ps1` | **Chạy được, kết quả thật** | Xem mục 4 |
| Quality Gate phát triển | `scripts/quality-gate.ps1` | **Chạy được**; các bước Flutter **NOT APPLICABLE** | Verdict `INCOMPLETE` (exit 2), không PASS |
| Build | `scripts/build-app.ps1` | Cấu hình; **NOT APPLICABLE** (không có `pubspec.yaml`), exit 2 | Chưa dựng được gì |
| Tìm context | `scripts/find-context.ps1` | **Chạy được** | `FR-M03-15` tìm ra spec; ID không tồn tại → exit 3 |
| Tự kiểm tra | `scripts/test-harness.ps1` + `scripts/tests/hook-cases.json` (42 ca) | **Chạy được** | 93 PASS, 0 FAIL ở lần chạy gần nhất |

Mặc định `ask` của hook (`flutter create`, thêm package, commit, build, sửa `.claude/`, `scripts/`, `.gitignore`, tạo bản ghi duyệt) và `deny` (push, merge, xóa đệ quy, Firebase thay đổi/deploy, gcloud, đọc/đưa bí mật vào Git, ghi ngoài dự án, sửa tài nguyên thiết kế gốc) được kiểm tra bằng **mô phỏng độc lập** (mục 3) và **hai ca kích hoạt thật** (bảng trên). Các ca `ask` chưa được kích hoạt thật trong phiên.

## 3. Kết quả kiểm chứng thực tế
| # | Hạng mục | Cách kiểm | Kết quả |
|---|---|---|---|
| V1 | JSON cấu hình | `test-harness` (parse `settings.json`, `hook-cases.json`) | PASS |
| V2 | Cú pháp PowerShell | `System.Management.Automation.Language.Parser` cho 8 script | PASS (0 lỗi) |
| V3 | Đường dẫn và tham chiếu tài liệu | `check-docs` DOC-01, DOC-02 | PASS (file bắt buộc đủ; liên kết tương đối hợp lệ) |
| V4 | `.gitignore` | `git check-ignore` và `check-docs` DOC-05 | PASS: `google-services.json` (gốc và lồng nhau), `.env*`, khóa, keystore, service account, build, log bị bỏ qua; `pubspec.lock`, mã nguồn, `docs/` (kể cả ảnh/video thiết kế), `.claude/settings.json`, `AGENTS.md`, `scripts/` không bị bỏ qua; `google-services.json` không còn trong `git status` |
| V5 | Documentation Quality Gate | `check-docs.ps1` | PASS (5/5 check) |
| V6 | Hook cho phép và chặn | Mô phỏng 42 ca (7 allow, 6 ask, 29 deny, gồm đầu vào hỏng → fail-closed) | PASS toàn bộ |
| V6b | Hook kích hoạt thật trong Claude Code | 2 ca (Bash, Write) | PASS; PostToolUse ghi nhận thật |
| V7 | Cấu trúc skills và agents | `test-harness` (frontmatter, mục bắt buộc) | PASS (9 skills, 5 agents, 8 rules) |
| V8 | Tìm context cho task mẫu | `find-context.ps1 -Query FR-M03-15` | PASS (ra `core-tracking` spec liên quan) |
| V9 | Thiếu spec | `find-context.ps1` với một chuỗi ngẫu nhiên không tồn tại | exit 3, thông báo "dừng và hỏi" |
| V10 | Quality Gate trả lỗi | `check-docs` trên thư mục rỗng: exit 1; `quality-gate` trên thư mục rỗng: exit 1 | FAIL được báo đúng, không PASS |
| V11 | Thiếu điều kiện bắt buộc | `quality-gate -Task Feature` trên repo thật | `INCOMPLETE` exit 2 (DOCS PASS; FORMAT/ANALYZE/TEST NOT APPLICABLE; REVIEW NOT RUN) |
Nhật ký thật: `.harness/logs/` (đã bị Git bỏ qua).

## 4. Tiêu chí Harness có thể kiểm chứng (cho Review lần sau)
| Mã | Tiêu chí | Lệnh | Trạng thái hiện tại |
|---|---|---|---|
| HG-01 | Mọi file Harness bắt buộc tồn tại | `check-docs.ps1` (DOC-01) | PASS |
| HG-02 | Cấu hình JSON hợp lệ, không dùng bypass permissions | `test-harness.ps1` nhóm config | PASS |
| HG-03 | Script không lỗi cú pháp | `test-harness.ps1` nhóm syntax | PASS |
| HG-04 | Hook chặn ca nguy hiểm, cho ca an toàn, fail-closed khi đầu vào hỏng | `test-harness.ps1` nhóm hook-sim | PASS |
| HG-05 | Hook kích hoạt thật trong Claude Code | Quan sát thông báo chặn + `hook-decisions.jsonl` | PASS (Bash, Write); **ask chưa thử thật** |
| HG-06 | Gate không PASS khi thiếu điều kiện bắt buộc | `test-harness.ps1` nhóm gate | PASS |
| HG-07 | Không có bí mật bị theo dõi bởi Git | `check-docs.ps1` DOC-05 | PASS |
| HG-08 | Skills, agents đủ cấu trúc | `test-harness.ps1` | PASS |
| HG-09 | Tìm context và xử lý thiếu spec | `find-context.ps1` | PASS |
| HG-10 | Gate phát triển chạy trên Flutter project | `quality-gate.ps1` | **NOT APPLICABLE** (chưa có dự án) |
| HG-11 | Luật `permissions.deny/ask` hoạt động đúng ngữ nghĩa | Thử có kiểm soát trong phiên Claude Code mới | **NOT RUN** |
| HG-12 | CLAUDE.md nạp `@AGENTS.md`; rules `paths` nạp đúng | Phiên Claude Code mới (`/memory`) | Rule `paths` (documentation): **PASS quan sát được**; `@AGENTS.md`: **NOT RUN** |

## 5. Giới hạn đã biết
1. Hook là khớp chuỗi trên lệnh; một chương trình (Python, Node, PowerShell script do agent viết) có thể làm điều bị chặn. Lớp 3 chưa có.
2. Hook chạy `powershell.exe` (Windows PowerShell 5.1). Hook không khởi chạy được → không chặn (fail-open).
3. `permissions.deny` cho `Read` chặn công cụ đọc; **không chặn** lệnh shell đọc tệp. Phần này do hook bash bổ sung (heuristic).
4. Chữ nghĩa các quy tắc allow sử dụng cú pháp `Bash(... *)` theo tài liệu; chưa thử từng luật.
5. `.harness/approvals/` chỉ có tác dụng nếu PO tự tạo bản ghi; agent bị hook hỏi khi cố ghi, nhưng không có cơ chế mật mã.
6. Quality Gate phát triển mới chạy khung; chưa có kết quả format/analyze/test thật vì chưa có Flutter.
7. Tài liệu Claude Code ghi vài tính năng cần bản mới hơn 2.1.195 (đọc `AGENTS.md` trực tiếp từ 2.1.277 — đã dùng `@AGENTS.md`; một số kiểm tra `Read`/`Write` và `tee` từ 2.1.228–2.1.269). Chạy `claude update` và kiểm tra lại HG-11, HG-12 là việc của PO/Technical Lead.
8. `.gitattributes`/Git LFS chưa tạo (PO quyết, `docs/specs/spec-index.md` mục 9).

## 6. Blocker trước Task Planning
| # | Blocker | Chủ |
|---|---|---|
| B1 | PO xác nhận Harness này (Harness Review) và quyết nâng cấp Claude Code | PO |
| B2 | PO cho phép tạo dự án Flutter (và dự án thử nghiệm Technical Spike riêng) | PO |
| B3 | Spike S-01, S-02, S-06 trên thiết bị thật trước triển khai GPS nền và khôi phục | PO + Technical Lead |
| B4 | PO quyết: RE-20 và công thức chỉ số; BR-HI-08; region (ưu tiên Singapore, chưa chốt); nhiều project/flavor; mô hình đồng ý; nguồn bản dịch | PO |
| B5 | Giải quyết gap UI P0 GĐ1 hoặc chấp nhận đặc tả văn bản từng màn | PO + Design |
| B6 | Xác minh Google Maps (SKU, caching), chính sách Play, pháp lý | PO + pháp lý |
| B7 | Quyết Git LFS hay Git thường cho ≈ 52 MB tài nguyên thiết kế; tạo kho nhánh bảo vệ trên máy chủ Git | PO |
| B8 | Thiết lập lớp 3 (quyền hệ điều hành/sandbox) nếu cần mức bảo vệ cao hơn | PO |

## 7. Kết quả
**PASS WITH CONDITIONS** (đề xuất AI) cho Harness ở trạng thái chưa có Flutter. Không ghi nhận Human Approval. Dừng tại **Harness Review**.

## 8. Vòng kiểm chứng 2 (V0.2, 2026-12-11) – kết quả thực tế
Phân loại: **[MP]** mô phỏng độc lập (script chạy hook với đầu vào giả); **[TH]** tích hợp thật trong phiên Claude Code; **[CKC]** chưa kiểm chứng.

| # | Hạng mục | Loại | Kết quả |
|---|---|---|---|
| R1 | `CLAUDE.md` và `AGENTS.md` có trong ngữ cảnh phiên | [TH] | Có: nội dung cả hai và các rule không `paths` hiện trong ngữ cảnh phiên đang chạy (phiên tiếp tục sau nén ngữ cảnh). **Phiên hoàn toàn mới: [CKC].** Thử `claude -p` để mở phiên mới thất bại do chưa đăng nhập ("Not logged in"), không phải lỗi Harness |
| R2 | Rule có `paths` nạp theo tệp chạm tới | [TH] | `documentation.md` được nạp sau khi ghi tệp trong `docs/`. Các rule `paths` khác: [CKC] |
| R3 | Tự tìm Context | [TH] | `find-context.ps1` tìm đúng spec theo ID; ID lạ → exit 3. Agent dùng spec-index → `core-tracking/*.md` → readiness để lập kế hoạch |
| R4 | Skill `plan-feature` | [TH] | Gọi bằng công cụ Skill thành công, nạp đúng nội dung SKILL.md. Kế hoạch dùng cấu trúc Input/Workflow/Output của skill |
| R5 | Subagent lập kế hoạch/review | [TH] | `architect-reviewer` (chỉ đọc) review `core-tracking-task-plan.md`, trả 11 phát hiện; 11 phát hiện đã xử lý trong kế hoạch (mục 5 ghi chú). Subagent chỉ có công cụ đọc, không sửa tệp. `claude-code-guide` dùng để tra tài liệu cấu hình |
| R6 | Hook chặn nhầm `git merge-base` | Lỗi tìm thấy, **đã sửa** | Nguyên nhân: regex `git ... merge` khớp `merge-base`; và luật `permissions.deny` `Bash(git merge*)` cũng khớp. Sửa: hook chỉ chặn đúng lệnh con `merge` (cho phép `merge-base`, `merge-tree`, `log --grep=push`, `stash push`); `settings.json` đổi thành `Bash(git merge)` và `Bash(git merge *)`. Kiểm: **[TH]** `git merge-base HEAD HEAD` chạy được trong phiên; **[MP]** thêm 6 ca vào `hook-cases.json` (`git merge --no-ff`, `git -c ... push --force` vẫn bị chặn) |
| R7 | Cũng sửa: hook chặn nhầm lệnh có `2>&1` đứng cạnh đường dẫn script | Lỗi tìm thấy, đã sửa (V0.1 cuối) | Đã loại các chuyển hướng vô hại (`2>&1`, `>/dev/null`) khỏi vùng quét |
| R8 | `test-harness.ps1` | [MP] + cấu trúc | **99 PASS, 0 FAIL** (trước 93; thêm 6 ca hook) |
| R9 | `check-docs.ps1` | Chạy thật | **PASS** (5/5 check) |
| R10 | Kiểm permissions bằng dữ liệu an toàn | [MP] | Hook: 48 ca (deny/ask/allow, đầu vào hỏng → fail-closed). Không thử đọc tệp bí mật, không thao tác nguy hiểm. `permissions.deny/ask` của Claude Code **[CKC]** (chưa thử từng luật; hook là lớp chắc chắn đã thấy hoạt động) |
| R11 | Hook `ask` | [CKC] | Chưa kích hoạt thật. Hook `ask` mô phỏng đúng định dạng JSON |

**Diff Harness trong vòng này (chỉ phạm vi sửa lỗi):**
- `scripts/hooks/pretool-bash-guard.ps1`: thêm biến `$gitPre`; viết lại hai luật `git-push` và `git-merge` dùng `$gitPre`; loại chuyển hướng vô hại khỏi vùng quét.
- `.claude/settings.json`: `Bash(git merge*)` → `Bash(git merge)` + `Bash(git merge *)`.
- `scripts/tests/hook-cases.json`: thêm 6 ca.
- `scripts/test-harness.ps1`: chuỗi thử "thiếu spec" nay là chuỗi ngẫu nhiên (trước đó nằm trong tài liệu nên bị tìm thấy).
- Không thay đổi: `quality-gate.ps1`, `check-docs.ps1`, `build-app.ps1`, `find-context.ps1`.

## 9. Đề xuất ngăn AI sửa hoặc vô hiệu hóa kiểm soát (chưa thực hiện; cần PO)
Hiện tại: sửa `.claude/settings*.json`, `scripts/hooks`, `quality-gate.ps1`, `check-docs.ps1`, `.gitignore` đang ở mức **ask** (agent phải xin phép từng lần; trong chế độ tự động, yêu cầu có thể bị từ chối hoặc người dùng bấm đồng ý nhầm). Đề xuất theo thứ tự giá trị:

| # | Đề xuất | Chặn được gì | Giới hạn | Chủ |
|---|---|---|---|---|
| P1 | **Managed settings** (tệp do quản trị viên ghi, ví dụ `C:\Program Files\ClaudeCode\managed-settings.json`, theo tài liệu Claude Code): đưa vào đó các luật `deny` và hook; đặt `permissions.disableBypassPermissionsMode: "disable"`; cân nhắc `allowManagedHooksOnly` | Cài đặt dự án và người dùng không ghi đè được khóa quản lý | Cần quyền quản trị Windows; tên khóa, đường dẫn **chưa tự kiểm** (từ tài liệu qua subagent), cần thử trên máy | PO / quản trị |
| P2 | Chuyển luật sửa `.claude/settings*.json`, `scripts/hooks/**`, `scripts/quality-gate.ps1`, `scripts/check-docs.ps1` từ **ask** sang **deny** trong dự án; PO sửa thủ công khi cần | Agent không thể xin-và-sửa | Mỗi lần cần sửa Harness phải do PO làm; deny vẫn chỉ chặn công cụ Claude Code, không chặn chương trình agent tự chạy | PO |
| P3 | **Tệp băm kiểm soát** `.harness/control-hashes.json` (PO tạo/ký): băm SHA-256 của settings, hooks, gate scripts; `quality-gate.ps1` thêm bước CONTROL-01 so sánh, lệch → FAIL/INCOMPLETE | Phát hiện thay đổi sau khi PO chốt | Cần sửa `quality-gate.ps1` (PO duyệt); agent vẫn có thể sửa cả tệp băm nếu không bị P2 | PO duyệt thiết kế |
| P4 | Quyền hệ điều hành: đặt chỉ-đọc cho các tệp trên (ACL `icacls`) hoặc chạy agent bằng tài khoản không có quyền ghi vào các tệp đó | Chặn ở lớp 3, kể cả chương trình do agent chạy | PO thực hiện ngoài Claude Code | PO |
| P5 | Khi dùng GitHub: CODEOWNERS yêu cầu PO review với `.claude/**`, `scripts/**`; nhánh `main` có bảo vệ | Thay đổi kiểm soát không vào `main` nếu không qua duyệt | Cần máy chủ Git; chưa có | PO |
| P6 | Hook `InstructionsLoaded` (ghi nhật ký tệp nạp) để chứng minh CLAUDE.md/rules được nạp mỗi phiên | Bằng chứng nạp | Tài liệu nói tồn tại; **bản hỗ trợ trong 2.1.195 chưa xác nhận** | Technical Lead |

Khuyến nghị: P2 + P3 trước (rẻ, nằm trong dự án), P1/P4 nếu muốn khóa ở mức hệ điều hành. Chưa có đề xuất nào được áp dụng.

## 10. Đề xuất P7: giảm số lần xin quyền khi lập trình thường ngày (V0.3, chờ PO phê duyệt một lần)

Trạng thái: **Proposed – chưa áp dụng**. Không có tệp kiểm soát nào bị đổi cho tới khi PO chạy `docs/harness/po-apply-p7-permissions.ps1 -ApprovedBy "<tên>"`. Tập lệnh tự sao lưu, áp dụng, chạy `scripts/test-harness.ps1`; chỉ khi toàn bộ đạt mới ghi lại Control Baseline, nếu lỗi thì khôi phục bản gốc và dừng.

**Nguyên tắc:** chỉ nới thao tác đọc/sinh mã/build debug trong dự án. Mọi thứ ảnh hưởng phụ thuộc, bí mật, lịch sử Git, phát hành, tệp kiểm soát vẫn bị chặn hoặc hỏi. Danh sách `deny` **không đổi** (tập lệnh tự so sánh trước/sau và từ chối nếu khác).

| # | Thay đổi | Lý do (điểm vướng thực tế đã gặp) | Rủi ro còn lại / cách chặn |
|---|---|---|---|
| 1 | `allow` thêm biến thể `powershell -NoProfile -File scripts/{check-docs,quality-gate,test-harness}.ps1` | Danh sách cũ chỉ khớp dạng `powershell.exe -ExecutionPolicy ...` | Cùng tập lệnh đã được Control Baseline bảo vệ |
| 2 | `allow` thêm `flutter gen-l10n`, `dart run build_runner build*`, `flutter pub get`, `dart pub get` | Sinh mã và giải quyết phụ thuộc **đã có trong pubspec**, không thêm gói | `pub add/upgrade/downgrade/remove` vẫn **hỏi** |
| 3 | `allow` thêm `flutter build apk --debug*`. `release`, `profile`, `appbundle`, `ipa` và `flutter build apk` trần (mặc định là release) vẫn hỏi | Build APK debug nội bộ không có rủi ro phát hành | Hook `flutter-build` đổi từ "hỏi mọi build" thành "hỏi, trừ `build apk --debug` không kèm `--release/--profile`"; trường hợp lạ thì hỏi |
| 4 | `allow` thêm `git add *`, `git restore --staged *`, `git reset -q -- *` | Chuẩn bị commit, bỏ stage | Hook vẫn **chặn** `git add -f/--force` và tệp nhạy cảm; `reset --hard`, `clean`, push, merge vẫn trong `deny`. **`git commit` vẫn hỏi** |
| 5 | `allow` thêm lệnh nhẹ: `cd`, `ls`, `wc`, `head`, `tail`, `cat`, `mkdir -p`, `touch` | Lệnh phụ trợ trong chuỗi gây hỏi | Hook vẫn chặn đọc tệp bí mật, `cd`/ghi ngoài dự án, sửa tệp kiểm soát |
| 6 | `allow` ghi thêm `assets/**`, `spikes/**`, `l10n.yaml`. `pubspec.yaml`, `analysis_options.yaml`, `android/**` chuyển sang **hỏi tường minh** | Tài nguyên, mã spike (dự án riêng, không vào sản phẩm) | Đổi phụ thuộc, nới lint, thêm quyền Android vẫn là quyết định cần PO thấy |
| 7 | Hook `design-assets`: cho phép **sao chép từ** `docs/design/*` tới đích ngoài thư mục đó | Việc đưa logo/video vào `assets/` bị chặn nhầm dù chỉ đọc tệp gốc | Ghi, xóa, đổi tên, đè vào `docs/design/*`, sao chép design→design, hoặc chuỗi lệnh kèm ghi vào design vẫn **bị chặn** (có test) |

**Không thay đổi:** `deny` (kể cả push, merge, reset --hard, clean, xóa đệ quy, firebase, gcloud, đọc bí mật, sửa settings/hooks/scripts kiểm soát/baseline/approvals/tài nguyên thiết kế), hook file-guard, `defaultMode`, Control Baseline, Quality Gate. Không dùng bypass permissions. Không đổi tiêu chí kiểm thử.

**Kiểm thử đi kèm:** 24 ca mới (tiền tố "P7") ghi vào `scripts/tests/hook-cases.json` bởi chính tập lệnh. Có cả ca phải *cho qua* (copy từ design, `pub get`, build_runner, gen-l10n, debug APK, `git add` mã nguồn, ghi `spikes/`) lẫn ca phải *vẫn chặn/hỏi* (design→design, mv/rm tài nguyên thiết kế, ghi design sau khi copy, `pub upgrade/remove`, release/profile/bare/appbundle, `--debug --release`, `git add --force`, stage keystore, push, `cat .env`, ghi baseline qua shell, sửa settings). Đã chạy thử trên **bản sao sandbox** (từ commit, không đụng tệp thật): 24/24 ca P7 đạt, 130 PASS; 1 FAIL duy nhất là `check-docs` trong sandbox vì thiếu tệp thiết kế chưa commit, không liên quan P7. PO chạy trên repo thật sẽ có kết quả đầy đủ.

**Quy ước làm việc kèm theo:** agent tách lệnh theo mục đích (kiểm tra / sinh mã / build / Git), không gộp nhiều loại vào một lần xin quyền.

**Giới hạn:** hook vẫn là so khớp văn bản, không phải sandbox hệ điều hành (mục 5, P1/P4 mục 9). P7 không làm lớp đó mạnh hơn hay yếu đi. Hành vi `ask`/`allow` trên Claude Code thật chưa kiểm chứng ngoài mô phỏng hook.
