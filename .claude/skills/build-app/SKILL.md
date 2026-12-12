---
name: build-app
description: Dựng bản build Android qua script có kiểm soát. Cần dự án Flutter và gate PASS; chỉ chạy khi người dùng gọi.
disable-model-invocation: true
---
# build-app

## Input
Mục tiêu (apk|appbundle), chế độ (debug|release), flavor.

## Workflow
1. Xác nhận task yêu cầu build; kiểm tra `pubspec.yaml` tồn tại (nếu không: NOT APPLICABLE).
2. Đảm bảo `quality-gate` mới nhất PASS (lớp Feature/HighRisk/Release, trong 24 giờ).
3. Chạy `powershell -NoProfile -ExecutionPolicy RemoteSigned -File scripts/build-app.ps1 -Target <t> -Mode <m>`.
4. Không đọc/in/sửa khóa ký; không đẩy artifact lên đâu cả.

## Output
Kết quả build (exit code), đường dẫn log `.harness/logs/build-*.log`; artifact nằm trong `build/` (đã bị Git bỏ qua).

## Stop conditions
- Chưa có dự án Flutter hoặc gate chưa PASS: dừng, báo NOT RUN/NOT APPLICABLE.
- Build release cần keystore: yêu cầu PO cung cấp theo quy trình riêng, không tạo khóa.

## Done when
Script trả exit 0 và artifact tồn tại, hoặc nêu rõ lý do không chạy; không có bí mật trong log.
