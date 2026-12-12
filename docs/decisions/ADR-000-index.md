# ADR – Danh mục quyết định kiến trúc

| Phiên bản | **V0.2** (2026-12-11, cập nhật R10) |
|---|---|

Quy ước: **Accepted** = quyết định do Product Owner xác nhận (R9, R10). **Accepted Direction** = hướng đã chấp nhận nhưng còn điều kiện/spike. **Proposed** = chưa xác nhận. Mọi ADR khác là **Proposed**; không có Human Approval cho các ADR Proposed.

| ADR | Quyết định | Trạng thái |
|---|---|---|
| [ADR-001](ADR-001.md) | Flutter, Android First, iOS thuộc Future Roadmap | Accepted |
| [ADR-002](ADR-002.md) | Offline-first: thiết bị là nguồn dữ liệu chính của hoạt động | Accepted |
| [ADR-003](ADR-003.md) | Firebase Authentication và Cloud Firestore | Accepted |
| [ADR-004](ADR-004.md) | State management và DI: Riverpod | Accepted |
| [ADR-005](ADR-005.md) | Điều hướng: go_router | Accepted |
| [ADR-006](ADR-006.md) | Cơ sở dữ liệu cục bộ: Drift (SQLite) | Accepted |
| [ADR-007](ADR-007.md) | Cấu trúc mã: feature-first, phân lớp thực dụng | Accepted |
| [ADR-008](ADR-008.md) | Ghi GPS nền: dịch vụ foreground kiểu location; chọn plugin hay mã gốc sau spike | Accepted Direction |
| [ADR-009](ADR-009.md) | Bộ lọc GPS, chỉ số và phục hồi phiên | Proposed |
| [ADR-010](ADR-010.md) | Nhà cung cấp bản đồ: Google Maps sau lớp MapView; dự phòng MapLibre | Accepted Direction |
| [ADR-011](ADR-011.md) | Đồng bộ: outbox, ID ở thiết bị, tuyến là tệp nén, LWW | Accepted Direction |
| [ADR-012](ADR-012.md) | Quyền Premium: xác minh phía máy chủ bằng Cloud Functions | Proposed |
| [ADR-013](ADR-013.md) | Tập con dịch vụ Firebase theo giai đoạn | Accepted Direction |
| [ADR-014](ADR-014.md) | Analytics, nhật ký và đồng ý | Accepted Direction |
| [ADR-015](ADR-015.md) | Môi trường và quản lý cấu hình bí mật | Proposed |
| [ADR-016](ADR-016.md) | Địa phương hóa 9 ngôn ngữ và giao diện Light/Dark/System | Proposed |
| [ADR-017](ADR-017.md) | Bước chân và Health Connect | Proposed |
| [ADR-018](ADR-018.md) | Xóa dữ liệu: hoạt động và tài khoản | Accepted Direction |

ADR-000 là chỉ mục này; ràng buộc công nghệ: [technology-constraints.md](technology-constraints.md).
