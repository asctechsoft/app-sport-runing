# Integration Contracts

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – hợp đồng ở mức giao diện, Proposed. Không phải đặc tả API cuối |

## 1. Giao diện nội bộ (Dart, ở `domain`)
| Giao diện | Trách nhiệm | Lỗi trả về |
|---|---|---|
| `TrackingController` | `start(type, env)`, `pause()`, `resume()`, `stop()`, `discard()`, `recover(choice)`; `Stream<TrackingState>` | `PermissionFailure`, `LocationUnavailable`, `StorageFailure` |
| `ActivityRepository` | CRUD hoạt động, truy vấn danh sách/chi tiết, thống kê, đánh dấu xóa | `StorageFailure` |
| `TrackPointRepository` | Ghi lô điểm, đọc theo phiên, rút gọn | `StorageFailure` |
| `LocationService` (nền tảng) | Luồng vị trí đã chuẩn hóa (`Position` nội bộ), trạng thái quyền, bật/tắt dịch vụ foreground | `PermissionFailure` |
| `StepSource` / `HealthSource` | Bước chân; đọc/ghi Health Connect (GĐ2) | `Unsupported`, `PermissionDenied` |
| `MapView` (widget) | `polylines`, `markers`, `camera`, `onReady`, `style` — trung lập nhà cung cấp | — |
| `SyncEngine` | `enqueue`, `runOnce`, `status` (GĐ3) | `NetworkFailure`, `AuthFailure` |
| `AuthRepository` | đăng nhập/đăng xuất/xóa tài khoản (GĐ3) | `AuthFailure` |
| `EntitlementRepository` | `Stream<Entitlement>` đọc từ `entitlements/{uid}`, `refresh()` | `NetworkFailure` |
| `BillingService` | truy vấn sản phẩm, mua, khôi phục; gửi token tới Function (GĐ5) | `BillingFailure` |
| `AnalyticsService` | `log(event)` — **danh sách sự kiện hợp lệ cố định** (xem security-privacy mục 5) | không ném lỗi |
| `AppLogger` | ghi nhật ký có lọc | — |

## 2. Hợp đồng Firestore/Storage
Đường dẫn và nguyên tắc ở `firebase-architecture.md` mục 3–5; trường hoạt động ở `data-model.md` mục 3 (có `schema_version`). **Client phải bỏ qua trường chưa biết**, máy chủ không đổi nghĩa trường đã công bố.

## 3. Cloud Functions (callable/trigger) [Proposed]
| Tên | Loại | GĐ | Vào | Ra | Ghi chú |
|---|---|---|---|---|---|
| `verifyPurchase` | callable | 5 | `purchaseToken`, `productId` | trạng thái entitlement | Xác minh với Google Play, ghi `entitlements/{uid}`; **idempotent** |
| `onPurchaseNotification` | HTTP (Pub/Sub) | 5 | thông báo Play | — | Cập nhật hủy/gia hạn/hết hạn. Cần cấu hình Real-time Developer Notifications (**chưa xác minh chi tiết**) |
| `deleteAccount` | callable | 3–4 | — (dựa trên `auth.uid`) | trạng thái | Xóa đệ quy; ghi log không PII |
| `onLikeWrite`, `onCommentWrite` | trigger | 4 | — | cập nhật đếm, gửi FCM | Đếm chính xác; hạn chế ghi nóng |
| `onFollowWrite` | trigger | 4 | — | cập nhật đếm, FCM | — |
| `onReportCreate` | trigger | 4 | — | hàng đợi quản trị | Phạm vi kiểm duyệt chưa quyết |
Số Functions tối thiểu theo từng GĐ; **không có Functions ở GĐ1–2**.

## 4. Google Play Billing
Chỉ mua trong ứng dụng qua `in_app_purchase` (3.3.2); sản phẩm theo yêu cầu: gói tháng 39.000đ, gói năm (tham chiếu 327.600đ), dùng thử 1 tháng (**giá/ưu đãi cấu hình ở Play Console; chưa tạo**). Entitlement chỉ có hiệu lực khi `entitlements/{uid}` do máy chủ ghi; cache cục bộ có **hạn** (ví dụ 7 ngày) cho phép dùng offline; hết hạn cache và không kết nối được → hạ về Free cho tính năng Premium **hoặc** gia hạn ân hạn (**quyết định chưa có, PO xác nhận**).

## 5. AdMob
`google_mobile_ads` 9.3.0; chỉ GĐ5, chỉ người dùng Free; **không hiển thị trong màn ghi hoạt động**; có công cụ đồng ý (UMP); không tải quảng cáo khi chưa có đồng ý ở khu vực yêu cầu (xác minh pháp lý theo khu vực). Dữ liệu GPS/sức khỏe **không** chuyển cho mạng quảng cáo.

## 6. Hợp đồng bản đồ
Nhà cung cấp chỉ biết tới `MapView`. Đổi nhà cung cấp = thay cài đặt `MapView` + khóa; không đổi miền nghiệp vụ.

## 7. Phiên bản và tương thích
`schema_version` (dữ liệu), `format_version` (tệp tuyến), `app_version` (bản ghi), `minSupportedVersion` qua Remote Config để buộc cập nhật khi đổi hợp đồng phá vỡ **[Proposed]**.

---
*Hết Integration Contracts V0.1.*
