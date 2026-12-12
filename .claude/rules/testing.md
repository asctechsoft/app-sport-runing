---
paths:
  - "test/**"
  - "integration_test/**"
  - "lib/**"
---
# Testing rules
- Logic domain (bộ lọc GPS, chỉ số, máy trạng thái phiên, outbox) có unit test với **tuyến mẫu và kỳ vọng tính tay**; không dùng kết quả của chính mã làm kỳ vọng.
- Mỗi AC được chạm tới có test hoặc ghi rõ "kiểm thử thủ công thiết bị thật".
- Ghi nền, pin, khôi phục: **không thể xác nhận bằng giả lập**; chỉ báo PASS khi có kết quả thiết bị thật (S-01, S-02, S-06).
- Không tạo kết quả test giả, không xóa/skip test để xanh, không giảm ngưỡng gate.
- Báo cáo test nêu lệnh, exit code thực tế, số test; thiếu điều kiện → NOT RUN.
