---
name: code-review
description: Review thay đổi: tận dụng subagent `code-reviewer` và lệnh `/code-review` có sẵn; skill này chỉ chuẩn hóa tiêu chí dự án.
---
# code-review

## Input
Diff hoặc danh sách file, task và spec liên quan.

## Workflow
1. Lấy diff (`git diff`, `git status`); không sửa mã trong khi review.
2. Kiểm tra theo `.claude/rules/*`: kiến trúc, quy tắc nghiệp vụ, quyền riêng tư, chuỗi cứng, nuốt lỗi, test thiếu.
3. Đối chiếu AC/FR; liệt kê AC chưa có test.
4. Rủi ro cao: gọi thêm `security-reviewer` hoặc `architect-reviewer`.
5. Ghi kết quả ở `.harness/reviews/<TaskId>.json` với `verdict` (approve|changes_requested), `reviewer`, `blocking` (số finding chặn).

## Output
Danh sách finding theo mức (chặn/không chặn) với `file:dòng` và cách sửa; file kết quả review.

## Stop conditions
- Không có diff hoặc không xác định được task.
- Phát hiện bí mật/dữ liệu cá nhân bị đưa vào Git: dừng và báo PO ngay.

## Done when
Mọi finding chặn có vị trí và đề xuất sửa; file review đã ghi; không tự duyệt thay PO.
