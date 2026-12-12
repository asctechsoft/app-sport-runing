---
name: analyze-requirement
description: Phân tích một yêu cầu hoặc task: tìm spec, kiểm tra độ sẵn sàng, liệt kê điều chưa chốt. Dùng trước khi lập kế hoạch hoặc code một tính năng; không dùng cho lỗi nhỏ đã rõ nguyên nhân.
---
# analyze-requirement

## Input
Mô tả task, hoặc ID (FR/AC/SCR/ADR), hoặc từ khóa.

## Workflow
1. Chạy `powershell -NoProfile -File scripts/find-context.ps1 -Query <ID|từ khóa>`; đọc `docs/specs/spec-index.md` mục 4.
2. Đọc spec module tại `docs/specs/core-tracking/` và **chỉ** các FR/AC/BR/ADR/SCR nó trỏ tới.
3. Đối chiếu trạng thái: Confirmed/Approved/Accepted mới là cơ sở; Proposed/Pending liệt kê như câu hỏi mở.
4. Đọc `docs/specs/implementation-readiness.md` cho module.
5. Nếu có mâu thuẫn giữa tài liệu: áp dụng thứ tự ở `spec-index.md` mục 5; nếu vẫn mâu thuẫn, dừng.

## Output
Bản phân tích ngắn: phạm vi, FR/AC liên quan (kèm trạng thái), điều đã chốt, điều chưa chốt, phân loại task (Documentation/Small Bug Fix/Feature/High-risk/Spike/Release), readiness và blocker, câu hỏi cho PO.

## Stop conditions
- Không tìm thấy spec cho task.
- Readiness là Blocked hoặc cần Spike chưa chạy mà task yêu cầu triển khai chính thức.
- Mâu thuẫn tài liệu không giải được theo thứ tự ưu tiên.

## Done when
Báo cáo nêu rõ điều đã chốt vs chưa chốt, không đưa ra giả định ngầm, và có đề xuất bước kế tiếp.
