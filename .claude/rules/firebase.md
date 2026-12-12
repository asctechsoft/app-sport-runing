---
paths:
  - "firebase.json"
  - "firestore.rules"
  - "firestore.indexes.json"
  - "storage.rules"
  - "functions/**"
  - "lib/**/data/remote/**"
  - "docs/architecture/firebase-architecture.md"
---
# Firebase rules
- **Không** tạo/sửa Firebase project, không deploy, không đổi Console, không kích hoạt Blaze/billing, không tạo hay đổi region (ưu tiên Singapore chỉ là hướng, PO chưa chốt).
- Chỉ làm việc với Emulator khi PO cho phép; không kết nối production.
- Security Rules mặc định từ chối; dữ liệu riêng dưới `users/{uid}`; `entitlements/{uid}` chỉ máy chủ ghi; Premium không dựa trạng thái client tự khai.
- Functions chỉ cho nghiệp vụ cần backend tin cậy (xác minh Play, xóa tài khoản, bộ đếm, thông báo). Không dựng REST cho CRUD thường.
- Ảnh cộng đồng: nén, thumbnail, phân trang (cỡ 20), giới hạn tải lên, bỏ EXIF vị trí.
- Không ghi từng điểm GPS lên Firestore. Không dùng `offset` trong phân trang.
