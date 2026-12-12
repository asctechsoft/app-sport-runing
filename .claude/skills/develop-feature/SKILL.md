---
name: develop-feature
description: Triển khai tính năng theo kế hoạch đã duyệt trong phạm vi spec. Chưa dùng được cho tới khi có dự án Flutter và Task Plan được PO duyệt.
---
# develop-feature

## Input
Kế hoạch đã duyệt, spec module, AC.

## Workflow
1. Kiểm tra lại readiness và phạm vi; chỉ sửa file thuộc task.
2. Viết test trước hoặc cùng lúc cho logic domain (tuyến mẫu, kỳ vọng tính tay).
3. Triển khai theo `.claude/rules/` (architecture, coding, security); local trước, không ghi GPS qua mạng.
4. Chạy `dart format`, `flutter analyze`, test liên quan; ghi exit code.
5. Chạy skill `run-quality-gate` với đúng loại task; yêu cầu review (subagent `code-reviewer`; thêm `security-reviewer`/`architect-reviewer` nếu rủi ro cao).

## Output
Thay đổi mã + test; báo cáo theo AGENTS.md mục 13; danh sách AC đã đáp ứng và chưa kiểm chứng.

## Stop conditions
- Spec Blocked/Technical Spike Required.
- Cần package/dịch vụ chưa duyệt, hoặc thay đổi ADR.
- Test hoặc gate FAIL không giải thích được; không sửa test/gate để xanh.

## Done when
Gate cho loại task đạt PASS (hoặc điều kiện NOT RUN được nêu và PO chấp nhận); review không còn finding chặn; không có thay đổi ngoài phạm vi.
