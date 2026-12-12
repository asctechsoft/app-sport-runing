---
name: prepare-release
description: Chuẩn bị checklist phát hành; không tự phát hành. Chỉ chạy khi người dùng gọi.
disable-model-invocation: true
---
# prepare-release

## Input
Phiên bản, phạm vi phát hành, TaskId.

## Workflow
1. Chạy `run-quality-gate` với loại Release; thu thập log.
2. Kiểm tra lại chính sách Google Play (dịch vụ foreground, vị trí, dữ liệu sức khỏe, xóa tài khoản, Data safety) và targetSdk **tại thời điểm phát hành**; ghi nguồn và ngày.
3. Xác nhận chưa có bí mật trong repo (`scripts/check-docs.ps1`), điều kiện pháp lý đã được xác minh bởi PO.
4. Soạn checklist: spike S-01/02/06 kết quả, QA, review, ghi chú phát hành; liệt kê điều chưa đạt.
5. Yêu cầu Human Approval (`.harness/approvals/<TaskId>.json` do PO tạo).

## Output
Checklist phát hành với trạng thái thật từng mục + danh sách blocker.

## Stop conditions
- Gate Release chưa PASS.
- Thiếu Human Approval.
- Cần thao tác trên Play Console/Firebase/billing: chỉ PO thực hiện.

## Done when
Checklist đầy đủ, mọi blocker nêu rõ; không có hành động phát hành nào được thực hiện bởi agent.
