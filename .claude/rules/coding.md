---
paths:
  - "**/*.dart"
  - "pubspec.yaml"
---
# Coding rules
- Dart null-safe, `analysis_options.yaml` của dự án; không tắt lint để vượt qua analyze.
- Không chuỗi cứng trong UI: dùng ARB (`gen-l10n`); đơn vị/ngày/số theo locale.
- Giá trị không đo được là `null` và hiển thị "--"; **không** dùng 0 thay cho "không biết".
- Thời gian dùng đồng hồ đơn điệu cho tính toán, UTC để lưu; số đo lưu theo SI.
- Lỗi có kiểu (`Failure`/`Result`); không nuốt lỗi; không `print` dữ liệu người dùng.
- Không thêm package khi chưa được duyệt; khớp phiên bản trong `docs/architecture/technology-stack.md`.
- Mã sinh (`*.g.dart`) không sửa tay.
