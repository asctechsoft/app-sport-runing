# Source Structure (Flutter) – mô tả cấp kiến trúc

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Proposed (ADR-007). **Chỉ mô tả; chưa tạo thư mục, chưa chạy `flutter create`** |
| Gói ứng dụng | Một package Flutter (không monorepo) ở GĐ đầu; tách package khi có lý do rõ |

```
app_sport_running/                         (gốc dự án; tên tạm thời)
├─ pubspec.yaml
├─ analysis_options.yaml                    (quy tắc lint)
├─ l10n.yaml                                (cấu hình gen-l10n)
├─ .gitignore                               (xem security-privacy mục 7; CHƯA tạo)
├─ firebase.json / firestore.rules / firestore.indexes.json / storage.rules   (CHỈ khi được phép làm Firebase; chưa tạo)
├─ functions/                               (Cloud Functions, GĐ3–5; chưa tạo)
├─ android/
│  └─ app/src/{dev,staging,prod}/google-services.json   (theo flavor; ngoài Git)
├─ assets/
│  ├─ images/ (img_logo.png, …)   ├─ video/ (3 onboarding_*.mp4)   └─ fonts/
├─ lib/
│  ├─ main_dev.dart, main_staging.dart, main_prod.dart  (điểm vào theo flavor)
│  ├─ bootstrap/            khởi tạo: ràng buộc Flutter, Firebase (khi có), DB, ghi lỗi, ProviderScope
│  ├─ app/                  MaterialApp.router, tuyến (go_router), theme, locale
│  ├─ core/
│  │  ├─ config/            cờ tính năng theo giai đoạn, môi trường
│  │  ├─ error/             Result, Failure
│  │  ├─ logging/           AppLogger + bộ lọc dữ liệu nhạy cảm
│  │  ├─ platform/          giao diện: LocationService, ForegroundTracker, StepSource, HealthSource, BillingService
│  │  ├─ time_units/        định dạng thời gian, đơn vị, pace/speed
│  │  └─ utils/
│  ├─ shared/               widget dùng chung (nút, thẻ, hộp thoại, trạng thái Loading/Empty/Error), design tokens
│  ├─ data/                 hạ tầng dùng chung
│  │  ├─ local/             Drift: database, bảng, DAO, migration
│  │  ├─ remote/            Firestore/Storage clients (GĐ3)
│  │  └─ sync/              outbox, SyncEngine (GĐ3)
│  ├─ features/
│  │  ├─ onboarding/        presentation
│  │  ├─ permissions/       presentation + domain nhẹ
│  │  ├─ tracking/          presentation, domain (máy trạng thái, bộ lọc, chỉ số), data (nguồn vị trí, nhật ký phục hồi)
│  │  ├─ map/               MapView trừu tượng + cài đặt nhà cung cấp
│  │  ├─ history/           danh sách, chi tiết, sửa, xóa
│  │  ├─ statistics/
│  │  ├─ settings/          ngôn ngữ, giao diện, đơn vị, Auto Pause, quyền riêng tư
│  │  ├─ profile_health/    thông tin cá nhân, cân nặng, bước chân, mục tiêu, Streak (GĐ2)
│  │  ├─ account/           Auth, chuyển dữ liệu cục bộ (GĐ3)
│  │  ├─ community/         hồ sơ, bài đăng, bình luận, thích, theo dõi, báo cáo (GĐ4)
│  │  ├─ subscription/      Premium, Play Billing, quảng cáo (GĐ5)
│  │  └─ export_analytics/  GPX, phân tích nâng cao (GĐ5)
│  └─ l10n/                 app_*.arb (9 ngôn ngữ), tệp sinh
├─ test/
│  ├─ unit/                 domain, bộ lọc GPS, chỉ số, outbox, mapper
│  ├─ widget/               màn hình, Light/Dark, vài locale
│  └─ fixtures/             tuyến GPX/JSON mẫu
├─ integration_test/        ghi → lưu → xem với GPS giả; phục hồi
└─ tool/ hoặc scripts/      quét nhật ký tìm tọa độ, kiểm tra thiếu chuỗi dịch
```
Quy tắc phụ thuộc: `features/* → core, shared, data (qua giao diện domain)`; `core` không phụ thuộc `features`; `domain` không import Flutter/Firebase/Drift; feature **không import `data` của feature khác**.
Thư mục `domain` chỉ tạo ở feature cần logic; không tạo thư mục rỗng.
Tên gói, tên thư mục chi tiết do kiến trúc sư; điều chỉnh khi bắt đầu triển khai theo ADR.

---
*Hết Source Structure V0.1.*
