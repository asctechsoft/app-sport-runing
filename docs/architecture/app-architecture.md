# Flutter App Architecture

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Proposed (ADR-004, 005, 006, 007, 016) |
| Nguyên tắc | Feature-first, phân lớp thực dụng; mỗi quyết định nêu phương án, lý do, ưu/nhược, tác động |

## 1. Tổ chức mã: feature-first + phân lớp thực dụng
| Phương án | Ưu | Nhược | Kết luận |
|---|---|---|---|
| Layer-first (thư mục theo lớp toàn cục) | Quen thuộc | Tính năng rải khắp nơi; khó tách theo giai đoạn | Không chọn |
| **Feature-first, mỗi feature có `presentation / domain / data` khi cần** | Khớp 22 module và 6 giai đoạn; bật/tắt theo giai đoạn; ẩn tính năng chưa làm dễ | Cần kỷ luật để feature không gọi chéo | **Chọn (Proposed)** |
| Clean Architecture đầy đủ cho mọi feature | Tách bạch tối đa | Nhiều lớp/mapper, chậm với tính năng CRUD đơn giản | Không chọn |

Quy tắc áp dụng "thực dụng":
- `domain` (entity, use case, giao diện repository) chỉ có ở feature có logic thật: **activity tracking, activity history/statistics, goals/streak, sync, entitlement**. Các feature chủ yếu giao diện (cài đặt, onboarding, trợ giúp) chỉ có `presentation`.
- Feature chỉ phụ thuộc `core` và `shared`; **không import chéo `data` của feature khác**, chỉ qua giao diện repository ở `domain`.
- Entity domain là lớp Dart thuần (không phụ thuộc Flutter/Firebase/Drift). Model của Drift và DTO Firestore ở `data`, có mapper.

## 2. State management và DI
| Tiêu chí | **Riverpod** | BLoC + get_it | Provider |
|---|---|---|---|
| DI | Có sẵn (provider là DI) | Cần get_it/injectable | Có |
| Kiểm thử | Ghi đè provider dễ | Tốt | Trung bình |
| Luồng dài (GPS stream) | `StreamProvider`/`Notifier` | Rất hợp (event) | Kém |
| Sinh mã | Tùy chọn | Không | Không |
| Phiên bản (pub.dev, 2026-12-11) | `flutter_riverpod` 3.5.0 (MIT) | `flutter_bloc` 9.1.3 (MIT) + `get_it` 9.3.0 | — |

**Đề xuất: Riverpod**, tránh sinh mã ở giai đoạn đầu (không dùng `riverpod_generator` mặc định) để giảm bước build. Hệ quả: đội cần quen khái niệm provider/ref; tránh lạm dụng provider toàn cục. Phiên ghi hoạt động là trạng thái **quan trọng** → đặt trong `Notifier` riêng, **nguồn thật nằm ở DB và dịch vụ ghi**, UI chỉ quan sát.

## 3. Điều hướng
`go_router` 18.2.0 (publisher flutter.dev, BSD-3). Lý do: do Flutter team duy trì, hỗ trợ deep link, `ShellRoute` cho thanh điều hướng đáy. Tác động: **thanh điều hướng đáy theo giai đoạn** (R8: Thống kê không phải tab; không có tab Dinh dưỡng) được cấu hình bởi danh sách tính năng đang bật (feature flag biên dịch), chức năng chưa triển khai bị ẩn. Màn hình ghi hoạt động nằm ngoài shell (toàn màn hình) và **được khôi phục khi mở lại ứng dụng nếu phiên đang chạy**.

## 4. Repository pattern
- Giao diện repository ở `domain`; cài đặt ở `data`.
- Mỗi repository có **hai nguồn**: `LocalDataSource` (Drift) và `RemoteDataSource` (Firestore/Storage, từ GĐ3). Repository **luôn đọc/ghi cục bộ trước**; đồng bộ chạy bởi `SyncEngine` qua outbox (xem `sync-strategy.md`). UI **không bao giờ chờ mạng** để hiển thị hoạt động.
- Luồng đọc: `Stream` từ Drift (truy vấn phản ứng) → UI cập nhật tự động.

## 5. Cơ sở dữ liệu cục bộ
| Phương án | Giấy phép | Phiên bản | Đánh giá |
|---|---|---|---|
| **Drift** (+ `drift_flutter`) | MIT | 2.36.0 / 0.3.1 | Quan hệ, khóa ngoại, migration có kiểm thử, truy vấn tổng hợp (thống kê), `Stream`, giao dịch cho lô điểm GPS. **Chọn** |
| sqflite | BSD-2 | 2.4.6 | Thô, tự viết SQL/migration |
| Isar (gốc) | Apache-2.0 | 3.1.0+1 (2023-04) | Gốc ngừng; nhánh cộng đồng `isar_community` 3.4.1 phụ thuộc cộng đồng nhỏ |
| ObjectBox | Apache-2.0 | 5.3.2 | Mạnh nhưng thêm thư viện gốc, ít hợp truy vấn quan hệ/tổng hợp |
| Hive CE / Sembast | Apache/BSD | 2.25.0 / 3.10.1 | Key-value/document, kém khi cần tổng hợp và quan hệ |
| Floor | Apache-2.0 | 1.5.0 (2024-05) | Ít cập nhật |

Lưu ý: `sqlite3_flutter_libs` đã `0.6.0+eol`; không thêm riêng, dùng `drift_flutter`. Cần kiểm chứng khi chạy `pub get`.

## 6. Xử lý lỗi
- Kiểu kết quả: dùng `sealed class Result<T>` tự viết (Ok/Err) hoặc ngoại lệ có kiểu ở `data`, **không thêm `fpdart`** (tránh phụ thuộc không cần thiết).
- Phân loại: `PermissionFailure`, `LocationUnavailable`, `StorageFailure`, `NetworkFailure`, `AuthFailure`, `SyncConflict`, `Unexpected`.
- **Lỗi đồng bộ/mạng không bao giờ làm gián đoạn ghi hoạt động**; hiển thị trạng thái đồng bộ nền.
- Lỗi chưa bắt: `FlutterError.onError` và `PlatformDispatcher.onError` → ghi Crashlytics (đã lọc dữ liệu nhạy cảm).

## 7. Ghi nhật ký
Giao diện `AppLogger` riêng của dự án; mặc định cài đặt bằng `logger` 2.8.0 (MIT) ở bản debug; bản release chỉ gửi **mức cảnh báo trở lên** tới Crashlytics. Bộ lọc: **cấm tọa độ, giá trị sức khỏe, email, token** (xem `security-privacy.md` mục 6). `talker` không chọn (nhiều tính năng hơn nhu cầu).

## 8. Địa phương hóa
`flutter_localizations` (SDK) + `gen-l10n` (ARB) + `intl` 0.20.3; 9 ngôn ngữ theo yêu cầu; locale mặc định theo hệ thống, người dùng đổi trong Cài đặt. Quy tắc: không chuỗi cứng trong UI; **định dạng số, ngày, đơn vị theo locale và cài đặt đơn vị**; văn bản overlay onboarding (R9) nằm trong ARB. Nội dung dịch do ai thực hiện và quy trình kiểm duyệt: chưa quyết (ngoài phạm vi kiến trúc).

## 9. Quản lý giao diện
`ThemeData` Light và Dark từ token trong `design-system.md`; `ThemeMode.system` mặc định; lựa chọn lưu ở `shared_preferences` và đọc **trước khi mở DB** để tránh nhấp nháy. Dark chưa có ảnh thiết kế (gap đã ghi) nên token Dark là **đề xuất**.

## 10. Thực thi nền
| Nhu cầu | Cơ chế đề xuất | Ghi chú |
|---|---|---|
| Ghi GPS khi tắt màn hình | Dịch vụ foreground kiểu `location` | Xem `activity-tracking-architecture.md` |
| Đồng bộ dữ liệu | Chạy khi ứng dụng mở + `workmanager` (0.10.10) định kỳ có điều kiện mạng (GĐ3) | Không đảm bảo đúng giờ (hệ điều hành trì hoãn) |
| Nhắc nhở GĐ2 | `flutter_local_notifications` 23.0.4 | Báo thức chính xác có chính sách riêng, cần đánh giá khi làm GĐ2 |
| Thông báo cộng đồng GĐ4 | FCM | — |

## 11. Dịch vụ theo nền tảng
Giao diện Dart ở `core/platform`: `LocationService`, `ForegroundTracker`, `StepSource`, `HealthSource`, `BillingService`. Cài đặt Android ở `platform`/Kotlin khi cần. iOS **chưa** thiết kế; giao diện giữ trung tính để sau này thêm cài đặt iOS.

## 12. Kiểm thử (định hướng)
Unit (domain, bộ lọc GPS, tính chỉ số bằng tuyến mẫu), Widget (màn hình chính, `Dark/Light`, 9 locale chọn mẫu), Integration (luồng ghi → lưu → xem bằng GPS giả), Test thiết bị thật cho nền/pin (không thay thế được bằng giả lập). Chi tiết nằm ở `architecture-quality-gate.md` mục kiểm chứng.

---
*Hết App Architecture V0.1.*
