---
paths:
  - "lib/**"
  - "docs/architecture/**"
  - "docs/decisions/**"
---
# Architecture rules
- Feature-first: `lib/features/<feature>/{presentation,domain,data}`; `domain` chỉ khi có logic. Quy tắc phụ thuộc: `docs/architecture/source-structure.md`.
- `domain` không import Flutter, Firebase, Drift. Feature không import `data` của feature khác.
- Riverpod là state + DI; **phiên ghi hoạt động**: nguồn thật ở DB và dịch vụ ghi, UI chỉ quan sát.
- Mọi dữ liệu hoạt động đọc/ghi qua repository, **local trước**; UI không chờ mạng.
- Ghi GPS không phụ thuộc mạng, bản đồ, Firebase. Bản đồ chỉ đọc dữ liệu đã lưu, qua `MapView`.
- Không ghi từng điểm GPS lên Firestore. Lưu điểm thô đầy đủ (độ chính xác, UTC, mốc đơn điệu, cờ) cho GĐ5.
- Đổi quyết định kiến trúc = cập nhật ADR và xin PO; không đổi âm thầm trong mã.
