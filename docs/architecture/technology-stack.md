# Technology Stack – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.2** (Batch 0, mục 7) – Draft; mọi lựa chọn ngoài mục 1 là **Proposed** |
| Ngày đánh giá | 2026-12-11 |
| Nguồn dữ liệu thư viện | API công khai của pub.dev (phiên bản mới nhất, ngày phát hành, giấy phép theo nhãn `license:` của pub.dev, publisher, điểm pub, lượt tải 30 ngày). **Chưa chạy `pub get`**, nên chưa có kết quả giải quyết phụ thuộc |
| Môi trường máy hiện tại | Flutter 3.50.0 (stable, 2026-11-09), Dart 3.14.0, JDK 17.0.12, Android SDK platforms 36, 36.1, 37.0 (đọc từ máy) |

## 1. Ràng buộc đã xác nhận
Flutter; Android First (iOS: Future Roadmap); Firebase Authentication; Cloud Firestore; Offline-first; 9 ngôn ngữ; Light/Dark/System (`docs/decisions/technology-constraints.md`).

## 2. Tóm tắt đề xuất (Proposed)

| Lĩnh vực | Đề xuất | Phương án đã loại | ADR |
|---|---|---|---|
| Kiến trúc | Feature-first, phân lớp thực dụng (presentation / domain / data); domain chỉ ở feature có logic | Clean Architecture đầy đủ cho mọi feature | ADR-007 |
| State management + DI | Riverpod (`flutter_riverpod`) | BLoC + get_it; Provider | ADR-004 |
| Điều hướng | `go_router` | auto_route | ADR-005 |
| CSDL cục bộ | **Drift (SQLite)** + `drift_flutter` | Isar (bản gốc ngừng 2023), ObjectBox, Hive, Sembast, sqflite | ADR-006 |
| Ghi nền Android | Dịch vụ foreground kiểu `location`; bắt đầu bằng `geolocator` (luồng vị trí kèm thông báo foreground) và **spike bắt buộc**; dự phòng dịch vụ gốc Kotlin | Chỉ plugin chạy trên engine Dart mà không kiểm chứng | ADR-008 |
| Bản đồ | Lớp trừu tượng `MapView`; **Google Maps** (`google_maps_flutter`) cho GĐ1 (PO cho dùng tạm 2026-12-13; điều khoản/SKU chưa xác minh; mặc định tắt, bật bằng `--dart-define=GOOGLE_MAPS=true` và khóa trong `android/local.properties`); dự phòng MapLibre | Mapbox; flutter_map + FMTC (GPL-3.0) | ADR-010 |
| Đồng bộ | Outbox cục bộ, ID hoạt động sinh ở thiết bị (idempotent), last-writer-wins theo `rev`, tombstone | Dùng Firestore làm nguồn chính | ADR-011 |
| Quyền Premium | Cloud Function xác minh với Google Play, ghi `entitlements/{uid}`; client chỉ đọc | Client tự khai | ADR-012 |
| Dịch vụ Firebase | Theo giai đoạn (mục 4) | Tích hợp tất cả | ADR-013 |
| Địa phương hóa | `gen-l10n` (ARB) + `intl`; 9 ngôn ngữ | Thư viện bên thứ ba | ADR-016 |
| Giao diện | `ThemeData` Light/Dark, `ThemeMode.system` mặc định | — | ADR-016 |

## 3. Chi tiết thư viện đã đánh giá
Cột **Đề xuất**: thư viện dùng ở giai đoạn nào hoặc lý do loại. Mọi giá trị trong bảng lấy từ pub.dev tại thời điểm đánh giá; **điểm pub và lượt tải chỉ là chỉ báo, không thay thế đánh giá bảo trì**.

### Nền tảng và Firebase (mục tiêu công nghệ do PO xác nhận)

| Gói | Phiên bản mới nhất | Ngày phát hành | Giấy phép | Publisher | Pub points | Tải 30 ngày | Vai trò | Nhận xét | Đề xuất |
|---|---|---|---|---|---|---|---|---|---|
| `firebase_core` | 5.2.0 | 2026-11-16 | bsd-3-clause | firebase.google.com | 160 | 6,569,923 | Khởi tạo Firebase | Bắt buộc khi dùng bất kỳ dịch vụ Firebase | GĐ3 (Auth/Firestore); GĐ1 chỉ nếu dùng Crashlytics/Analytics |
| `firebase_auth` | 7.1.0 | 2026-11-16 | bsd-3-clause | firebase.google.com | 160 | 2,456,333 | Authentication | PO xác nhận | GĐ3 |
| `google_sign_in` | 7.2.0 | 2025-09-17 | bsd-3-clause | flutter.dev | 150 | 2,880,238 | Đăng nhập Google | Có trong thiết kế UI-26; phiên bản 7.x đổi API so với 6.x | GĐ3 |
| `cloud_firestore` | 7.2.0 | 2026-11-16 | bsd-3-clause | firebase.google.com | 150 | 1,797,789 | Cloud Firestore | PO xác nhận; có bộ nhớ đệm ngoại tuyến sẵn | GĐ3 |
| `firebase_storage` | 14.1.0 | 2026-11-16 | bsd-3-clause | firebase.google.com | 140 | 1,032,750 | Cloud Storage for Firebase | Cần gói Blaze (xem cost-estimation) | GĐ3–4 |
| `cloud_functions` | 7.1.0 | 2026-11-16 | bsd-3-clause | firebase.google.com | 160 | 859,012 | Gọi Cloud Functions (callable) | Chỉ dùng cho nghiệp vụ cần backend tin cậy | GĐ4–5 |
| `firebase_messaging` | 17.1.0 | 2026-11-16 | bsd-3-clause | firebase.google.com | 160 | 4,806,768 | FCM | Chỉ cho thông báo cộng đồng; nhắc nhở GĐ2 dùng thông báo cục bộ | GĐ4 |
| `firebase_crashlytics` | 6.1.0 | 2026-11-16 | bsd-3-clause | firebase.google.com | 160 | 2,618,304 | Crashlytics | No-cost (trang giá Firebase) | GĐ1 |
| `firebase_analytics` | 13.1.0 | 2026-11-16 | bsd-3-clause | firebase.google.com | 160 | 2,672,791 | Analytics | Cần đồng ý; không GPS thô/sức khỏe | GĐ1 (sau khi chốt đồng ý) |
| `firebase_performance` | 0.12.2 | 2026-11-16 | bsd-3-clause | firebase.google.com | 160 | 704,630 | Performance Monitoring | Hữu ích nhưng thêm chi phí pin/dung lượng; chưa cần | Hoãn (đánh giá sau) |
| `firebase_remote_config` | 7.1.0 | 2026-11-16 | bsd-3-clause | firebase.google.com | 160 | 1,499,332 | Remote Config | Ngưỡng cấu hình (60 s/100 m), cờ tính năng; trang giá nêu mức trả phí từ 2026-09-01 khi vượt 100.000 lượt/ngày | GĐ1 (tùy chọn) |
| `firebase_app_check` | 0.5.2 | 2026-11-16 | bsd-3-clause | firebase.google.com | 160 | 835,521 | App Check | Chống lạm dụng Firestore/Functions; không cần khi chưa có backend | GĐ3 |
| `in_app_purchase` | 3.3.2 | 2026-12-10 | bsd-3-clause | flutter.dev | 160 | 994,239 | Google Play Billing | Gói của flutter.dev bọc Play Billing | GĐ5 |
| `google_mobile_ads` | 9.3.0 | 2026-12-09 | apache-2.0 | google.dev | 160 | 1,186,752 | AdMob | Gồm công cụ đồng ý (UMP) | GĐ5 |

### Kiến trúc ứng dụng

| Gói | Phiên bản mới nhất | Ngày phát hành | Giấy phép | Publisher | Pub points | Tải 30 ngày | Vai trò | Nhận xét | Đề xuất |
|---|---|---|---|---|---|---|---|---|---|
| `flutter_riverpod` | 3.5.0 | 2026-11-06 | mit | dash-overflow.net | 140 | 4,705,364 | State management + DI | Ưu tiên chọn | GĐ1 |
| `riverpod_annotation` | 4.0.8 | 2026-11-06 | mit | dash-overflow.net | 130 | 1,525,067 | Sinh mã Riverpod (tùy chọn) | Không bắt buộc; tránh nếu muốn ít sinh mã | Tùy chọn |
| `flutter_bloc` | 9.1.3 | 2026-12-07 | mit | bloclibrary.dev | 160 | 2,490,153 | State management (phương án so sánh) | Mạnh về sự kiện/luồng; cần DI riêng | Không chọn |
| `get_it` | 9.3.0 | 2026-09-19 | mit | flutter-it.dev | 160 | 2,587,807 | Service locator (phương án so sánh) | Không cần nếu dùng Riverpod | Không chọn |
| `go_router` | 18.2.0 | 2026-12-07 | bsd-3-clause | flutter.dev | 150 | 5,946,955 | Điều hướng | Publisher flutter.dev | GĐ1 |
| `auto_route` | 11.2.0 | 2026-09-21 | mit | codeness.ly | 160 | 401,139 | Điều hướng (so sánh) | Sinh mã | Không chọn |
| `freezed` | 4.0.3 | 2026-10-17 | mit | dash-overflow.net | 160 | 3,135,185 | Model bất biến (tùy chọn) | Sinh mã; chỉ dùng cho domain model phức tạp | Tùy chọn |
| `json_serializable` | 6.15.2 | 2026-10-20 | bsd-3-clause | google.dev | 160 | 4,639,202 | JSON (tùy chọn) | Dùng cho DTO Firestore khi cần | Tùy chọn |
| `intl` | 0.20.3 | 2026-06-25 | bsd-3-clause | dart.dev | 160 | 15,279,713 | Định dạng và dịch (gen-l10n) | Dùng với flutter_localizations của SDK | GĐ1 |
| `shared_preferences` | 2.5.6 | 2026-10-05 | bsd-3-clause | flutter.dev | 160 | 10,284,231 | Tùy chọn giao diện/ngôn ngữ dùng lúc khởi động | Nhẹ, đọc nhanh trước khi mở DB | GĐ1 |
| `logger` | 2.8.0 | 2026-09-05 | mit | sourcehorizon.org | 150 | 3,802,706 | Ghi nhật ký | Bọc sau giao diện riêng để lọc dữ liệu nhạy cảm | GĐ1 |
| `talker` | 5.3.0 | 2026-11-29 | mit | frezycode.com | 160 | 367,468 | Ghi nhật ký (so sánh) | Nhiều tính năng hơn mức cần | Không chọn |
| `uuid` | 4.7.0 | 2026-12-09 | mit | yuli.dev | 160 | 19,867,743 | Sinh ID hoạt động (idempotency) | UUID v4/v7 phía thiết bị | GĐ1 |
| `mocktail` | 1.0.5 | 2026-04-10 | mit | felangel.dev | 160 | 3,964,189 | Test double | Test | GĐ1 |

### Cơ sở dữ liệu cục bộ

| Gói | Phiên bản mới nhất | Ngày phát hành | Giấy phép | Publisher | Pub points | Tải 30 ngày | Vai trò | Nhận xét | Đề xuất |
|---|---|---|---|---|---|---|---|---|---|
| `drift` | 2.36.0 | 2026-12-09 | mit | simonbinder.eu | 160 | 2,162,514 | SQLite ORM | Ưu tiên chọn: quan hệ, migration, truy vấn phản ứng | GĐ1 |
| `drift_flutter` | 0.3.1 | 2026-07-11 | mit | simonbinder.eu | 160 | 669,548 | Mở DB trên Flutter | Đi kèm drift | GĐ1 |
| `drift_dev` | 2.36.0 | 2026-12-09 | mit | simonbinder.eu | 130 | 1,658,981 | Sinh mã drift | Dev dependency | GĐ1 |
| `sqlite3_flutter_libs` | 0.6.0+eol | 2026-02-15 | mit | simonbinder.eu | 150 | 650,574 | Thư viện SQLite gốc (cách cũ) | Phiên bản 0.6.0+eol: **không còn làm gì** (README gói); không phụ thuộc trực tiếp. Có mặt như **phụ thuộc gián tiếp tương thích** do `drift_flutter` 0.3.1 khai báo (V0.2, Batch 0) | Không dùng trực tiếp; chấp nhận gián tiếp |
| `sqlcipher_flutter_libs` | 0.7.0+eol | – | – | simonbinder.eu | – | – | Thư viện SQLCipher (cách cũ) | README gói: từ 0.7.0 "no longer does anything"; gián tiếp qua `drift_flutter`. SQLite do `package:sqlite3` 3.x cung cấp bằng build hook. **Không** dùng mã hóa CSDL ở GĐ1 | Gián tiếp, không dùng |
| `sqflite` | 2.4.6 | 2026-11-10 | bsd-2-clause | tekartik.com | 160 | 4,473,724 | SQLite thô (so sánh) | Không có sinh mã/migration tiện | Không chọn |
| `isar` | 3.1.0+1 | 2023-04-25 | apache-2.0 | isar.dev | 130 | 4,654 | NoSQL (so sánh) | Bản gốc ngừng từ 2023-04 | Không chọn |
| `isar_community` | 3.4.1 | 2026-10-13 | apache-2.0 | isar-community.dev | 140 | 116,764 | Nhánh cộng đồng của Isar | Phụ thuộc cộng đồng nhỏ | Không chọn |
| `objectbox` | 5.3.2 | 2026-05-20 | apache-2.0 | objectbox.io | 160 | 149,105 | NoSQL (so sánh) | Apache-2.0; thêm phụ thuộc thư viện gốc | Không chọn |
| `hive_ce` | 2.25.0 | 2026-12-10 | apache-2.0, bsd-3-clause | iodesignteam.com | 160 | 1,393,221 | Key-value (so sánh) | Không phù hợp truy vấn quan hệ/lô điểm GPS | Không chọn |
| `sembast` | 3.10.1 | 2026-11-09 | bsd-3-clause | tekartik.com | 160 | 510,094 | Document store (so sánh) | Không phù hợp dữ liệu có quan hệ | Không chọn |
| `floor` | 1.5.0 | 2024-05-08 | apache-2.0 | pinch.nl | 110 | 31,461 | ORM (so sánh) | Cập nhật cuối 2024-05 | Không chọn |

### Định vị, cảm biến, nền, sức khỏe

| Gói | Phiên bản mới nhất | Ngày phát hành | Giấy phép | Publisher | Pub points | Tải 30 ngày | Vai trò | Nhận xét | Đề xuất |
|---|---|---|---|---|---|---|---|---|---|
| `geolocator` | 14.2.0 | 2026-12-07 | mit | baseflow.com | 160 | 3,470,929 | Luồng vị trí + thông báo dịch vụ foreground (Android) | MIT; ứng viên chính cho GĐ1 (cần kiểm chứng bằng prototype) | GĐ1 (spike) |
| `flutter_foreground_task` | 11.0.3 | 2026-09-07 | mit | pravera.me | 150 | 321,204 | Dịch vụ foreground tổng quát | Ứng viên bổ sung nếu geolocator không đủ | Dự phòng |
| `flutter_background_service` | 5.1.0 | 2024-12-21 | mit | maseka.dev | 140 | 117,197 | Dịch vụ nền (so sánh) | Cập nhật cuối 2024-12 | Không chọn |
| `location` | 10.2.0 | 2026-11-12 | mit | bernos.dev | 150 | 262,885 | Vị trí (so sánh) | Ít người dùng hơn geolocator | Không chọn |
| `background_locator_2` | 2.0.6 | 2023-03-08 | mit | — | 120 | 473 | Vị trí nền (so sánh) | Ngừng từ 2023 | Không chọn |
| `workmanager` | 0.10.10 | 2026-09-07 | mit | fluttercommunity.dev | 140 | 474,179 | Công việc nền định kỳ/đồng bộ | Không dùng để ghi GPS | GĐ3 |
| `sensors_plus` | 7.1.1 | 2026-10-01 | bsd-3-clause | fluttercommunity.dev | 160 | 980,091 | Cảm biến gia tốc/con quay (Trong nhà) | BSD-3; publisher fluttercommunity.dev | GĐ1 (spike Trong nhà) |
| `pedometer` | 4.2.0 | 2026-02-24 | mit | cachet.dk | 160 | 28,408 | Đếm bước (cảm biến thiết bị) | MIT | GĐ2 (spike) |
| `health` | 14.0.0 | 2026-11-20 | mit | carp.dk | 150 | 271,781 | Health Connect (Android) / HealthKit | MIT; phiên bản 14; cần đánh giá phạm vi quyền | GĐ2 (spike) |
| `permission_handler` | 13.1.1 | 2026-12-07 | mit | baseflow.com | 160 | 4,443,394 | Quyền chạy | Publisher baseflow.com | GĐ1 |
| `wakelock_plus` | 1.8.2 | 2026-10-22 | bsd-3-clause | fluttercommunity.dev | 160 | 3,041,647 | Giữ màn hình sáng khi ghi (tùy chọn) |  | Tùy chọn |
| `battery_plus` | 7.1.2 | 2026-10-01 | bsd-3-clause | fluttercommunity.dev | 150 | 638,558 | Trạng thái pin | Chỉ để chẩn đoán | Tùy chọn |
| `connectivity_plus` | 7.3.2 | 2026-10-01 | bsd-3-clause | fluttercommunity.dev | 160 | 4,918,407 | Trạng thái mạng | Chỉ gợi ý; không thay thế kiểm tra lỗi thật | GĐ3 |
| `flutter_local_notifications` | 23.0.4 | 2026-11-23 | bsd-3-clause | dexterx.dev | 150 | 4,497,708 | Nhắc nhở cục bộ |  | GĐ2 |

### Bản đồ

| Gói | Phiên bản mới nhất | Ngày phát hành | Giấy phép | Publisher | Pub points | Tải 30 ngày | Vai trò | Nhận xét | Đề xuất |
|---|---|---|---|---|---|---|---|---|---|
| `google_maps_flutter` | 2.20.1 | 2026-12-03 | bsd-3-clause | flutter.dev | 150 | 1,312,060 | Google Maps | Publisher flutter.dev; BSD-3 | GĐ1 (PO duyệt dùng tạm 2026-12-13) |
| `maplibre_gl` | 0.28.1 | 2026-11-24 | bsd-3-clause | maplibre.org | 160 | 201,640 | MapLibre GL (Flutter) | BSD-3; publisher maplibre.org | Phương án thay thế |
| `maplibre` | 0.4.1 | 2026-12-02 | bsd-3-clause | maplibre.org | 160 | 33,608 | MapLibre (gói mới) | Phiên bản 0.4.x: chưa ổn định | Theo dõi |
| `mapbox_maps_flutter` | 3.37.0 | 2026-12-10 | bsd-3-clause, mit | mapbox.com | 160 | 168,388 | Mapbox | BSD-3/MIT gói; dịch vụ tính phí theo MAU | Không chọn |
| `flutter_map` | 8.4.0 | 2026-12-01 | bsd-3-clause | fleaflet.dev | 150 | 1,346,261 | Bản đồ thuần Dart | BSD-3; nguồn tile do ta chọn | Phương án thay thế |
| `flutter_map_tile_caching` | 10.1.1 | 2025-03-09 | gpl-3.0 | jaffaketchup.dev | 130 | 17,380 | Tải/lưu tile cho flutter_map | **GPL-3.0**: không tương thích phân phối đóng | Không dùng |

### Khác

| Gói | Phiên bản mới nhất | Ngày phát hành | Giấy phép | Publisher | Pub points | Tải 30 ngày | Vai trò | Nhận xét | Đề xuất |
|---|---|---|---|---|---|---|---|---|---|
| `gpx` | 2.5.0 | 2026-07-08 | apache-2.0 | kb-apps.com | 160 | 24,838 | Đọc/ghi GPX | Apache-2.0; dùng GĐ5 | GĐ5 |
| `xml` | 7.2.0 | 2026-12-04 | mit | lukas-renggli.ch | 150 | 21,111,160 | XML (phụ thuộc của gpx) |  | GĐ5 |
| `image_picker` | 1.2.4 | 2026-10-06 | apache-2.0, bsd-3-clause | flutter.dev | 160 | 6,693,834 | Chọn ảnh hoạt động |  | GĐ1 |
| `video_player` | 2.14.1 | 2026-10-02 | bsd-3-clause | flutter.dev | 140 | 4,510,822 | Phát 3 video onboarding | Publisher flutter.dev | GĐ1 |
| `flutter_secure_storage` | 11.2.0 | 2026-09-16 | bsd-3-clause | steenbakker.dev | 160 | 7,006,063 | Lưu bí mật nhỏ trên thiết bị | Chỉ dùng nếu thật cần | Tùy chọn |
| `url_launcher` | 6.3.3 | 2026-10-02 | bsd-3-clause | flutter.dev | 160 | 10,734,925 | Mở liên kết (điều khoản, cài đặt) |  | GĐ1 |
| `package_info_plus` | 10.2.2 | 2026-10-01 | bsd-3-clause | fluttercommunity.dev | 150 | 8,419,051 | Phiên bản ứng dụng |  | GĐ1 |
| `device_info_plus` | 13.3.0 | 2026-10-01 | bsd-3-clause | fluttercommunity.dev | 150 | 5,203,580 | Thông tin thiết bị (chẩn đoán) |  | Tùy chọn |

## 4. Dịch vụ Firebase và Google theo giai đoạn (Proposed)

| Dịch vụ | GĐ1 | GĐ2 | GĐ3 | GĐ4 | GĐ5 | GĐ6 | Lý do / điều kiện |
|---|---|---|---|---|---|---|---|
| Firebase Authentication | — | — | ✔ | ✔ | ✔ | ✔ | GĐ1–2 không cần tài khoản (CR-04) |
| Cloud Firestore | — | — | ✔ | ✔ | ✔ | ✔ | Replica đồng bộ + cộng đồng |
| Cloud Storage for Firebase | — | — | ✔ (tuyến, ảnh) | ✔ (ảnh bài) | ✔ | ✔ | Trang giá Firebase: cột Spark ghi "Not applicable" → cần Blaze |
| Cloud Functions | — | — | tùy chọn | ✔ | ✔ | ✔ | Bắt buộc cho xác minh Premium, bộ đếm, xóa tài khoản, thông báo; cần Blaze |
| FCM | — | — | — | ✔ | ✔ | ✔ | Nhắc nhở GĐ2 dùng thông báo cục bộ |
| Analytics | ✔ (sau khi chốt đồng ý) | ✔ | ✔ | ✔ | ✔ | ✔ | Dữ liệu tối thiểu, không GPS thô/sức khỏe |
| Crashlytics | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | Nhật ký lỗi đã lọc dữ liệu nhạy cảm |
| Performance Monitoring | — | — | tùy | tùy | tùy | tùy | Hoãn; không cần để đạt yêu cầu |
| Remote Config | tùy chọn | tùy chọn | ✔ | ✔ | ✔ | ✔ | Ngưỡng và cờ tính năng; lưu ý giá từ 2026-09-01 khi vượt 100.000 lượt/ngày |
| App Check | — | — | ✔ | ✔ | ✔ | ✔ | Khi có Firestore/Functions/Storage |
| App Distribution | ✔ | ✔ | ✔ | ✔ | ✔ | ✔ | Phát hành bản thử nội bộ |
| Google Play Billing | — | — | — | — | ✔ | ✔ | Gói `in_app_purchase` |
| AdMob | — | — | — | — | ✔ | ✔ | Free có quảng cáo từ GĐ5 |

## 5. Tương thích và rủi ro phiên bản
1. Các thư viện đề xuất yêu cầu Dart SDK tối đa `^3.13.0` (google_maps_flutter), `>=3.13.0` (freezed); Dart cài trên máy là 3.14.0, nên **ràng buộc SDK khai báo không loại trừ** phiên bản máy. Việc giải quyết phụ thuộc thật chỉ biết sau `flutter pub get` (chưa làm).
2. Mức Firebase: `firebase_core` 5.2.0, `firebase_auth` 7.1.0, `cloud_firestore` 7.2.0, `firebase_storage` 14.1.0, `firebase_messaging` 17.1.0, `cloud_functions` 7.1.0 đều phát hành 2026-11-16 từ cùng publisher; nên cố định cùng lúc theo bộ (FlutterFire BoM).
3. `sqlite3_flutter_libs` đã `+eol`; dùng `drift_flutter` (không thêm thư viện này).
4. `flutter_map_tile_caching` giấy phép GPL-3.0: **không dùng**.
5. `google_sign_in` 7.2.0: API đã thay đổi so với 6.x; cần đọc tài liệu gói khi triển khai.
6. Google Play: từ 2026-08-31 ứng dụng mới và bản cập nhật phải nhắm API 36 trở lên (theo tài liệu Android Developers đọc ngày đánh giá). `targetSdk` đề xuất **36**; `minSdk` đề xuất **28** (Health Connect tương thích từ SDK 28) — **Proposed**, độ phủ thiết bị **chưa kiểm chứng**.
7. Điều chưa kiểm chứng: hành vi từng gói trên thiết bị thật, kích thước APK, xung đột phiên bản giữa các plugin.

## 6. Giấy phép và chi phí thư viện
Tất cả gói đề xuất dùng giấy phép cho phép (MIT, BSD-3-Clause, Apache-2.0) theo nhãn pub.dev; **một ngoại lệ bị loại**: `flutter_map_tile_caching` (GPL-3.0). Dịch vụ đám mây có chi phí riêng: xem `cost-estimation.md`. Pháp lý giấy phép thư viện phụ thuộc không được rà soát ở đây (cần kiểm tra khi chạy `pub get`).

---
## 7. Cập nhật V0.2 (sau Batch 0, PO chấp nhận 2026-12-12)
| Mục | Nội dung |
|---|---|
| `material_ui` ^1.1.0 | **Được chấp nhận.** Flutter 3.50 đánh dấu `package:flutter/material.dart` là deprecated (sau v3.47) và template `flutter create` dùng `material_ui`. Mọi import Material trong `lib/` dùng `package:material_ui/material_ui.dart`; delegate dùng `GlobalMaterialLocalizations.delegates` từ gói này. Cupertino chưa dùng (`cupertino_ui` không thêm) |
| `sqlite3_flutter_libs`, `sqlcipher_flutter_libs` | Phụ thuộc gián tiếp của `drift_flutter` 0.3.1. Đối chiếu README hai gói trong pub cache: từ 0.6.0/0.7.0 không còn làm gì, tồn tại để tương thích. Không ép loại bỏ; không đổi kiến trúc CSDL. Theo dõi: khi `drift_flutter` bỏ phụ thuộc này thì cập nhật |
| Gói đã cài ở Batch 0 | `flutter_riverpod` 3.5.0, `go_router` 18.2.0, `drift` 2.36.0, `drift_flutter` 0.3.1, `intl` 0.20.3, `flutter_localizations` (SDK), dev: `drift_dev`, `build_runner`, `mocktail` |
| Ghi chú | Phiên bản chính xác lấy từ `pubspec.lock`, không từ bảng trên |

---
*Hết Technology Stack V0.2.*
