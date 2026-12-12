---
name: plan-feature
description: Lập kế hoạch triển khai ngắn cho tính năng hoặc thay đổi rủi ro cao, sau khi spec đủ điều kiện. Không dùng cho lỗi nhỏ.
---
# plan-feature

## Input
Kết quả `analyze-requirement`, loại task.

## Workflow
1. Xác nhận readiness là Ready/Ready with Conditions và các điều kiện đã thỏa; nếu không, dừng.
2. Chia thành các bước nhỏ, mỗi bước nêu file dự kiến chạm, AC được đáp ứng, cách kiểm thử.
3. Gắn từng bước với ADR/rule kiến trúc liên quan; không đề xuất đổi kiến trúc trong kế hoạch.
4. Nêu rủi ro (đặc biệt GPS nền, dữ liệu, bảo mật) và yêu cầu thiết bị thật/Spike.
5. Nêu mức kiểm tra theo loại task (xem AGENTS.md mục 4) và điểm cần Human Approval.

## Output
Kế hoạch có đánh số (≤ 1 trang cho task thường): bước, file, AC, kiểm thử, rủi ro, cổng duyệt.

## Stop conditions
- Thiếu spec hoặc readiness chưa đủ.
- Kế hoạch cần thêm package, đổi kiến trúc, đụng Firebase thật hoặc billing: cần PO.

## Done when
Mỗi bước kiểm chứng được; AC liên quan đều có cách kiểm thử; câu hỏi mở được nêu.
