# Architecture Overview – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.2 – Architecture Review (cập nhật R10)** (2026-12-11); V0.1 giữ làm lịch sử ở mục 5 |
| Nền | Requirement Package (FR V0.4, BR V0.3, NFR V0.1, AC V0.3, Traceability V0.3, Requirement Gate V0.3) và Design Context V0.2 |
| Phạm vi | Chỉ thiết kế kiến trúc. **Không có source code, không `flutter create`, không cài package, không tích hợp hoặc deploy Firebase, không commit/push** |
| Trạng thái quyết định | Ràng buộc công nghệ ở `docs/decisions/technology-constraints.md` là quyết định của PO. **Mọi lựa chọn khác là Proposed** (ADR). Việc chuyển sang kiến trúc **không** phê duyệt FR/BR/AC/NFR Proposed hoặc Pending để code |
| Tài liệu liên quan | `technology-stack.md`, `app-architecture.md`, `activity-tracking-architecture.md`, `map-architecture.md`, `data-model.md`, `firebase-architecture.md`, `sync-strategy.md`, `integration-contracts.md`, `security-privacy.md`, `cost-estimation.md`, `source-structure.md`, `architecture-quality-gate.md`, `docs/decisions/ADR-*.md` |

## 1. Nguyên tắc kiến trúc
| # | Nguyên tắc | Xuất phát từ |
|---|---|---|
| P1 | **Thiết bị là nguồn dữ liệu chính của hoạt động**; Firebase là bản sao đồng bộ và nơi chia sẻ | Offline-first, CR-04 |
| P2 | **Ghi hoạt động không phụ thuộc Internet, bản đồ, tài khoản hay Firebase.** Mất mạng hoặc mất nền bản đồ không được làm dừng ghi | BR ghi hoạt động, NFR độ tin cậy |
| P3 | **Tách ghi GPS khỏi hiển thị bản đồ** (hai đường dữ liệu độc lập) | Yêu cầu mục 6 |
| P4 | Không gửi từng điểm GPS lên Firestore theo thời gian thực | Chi phí, quyền riêng tư |
| P5 | Không hứa hệ điều hành luôn cho ghi liên tục; phát hiện, báo người dùng, phục hồi | Giới hạn Android |
| P6 | Không giả số liệu: giá trị không đo được hiển thị "--" | Business rules |
| P7 | Dữ liệu GĐ1 đủ để làm phân tích nâng cao và xuất GPX ở GĐ5 | CR-02 |
| P8 | Chỉ dùng dịch vụ Firebase khi có nhu cầu thật theo giai đoạn | Chi phí, độ phức tạp |
| P9 | Quyền Premium do máy chủ xác minh, không dựa trạng thái do client tự khai | Bảo mật |
| P10 | Phân lớp thực dụng, không dựng Clean Architecture đầy đủ cho mọi tính năng | Tránh over-engineering |
| P11 | Không thu thập GPS thô hay dữ liệu sức khỏe vào analytics và nhật ký thường | Quyền riêng tư |
| P12 | Không mở rộng phạm vi sản phẩm | Chỉ thị PO |

## 2. Kiến trúc tổng thể

```mermaid
flowchart TB
  subgraph Device["Thiết bị Android (nguồn dữ liệu chính)"]
    UI["Presentation (Flutter UI, Riverpod)"]
    DOM["Domain: use case, tính chỉ số, máy trạng thái phiên"]
    REPO["Repositories (giao diện trong domain, cài đặt trong data)"]
    DB[("SQLite qua Drift: hoạt động, điểm GPS, cân nặng, mục tiêu, outbox")]
    PREF["Preferences nhỏ: ngôn ngữ, theme, đơn vị"]
    SVC["Dịch vụ foreground kiểu location (ghi GPS)"]
    SENS["Cảm biến, Health Connect (GĐ2)"]
    MAPV["MapView (trừu tượng) + nền bản đồ"]
    SYNC["Sync engine: outbox, backoff, idempotent"]
  end
  subgraph Firebase["Firebase / Google Cloud (theo giai đoạn)"]
    AUTH["Authentication (GĐ3)"]
    FS[("Cloud Firestore")]
    ST[("Cloud Storage: tuyến, ảnh")]
    FN["Cloud Functions: xác minh Premium, xóa tài khoản, bộ đếm, thông báo"]
    FCM["FCM (GĐ4)"]
    MON["Crashlytics, Analytics, Remote Config, App Check"]
  end
  PLAY["Google Play Billing (GĐ5)"]
  TILES["Nhà cung cấp nền bản đồ"]
  UI --> DOM --> REPO --> DB
  SVC -->|"điểm GPS đã lọc"| DB
  SVC --> UI
  SENS --> REPO
  UI --> MAPV --> TILES
  REPO --> SYNC
  SYNC <--> FS
  SYNC <--> ST
  UI --> AUTH
  FN --> FS
  FN --> ST
  FN -->|"xác minh biên nhận"| PLAY
  UI --> PLAY
  FCM --> UI
  UI -.-> MON
```

**Đọc sơ đồ:** nét liền là đường dữ liệu nghiệp vụ; luồng ghi GPS (SVC → DB) không đi qua bản đồ, mạng hay Firebase. Bản đồ chỉ đọc dữ liệu đã lưu để vẽ.

## 3. Phân giai đoạn kiến trúc
| GĐ | Thành phần kiến trúc được bật | Chưa có |
|---|---|---|
| 1 Core Tracking | Presentation, domain, Drift, dịch vụ ghi GPS, MapView, l10n, theme, Crashlytics, Analytics (sau đồng ý) | Firebase Auth/Firestore, đồng bộ |
| 2 Fitness & Health | Cân nặng, bước chân (Health Connect/cảm biến), mục tiêu, Streak, nhắc nhở cục bộ | Đồng bộ đám mây |
| 3 Account & Cloud | Firebase Auth, Firestore, Storage, sync engine, App Check, chuyển dữ liệu cục bộ sang tài khoản | Cộng đồng |
| 4 Community | Hồ sơ cộng đồng, bài đăng, bình luận, thích, theo dõi, báo cáo, FCM, Cloud Functions | Thanh toán |
| 5 Monetization | Google Play Billing, xác minh phía máy chủ, AdMob, xuất GPX, phân tích nâng cao | — |
| 6 Release | Củng cố, kiểm thử tải, hồ sơ cửa hàng | — |

## 4. Tóm tắt quyết định kiến trúc
Danh sách ADR ở `docs/decisions/ADR-000-index.md`. Quyết định đã là ràng buộc của PO: ADR-001, 002, 003 (Accepted). ADR còn lại: **Proposed**.

## 5. Bảng quyết định cần Product Owner xác nhận (duy nhất; D-A1…D-A14)
| # | Quyết định | Phương án đề xuất | Lý do | Cần trước |
|---|---|---|---|---|
| D-A1 | Nhà cung cấp bản đồ GĐ1 | **Google Maps** qua lớp `MapView` trừu tượng; dự phòng MapLibre + nguồn tile trả phí/tự lưu | SDK di động Google không giới hạn lượt tải theo bảng giá đã đọc; hỗ trợ polyline tốt; có đường rút lui. Chưa xác nhận điều khoản ngoại tuyến của Google | Thiết kế chi tiết GĐ1 |
| D-A2 | Hỗ trợ bản đồ ngoại tuyến | **Không có tải trước bản đồ ở GĐ1**; ghi và xem số liệu/tuyến (đường polyline trên nền trống) vẫn hoạt động ngoại tuyến | Điều khoản ngoại tuyến của Google và OSM chưa cho phép; tile tự lưu tốn công | Chốt phạm vi GĐ1 |
| D-A3 | Cơ sở dữ liệu cục bộ | **Drift (SQLite)** | Quan hệ, migration, lô ghi điểm GPS, truy vấn thống kê | Trước prototype |
| D-A4 | State management | **Riverpod** | Gọn, kiểm thử tốt, đồng thời đóng vai trò DI | Trước prototype |
| D-A5 | Ghi GPS nền | Dịch vụ foreground `location`; **spike bắt buộc trên thiết bị thật** để chọn giữa plugin và mã Kotlin gốc | Không thể xác nhận độ tin cậy nếu chưa thử | Trước khi cam kết GĐ1 |
| D-A6 | Lưu tuyến lên đám mây | Tệp nén trên Cloud Storage + tóm tắt/polyline rút gọn trong Firestore | Tiết kiệm đọc/ghi Firestore | GĐ3 |
| D-A7 | Thời điểm cần gói **Blaze** | Khi bật Storage hoặc Functions (GĐ3–4); kèm ngân sách và cảnh báo | Trang giá Firebase: hai dịch vụ này "Not applicable" ở Spark | Trước GĐ3 |
| D-A8 | Vị trí (region) Firestore/Storage | Chọn gần thị trường chính, **không đổi được sau khi tạo**; cần PO xác định thị trường | Ảnh hưởng độ trễ, giá, pháp lý dữ liệu | Trước GĐ3 |
| D-A9 | Xóa hoạt động đã đăng cộng đồng (BR-HI-08) | Xóa bài đăng và bình luận gắn kèm, cảnh báo trước khi xóa | Đơn giản, bảo vệ quyền riêng tư | Trước GĐ4 |
| D-A10 | Analytics | Bật từ GĐ1 sau khi có màn hình đồng ý; chỉ sự kiện tối thiểu | Tuân theo BR analytics tối thiểu | Trước phát hành |
| D-A11 | `minSdk` / `targetSdk` | minSdk 28 / targetSdk 36 | Health Connect từ SDK 28; Play yêu cầu API 36 từ 2026-08-31 theo tài liệu đã đọc. Độ phủ thiết bị chưa kiểm chứng | Trước prototype |
| D-A12 | Quản lý `google-services.json` | Mỗi môi trường một Firebase project và một tệp theo flavor; không đưa vào Git; thêm `.gitignore` | `security-privacy.md` mục 7. **Chưa thực hiện** | Trước commit đầu của mã nguồn |
| D-A13 | Khoảng giá trị hợp lệ thông tin cá nhân (RE-20) | Dùng đề xuất ở `data-model.md` mục 5 | Có căn cứ nêu tại đó; chưa duyệt | Trước thiết kế UI chốt |
| D-A14 | Hành vi khi đăng xuất (giữ hay xóa dữ liệu trên máy) | Mặc định giữ; "Xóa dữ liệu trên máy này" là lựa chọn riêng | An toàn dữ liệu, đúng nguyên tắc offline-first | GĐ3 |

Các quyết định nhỏ (tên gói, cấu trúc thư mục chi tiết, tên collection) do kiến trúc sư quyết định và nằm trong ADR ở mức Proposed; **không** hỏi PO.

## 6. Giới hạn của thiết kế này
- Không có prototype nào được chạy: **GPS, ghi nền, tiêu hao pin, hiệu năng chưa được kiểm chứng**.
- Giá Firebase/Google là số đọc từ trang chính thức ngày 2026-12-11; một số đơn giá không gắn được với vị trí cụ thể và được nêu rõ trong `cost-estimation.md`.
- Pháp lý (quyền riêng tư, thanh toán, chính sách Google Play) chỉ ghi "cần xác minh", **không tuyên bố tuân thủ**.

## 5A. Kết quả quyết định Human R10 (D-A1…D-A14)
Phân biệt: **Approved Architecture Direction** = hướng đã được PO chấp nhận; **Implementation Readiness** = đủ điều kiện triển khai (xem `architecture-quality-gate.md` mục 7 và `docs/specs/implementation-readiness.md`). Một hướng đã chấp nhận **không** đồng nghĩa sẵn sàng code.
| # | Quyết định | Kết quả R10 | Trạng thái | Điều kiện còn lại |
|---|---|---|---|---|
| D-A1 | Google Maps qua `MapView` | Chấp nhận | **Approved Direction** | Xác minh SKU và điều khoản Google trước phát hành |
| D-A2 | Không bản đồ ngoại tuyến GĐ1 | Chấp nhận | **Approved** | — |
| D-A3 | Drift + SQLite | Chấp nhận | **Approved** | — |
| D-A4 | Riverpod (kèm go_router, feature-first, Repository) | Chấp nhận | **Approved** | — |
| D-A5 | Ghi GPS nền | `geolocator` là **ứng viên**; chọn cuối sau Technical Spike | **Approved Direction (chưa chốt lựa chọn)** | **S-01, S-02, S-06 bắt buộc** trước triển khai chính thức |
| D-A6 | Tuyến lưu cục bộ trước; đồng bộ bằng tệp nén khi phù hợp; không ghi từng điểm lên Firestore; lưu đủ dữ liệu cho phân tích và GPX | Chấp nhận | **Approved Direction** | Định dạng tệp quyết khi làm GĐ3 |
| D-A7 | Blaze từ GĐ3 | Chấp nhận **định hướng**; **chưa được kích hoạt billing** | **Approved Direction (không hành động)** | PO tự kích hoạt khi tới GĐ3; ngân sách/cảnh báo |
| D-A8 | Region Firebase | **Ưu tiên Singapore** (`asia-southeast1`) nếu chưa tạo DB và phù hợp thị trường, chi phí, quyền riêng tư; **không tự tạo hoặc đổi** | **Preferred, chưa đóng** | Xác nhận thị trường chính; **hệ quả giá:** hạn mức miễn phí của bucket `*.firebasestorage.app` chỉ ở 3 vùng Mỹ (đã đọc), đơn giá Singapore chưa xác nhận → tính lại `cost-estimation.md` trước khi tạo DB |
| D-A9 | Xóa hoạt động đã đăng | Có xác nhận **và xử lý bài đăng liên kết** (cách xử lý chi tiết chưa nêu) | **Một phần – chưa đóng** | BR-HI-08 Pending; đề xuất "xóa bài và bình luận kèm cảnh báo" **chưa được duyệt** |
| D-A10 | Analytics | Có cơ chế đồng ý thu thập | **Approved Direction** | Mô hình đồng ý do pháp lý xác minh |
| D-A11 | minSdk 28, targetSdk 36 | Chấp nhận; **kiểm tra lại chính sách khi phát hành** | **Approved** | Kiểm tra lại Play khi phát hành |
| D-A12 | Quản lý `google-services.json` | Yêu cầu tạo `.gitignore` theo chính sách hiện tại; phân biệt cấu hình client và private key | **`.gitignore` Approved**; mô hình nhiều project/flavor **chưa trả lời** | Không tự tạo project/flavor |
| D-A13 | Khoảng giá trị và công thức | PO yêu cầu **đề xuất có căn cứ**; không bắt buộc nhập thông tin cá nhân | **Chưa duyệt** | Khoảng giá trị và công thức vẫn Proposed (`data-model.md` mục 5; công thức calories chưa có nguồn) |
| D-A14 | Đăng xuất | **Không tự xóa dữ liệu local**; **cách ly theo tài khoản**; không hiển thị dữ liệu tài khoản A cho B | **Approved** | Chi tiết cách ly ở `sync-strategy.md` mục 6 |
Các quyết định R10 khác: Auth, Firestore, Storage, Functions (chỉ nghiệp vụ cần backend tin cậy), App Check, Crashlytics từ bản kiểm thử phù hợp, FCM khi có nhu cầu, hoãn Performance, App Distribution, AdMob và Play Billing ở GĐ5; ảnh cộng đồng có thumbnail, nén, phân trang, giới hạn tải lên; hoạt động mặc định riêng tư (ADR-013). **Không đóng** quyết định nào PO chưa trả lời.

---
*Hết Architecture Overview V0.2.*
