---
name: qa-testing
description: QA một thay đổi đã qua gate: kiểm theo AC, kịch bản người dùng và thiết bị thật khi cần.
---
# qa-testing

## Input
Build hoặc nhánh cần kiểm, AC/spec liên quan.

## Workflow
1. Dựng ma trận AC → cách kiểm (tự động, thủ công, thiết bị thật).
2. Chạy được gì thì chạy; ghi kết quả thực tế. Ghi nền/pin/khôi phục cần thiết bị thật theo S-01/S-02/S-06.
3. Thử trường hợp biên: mất GPS, mất mạng, quyền bị thu hồi, ngôn ngữ dài, Dark, cỡ chữ lớn, thiếu thông tin cá nhân.
4. Ghi lỗi với bước tái hiện, kỳ vọng theo AC.

## Output
Báo cáo QA: AC đã kiểm (PASS/FAIL/NOT RUN), lỗi, điều chưa kiểm được và lý do.

## Stop conditions
- Không có thiết bị/bản build cho kiểm thử bắt buộc: báo NOT RUN, không suy đoán PASS.
- Lỗi chặn chưa sửa: không chuyển Handoff.

## Done when
Mọi AC của task có trạng thái thật; lỗi có thể tái hiện; không đánh PASS cho phần chưa chạy.
