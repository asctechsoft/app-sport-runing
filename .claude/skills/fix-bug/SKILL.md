---
name: fix-bug
description: Sửa lỗi nhỏ hoặc lỗi đã xác định. Không yêu cầu PRD hay kế hoạch dài.
---
# fix-bug

## Input
Mô tả lỗi, cách tái hiện, môi trường.

## Workflow
1. Tái hiện lỗi (test thất bại hoặc bước thủ công); nếu không tái hiện được, dừng và hỏi.
2. Tìm nguyên nhân gốc (`find-context.ps1` nếu liên quan FR/AC); xác nhận hành vi đúng theo spec, không theo suy đoán.
3. Sửa tối thiểu trong phạm vi; thêm test hồi quy.
4. Chạy format, analyze, test (loại task SmallBugFix); ghi exit code.
5. Nếu lỗi chạm GPS nền, dữ liệu, bảo mật, Rules: nâng thành High-risk.

## Output
Bản sửa nhỏ + test hồi quy + báo cáo nguyên nhân gốc.

## Stop conditions
- Không tái hiện được.
- Hành vi đúng không xác định được từ spec (hỏi PO).
- Sửa đòi hỏi đổi kiến trúc hoặc phạm vi.

## Done when
Test hồi quy thất bại trước sửa và đạt sau sửa; gate SmallBugFix không FAIL; không đổi hành vi khác.
