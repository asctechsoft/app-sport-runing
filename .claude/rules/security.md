# Security & privacy rules
- Không đọc, sửa, in, commit: `google-services.json`, `GoogleService-Info.plist`, `.env*`, `*.jks`, `*.keystore`, `key.properties`, service account, `firebase-adminsdk*`. Chỉ kiểm tra tồn tại bằng `git check-ignore`/`Test-Path`.
- Cấu hình client Firebase ≠ bí mật máy chủ; **ẩn cấu hình client không bảo vệ CSDL** (Security Rules, App Check, Auth làm việc đó). Service account/private key/keystore là bí mật thật.
- Không GPS thô, dữ liệu sức khỏe, email, token trong log, analytics, crash report. Analytics: danh sách sự kiện trắng, sau đồng ý.
- Hoạt động riêng tư mặc định; chia sẻ là hành động chủ động.
- Không tuyên bố tuân thủ pháp lý; ghi "cần xác minh".
- Không gửi dữ liệu người dùng tới dịch vụ ngoài mà PO chưa duyệt.
- Hook/permissions là lớp bảo vệ phụ; không tìm cách vòng qua (đổi cách viết lệnh, dùng công cụ khác) khi bị chặn: báo PO.
