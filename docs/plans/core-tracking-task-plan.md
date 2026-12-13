# Core Tracking – Development Task Plan (GĐ1)

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** (2026-12-11) – **Proposed**, do AI lập; **chưa được PO duyệt** |
| Nguồn | `docs/specs/` (spec-index, frozen-rules, implementation-readiness, core-tracking/01–15), `docs/architecture/`, `docs/decisions/` (ADR-001…018) |
| Phạm vi | Giai đoạn 1 Core Tracking, Android First. Không gồm Firebase (GĐ3), cộng đồng, Premium |
| Trạng thái | Đang triển khai. Xem mục "Tiến độ" cuối tài liệu (cập nhật 2026-12-12). Không có Human Approval nào được ghi nhận cho Gate cuối |
| Ý nghĩa của "Ready" | Đánh giá của AI theo `implementation-readiness.md`. **Không** phải Human Approval. Task cần PO duyệt được ghi ở trường *Human Approval* |

Quy ước ID: `B<batch>-T<số>`. Module theo `docs/specs/core-tracking/` (M01 Splash & Onboarding … M15 Privacy; số thứ tự file `01–15`). "FR/BR/AC/NFR" chỉ liệt kê ID, nội dung ở tài liệu nguồn. Trạng thái FR/BR lấy từ spec module; ID **Pending/Proposed** không được coi là quy tắc.

## 1. Thứ tự batch và điều chỉnh so với đề xuất

| Batch | Nội dung | Phụ thuộc | Có thể chạy song song với |
|---|---|---|---|
| 0 | Project Foundation | PO duyệt kế hoạch và `flutter create` | — |
| 1 | Technical Spikes (dự án thử nghiệm riêng) | PO cho phép dự án spike, có thiết bị thật | Batch 0 (phần sau B0-T01), Batch 2 |
| 2 | Application Foundation | Batch 0 | Batch 1, và phần "trước spike" của Batch 3 |
| 3 | Activity Tracking | Batch 0; **phần ghi nền và khôi phục chờ Batch 1 (S-01, S-02, S-06)** | Batch 4 (dùng dữ liệu giả) |
| 4 | History & Local Data | B3-T01, B3-T02 (mô hình và kho dữ liệu) | Phần sau của Batch 3 |
| 5 | Integration & QA | Batch 2–4 | — |

Điều chỉnh đề xuất (lý do):
1. **Batch 1 chạy song song Batch 2, không chạy trước.** Spike cần thiết bị thật và thời gian chờ; Batch 2 không phụ thuộc kết quả spike.
2. **Spike nằm trong dự án thử nghiệm riêng**, không nằm trong cây mã sản phẩm (AGENTS.md: mã spike không thành mã sản phẩm). Chỉ kết quả đo và quyết định (cập nhật ADR-008/009) đi vào sản phẩm.
3. **Batch 3 tách làm hai nhóm.** *Trước spike:* máy trạng thái, bộ chỉ số, kho dữ liệu, giao diện `LocationService` kèm nguồn vị trí giả, màn hình theo dõi chạy trên nguồn giả. *Sau spike:* ghi GPS nền thật, quyền vị trí nền, khôi phục phiên. Nhóm trước spike giữ cho tiến độ không bị dừng.
4. **Batch 4 bắt đầu sớm:** danh sách, chi tiết, sửa/xóa, thống kê có thể dựng khi có mô hình và kho (B3-T01, B3-T02) bằng hoạt động giả; lưu hoạt động thật (B4-T01) cần màn theo dõi (B3-T05). Ghi chú: ID B3-T07, B3-T08 bỏ trống có chủ ý (không đánh số lại để giữ tham chiếu).
5. **Quyền (Permissions) tách đôi:** quyền cơ bản ở Batch 2; quyền vị trí nền ở Batch 3 sau S-01 (theo FR-M02-07 Pending).
6. **Thông tin cá nhân (Blocked) và calo (Blocked) không nằm trong đường găng**; ghi nhận ở Batch 2/3 như task bị chặn, mở khi PO duyệt RE-20 và công thức.
7. **Flavor `dev/staging/prod` và Firebase không làm ở Batch 0** (D-A12 chưa trả lời; Firebase là GĐ3). Batch 0 dùng một cấu hình; thêm flavor khi PO quyết.

## 2. Batch 0 – Project Foundation

| Task | B0-T01 Khởi tạo Flutter project |
|---|---|
| Module | Khung kỹ thuật (ADR-001, 007) |
| Objective | Tạo dự án Flutter Android-first chạy được màn hình trắng, đúng SDK đã xác nhận (Flutter 3.50.0, Dart 3.14.0) |
| Scope / Out | Chạy `flutter create` (chỉ platform android), đặt tên gói tạm thời, kiểm tra `flutter analyze` sạch. **Out:** iOS, Firebase, flavor, thêm package ngoài mặc định |
| FR/BR/AC/NFR | Không có FR trực tiếp. NFR-PF-01 (khởi động) kiểm ở B5 |
| Spec / ADR | `docs/architecture/source-structure.md`, `technology-stack.md`; ADR-001, ADR-007 |
| Dependency | PO duyệt Task Plan; PO chốt tên ứng dụng/`applicationId` tạm |
| Priority | P0 |
| Technical Risk | Thấp. `flutter create` sinh nhiều tệp: cần kiểm `.gitignore` không làm mất `pubspec.lock` |
| Expected Output | Cây `lib/`, `test/`, `android/`; `pubspec.yaml` tối thiểu; `analysis_options.yaml` |
| Test Requirements | `flutter test` mặc định chạy được |
| Quality Gate | `quality-gate.ps1 -Task Feature` (DOCS PASS; FORMAT/ANALYZE/TEST phải PASS thật) |
| Implementation Readiness | **Ready** (phạm vi con "Khung kỹ thuật", ADR-004–007 Accepted) |
| Human Approval | **Có:** `flutter create` (hook hỏi), tên gói, nơi đặt dự án |

| Task | B0-T02 Cấu hình Android |
|---|---|
| Module | Khung kỹ thuật |
| Objective | Cấu hình Gradle, `minSdk 28`, `targetSdk 36`, quyền khai báo tối thiểu, biểu tượng tạm |
| Scope / Out | Chỉ cấu hình build. **Out:** khai báo quyền vị trí/foreground service (làm ở B3 khi có kết quả spike), `google-services`, ký bản phát hành |
| FR/BR/AC/NFR | NFR-PR-02 (quyền tối thiểu) |
| Spec / ADR | `technology-constraints.md` (minSdk/targetSdk), ADR-001 |
| Dependency | B0-T01 |
| Priority | P0 |
| Technical Risk | Thấp–trung bình: chính sách targetSdk cần kiểm lại khi phát hành |
| Expected Output | `android/` cấu hình; ghi chú phiên bản công cụ |
| Test Requirements | Build debug thành công bằng `flutter build apk --debug` (hook hỏi) |
| Quality Gate | Feature; BUILD ghi rõ NOT RUN nếu chưa chạy |
| Implementation Readiness | **Ready** |
| Human Approval | Không (hook sẽ hỏi lệnh build) |

| Task | B0-T03 Cấu trúc feature-first và bootstrap |
|---|---|
| Module | Khung kỹ thuật |
| Objective | Tạo khung thư mục theo `source-structure.md`, chỉ thư mục có tệp |
| Scope / Out | `bootstrap/`, `app/`, `core/` (error, logging, time_units), `shared/`, `features/*` rỗng chỉ khi có tệp. **Out:** logic nghiệp vụ |
| FR/BR/AC/NFR | NFR-PR-04 (không ghi dữ liệu nhạy cảm vào nhật ký) – bộ lọc AppLogger |
| Spec / ADR | ADR-007; `.claude/rules/architecture.md` |
| Dependency | B0-T01 |
| Priority | P0 |
| Technical Risk | Thấp |
| Expected Output | Khung mã; `AppLogger` có bộ lọc tọa độ/thông tin nhạy cảm; quy tắc phụ thuộc kiểm bằng test |
| Test Requirements | Unit test AppLogger; test kiểm import (feature không import `data` của feature khác) |
| Quality Gate | Feature |
| Implementation Readiness | **Ready** |
| Human Approval | Không |

| Task | B0-T04 Riverpod, go_router và vỏ ứng dụng |
|---|---|
| Module | Khung kỹ thuật |
| Objective | `ProviderScope`, `MaterialApp.router`, bảng tuyến chứa tuyến tạm cho các màn GĐ1 |
| Scope / Out | Cài `flutter_riverpod`, `go_router`. **Out:** màn thật |
| FR/BR/AC/NFR | — |
| Spec / ADR | ADR-004, ADR-005 |
| Dependency | B0-T03; **PO duyệt thêm package** |
| Priority | P0 |
| Technical Risk | Thấp |
| Expected Output | Vỏ ứng dụng; tuyến sâu (deep link nội bộ) cho màn tạm |
| Test Requirements | Widget test điều hướng giữa tuyến tạm |
| Quality Gate | Feature |
| Implementation Readiness | **Ready** |
| Human Approval | **Có:** thêm package (hook hỏi `pub add`) |

| Task | B0-T05 Drift: hạ tầng cơ sở dữ liệu |
|---|---|
| Module | Khung kỹ thuật, dữ liệu |
| Objective | Mở CSDL Drift, bảng `app_settings`, kiểm thử migration; **chưa** tạo bảng hoạt động |
| Scope / Out | `drift`, `drift_flutter`, `drift_dev`. **Out:** bảng activity (B3-T02), đồng bộ |
| FR/BR/AC/NFR | NFR-DI-01 (không mất dữ liệu), NFR-OF-01 |
| Spec / ADR | `data-model.md`; ADR-006, ADR-002 |
| Dependency | B0-T03; PO duyệt package |
| Priority | P0 |
| Technical Risk | Thấp. Thiết lập kiểm thử migration ngay từ đầu |
| Expected Output | `data/local/` có database, DAO cài đặt, test migration lược đồ v1 |
| Test Requirements | Unit test DAO bằng DB bộ nhớ; test migration |
| Quality Gate | Feature |
| Implementation Readiness | **Ready** |
| Human Approval | **Có:** thêm package |

| Task | B0-T06 Địa phương hóa 9 ngôn ngữ (hạ tầng) |
|---|---|
| Module | M13 Localization |
| Objective | `gen-l10n` với 9 tệp ARB (Tiếng Việt, English, Español, Français, Deutsch, Português (Brasil), 日本語, 한국어, 中文 giản thể), chọn theo thiết bị |
| Scope / Out | Hạ tầng, khóa chuỗi, quy tắc dự phòng English, kiểm thiếu khóa. **Out:** nội dung dịch chính thức (nguồn bản dịch chưa chốt) |
| FR/BR/AC/NFR | FR-M05-06/07/08 (một phần), FR-M01-05 (**Pending**); BR-LC-01/02/03/07; AC-54, AC-55; NFR-LZ-01…04 |
| Spec / ADR | `13-localization.md`; ADR-016 (**Proposed**) |
| Dependency | B0-T04 |
| Priority | P0 |
| Technical Risk | Thấp. Bản dịch tạm phải ghi rõ **chưa duyệt** |
| Expected Output | `l10n.yaml`, 9 ARB (chuỗi gốc English/Tiếng Việt, các ngôn ngữ còn lại dự phòng English), script kiểm thiếu khóa |
| Test Requirements | Test khóa đồng bộ giữa ARB; widget test đổi locale |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (PO chốt nguồn bản dịch; **ADR-016 còn Proposed**, PO cần chấp nhận) |
| Human Approval | Có (nguồn bản dịch, ADR-016); không chặn hạ tầng |

| Task | B0-T07 Theme Light/Dark/System |
|---|---|
| Module | M14 Theme |
| Objective | Design tokens Light/Dark, chế độ System, lưu lựa chọn |
| Scope / Out | `ThemeData` và token. **Out:** bảng màu Dark chính thức (chưa duyệt, không có ảnh Dark) |
| FR/BR/AC/NFR | FR-M05-09/10; BR-LC-04; AC-56; NFR-AX-01, NFR-CP-03 |
| Spec / ADR | `14-theme.md`; ADR-016; `docs/design/` |
| Dependency | B0-T04, B0-T05 |
| Priority | P1 |
| Technical Risk | Thấp. Token Dark là **đề xuất**, đánh dấu rõ |
| Expected Output | Token Light từ thiết kế; token Dark Proposed; công tắc chế độ |
| Test Requirements | Widget test Light/Dark; kiểm tương phản cơ bản |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (PO duyệt Dark; **ADR-016 còn Proposed**) |
| Human Approval | Có (bảng màu Dark, ADR-016) |

| Task | B0-T08 Khung kiểm thử và Development Quality Gate |
|---|---|
| Module | Harness / khung kỹ thuật |
| Objective | Bật các bước FORMAT/ANALYZE/TEST của `quality-gate.ps1` trên dự án thật; thêm mẫu test và fixture tuyến |
| Scope / Out | `analysis_options.yaml`, `mocktail`, thư mục `test/unit|widget|fixtures`, `integration_test/`. **Out:** sửa gate/hook để lách |
| FR/BR/AC/NFR | NFR-MT (khả năng kiểm thử) theo `testing.md` |
| Spec / ADR | `.claude/rules/testing.md`; `docs/harness/harness-quality-gate.md` |
| Dependency | B0-T01…T05 |
| Priority | P0 |
| Technical Risk | Thấp. Rủi ro: gate báo PASS khi test rỗng → kiểm số test > 0 |
| Expected Output | Gate trả PASS/FAIL thật (exit code ghi lại); HG-10 chuyển từ NOT APPLICABLE sang kết quả thực |
| Test Requirements | Chạy `quality-gate.ps1 -Task Feature`; cố ý thêm test hỏng để xác nhận FAIL |
| Quality Gate | Feature (REVIEW và APPROVAL vẫn do người) |
| Implementation Readiness | **Ready** |
| Human Approval | **Có:** thêm package test; Gate cuối do PO |

## 3. Batch 1 – Technical Spikes

Giữ nguyên định nghĩa S-01, S-02, S-06 trong `docs/architecture/activity-tracking-architecture.md` (mục kiểm chứng) và `implementation-readiness.md`. Kế hoạch dưới đây chỉ bổ sung cách đo; **chưa có kết quả, không coi là đạt**. Các ngưỡng đạt/không đạt chưa được tài liệu quy định bằng số: phần ngưỡng đề xuất ghi **[Proposed]**, PO duyệt trước khi chạy (tiêu chí định trước, không đặt sau khi thấy kết quả).

**Điều kiện chung:** dự án Flutter thử nghiệm riêng (PO cho phép), thiết bị thật (không dùng giả lập để kết luận), Android 14 và 15/16, mỗi lượt có nhật ký thiết bị và ghi chú điều kiện (pin ban đầu, tiết kiệm pin, mạng, nhiệt độ). Dữ liệu GPS thô của spike không đưa vào Git, không vào nhật ký chung. Ngân sách thiết bị: **chưa ước tính** (`cost-estimation.md`), PO quyết.

**Ma trận thiết bị tối thiểu (từ kiến trúc):** Samsung, Xiaomi, OPPO/realme, Pixel, một thiết bị cấp thấp; ≥ 5 thiết bị; ≥ 2 phiên bản Android (14, 15/16).

| Task | B1-T01 Chuẩn bị spike |
|---|---|
| Module | M04/M07/M09 (kiểm chứng) |
| Objective | Chốt thiết bị, kịch bản, công cụ đo, mẫu báo cáo kết quả, tiêu chí [Proposed]; dựng dự án spike dùng chung cho S-01/02/06 |
| Scope / Out | Dự án thử nghiệm riêng (ngoài cây sản phẩm), tuyến chuẩn/đồng hồ đối chiếu, bảng ghi kết quả. **Out:** mã sản phẩm |
| FR/BR/AC/NFR | FR-M03-29, FR-M02-07 (Pending); NFR-BG-01…04, NFR-GA-01…04, NFR-BC-01 |
| Spec / ADR | `activity-tracking-architecture.md`; ADR-008, ADR-009 |
| Dependency | PO cho phép dự án spike; danh sách thiết bị |
| Priority | P0 |
| Technical Risk | Cao: cần thiết bị thật và người chạy ngoài trời |
| Expected Output | Kế hoạch chạy, biểu mẫu kết quả, tiêu chí được PO duyệt |
| Test Requirements | Chạy thử 5 phút trên một thiết bị để kiểm quy trình ghi nhận |
| Quality Gate | NOT APPLICABLE (Spike: gate đầy đủ không bắt buộc) |
| Implementation Readiness | **Technical Spike Required** |
| Human Approval | **Có:** dự án spike, thiết bị, tiêu chí |

| Task | B1-T02 S-01 Ghi nền Ngoài trời ≥ 60 phút |
|---|---|
| Objective | Xác định ghi GPS nền với màn hình tắt có ổn định không và chọn plugin (`geolocator`) hay dịch vụ gốc Kotlin (ADR-008 phương án A/B) |
| Kịch bản | (a) đi/chạy ngoài trời ≥ 60 phút, màn hình tắt, ứng dụng ở nền; (b) tiết kiệm pin bật; (c) vuốt đóng ứng dụng khỏi gần đây; (d) mất rồi có lại mạng (gộp S-08 phần ghi); (e) cắm/không cắm sạc |
| Phương pháp đo | Nhật ký thời gian từng mẫu; số điểm nhận so với số điểm kỳ vọng theo tần suất cấu hình; khoảng trống dài nhất; so tuyến với đồng hồ chuẩn hoặc tuyến đo trước; tình trạng dịch vụ foreground sau 60 phút; sự kiện hệ điều hành kết thúc tiến trình |
| Tiêu chí [Proposed] | Không mất dịch vụ trong 60 phút trên mọi thiết bị của ma trận; tỉ lệ điểm đủ và khoảng trống tối đa do PO chốt trước khi chạy (không có số trong tài liệu); mọi thiết bị lỗi phải kèm nguyên nhân và hướng giảm |
| Thiết bị | Ma trận trên |
| Chặn | Outdoor Tracking, Permissions (nền), Session Recovery |
| Dependency | B1-T01 |
| Quality Gate | NOT APPLICABLE; báo cáo spike do người duyệt |
| Readiness | **Technical Spike Required**; kết quả hiện tại: **NOT RUN** |
| Human Approval | **Có:** duyệt kết quả và quyết định cập nhật ADR-008/009 |

| Task | B1-T03 S-02 Hao pin 60 phút |
|---|---|
| Objective | Đo mức tiêu hao pin theo cấu hình lấy mẫu (cố định so với thích ứng), có/không bản đồ hiển thị |
| Kịch bản | Cùng một tuyến/thời lượng, ít nhất 2 cấu hình lấy mẫu, màn hình tắt; một lượt màn hình sáng có bản đồ để so |
| Phương pháp đo | % pin đầu/cuối, thống kê pin của hệ điều hành (Battery usage), `dumpsys batterystats` trên cùng thiết bị, nhiệt độ; lặp ≥ 2 lần mỗi cấu hình để thấy độ lệch |
| Tiêu chí | **Ngưỡng chấp nhận chưa có (PO/NFR quyết)**; spike chỉ cung cấp số liệu so sánh. Không tuyên bố đạt cho tới khi PO đặt ngưỡng |
| Dependency | B1-T02 (cùng thiết bị, cùng phương án ghi) |
| Readiness | **Technical Spike Required**; **NOT RUN** |
| Human Approval | **Có:** ngưỡng pin, chọn cấu hình lấy mẫu |

| Task | B1-T04 S-06 Khôi phục phiên |
|---|---|
| Objective | Biết dữ liệu còn lại và thời gian phát hiện sau khi tiến trình bị kết thúc |
| Kịch bản | (a) kết thúc tiến trình bằng công cụ khi đang ghi; (b) Force Stop trong Cài đặt; (c) cạn pin tắt máy; (d) khởi động lại máy; (e) hệ thống thu hồi bộ nhớ khi ở nền lâu |
| Phương pháp đo | Số điểm đã được ghi bền so với số điểm đã nhận trước thời điểm kết thúc; có/không dịch vụ tự khởi động lại; thời gian từ mở lại ứng dụng tới phát hiện phiên dang dở; tính toàn vẹn bản ghi (kiểm hash/đếm); không phụ thuộc mạng |
| Tiêu chí [Proposed] | Mất dữ liệu tối đa do PO chốt trước khi chạy (không có số); phiên dang dở luôn được phát hiện ở lần mở sau; không hỏng CSDL. Force Stop: ghi nhận hành vi thật, không giả định hệ điều hành tự chạy lại |
| Dependency | B1-T02 (cần phương án ghi nền) |
| Readiness | **Technical Spike Required**; **NOT RUN** |
| Human Approval | **Có:** chấp nhận mức mất dữ liệu cho phép và thiết kế khôi phục (BR-AL-05) |

| Task | B1-T05 Spike đề xuất (không bắt buộc) S-03, S-04, S-07, S-08, S-09 |
|---|---|
| Objective | Làm khi cần mở khóa module: S-03 (Indoor), S-04 (Auto Pause, mặc định tắt), S-07 (bộ lọc GPS), S-08 (bản đồ/mạng khi ghi), S-09 (polyline 20.000 điểm) |
| Readiness | Đề xuất; **không chặn** Outdoor cơ bản nhưng chặn module tương ứng (xem mục 8) |
| Human Approval | Có (ưu tiên/ngân sách) |

Đầu ra Batch 1: báo cáo kết quả từng spike (số liệu, thiết bị, kết luận), đề xuất cập nhật ADR-008/009 (do PO quyết). Mã spike không vào sản phẩm.

## 4. Batch 2 – Application Foundation

| Task | B2-T01 Splash |
|---|---|
| Module | M01 |
| Objective | Màn khởi động: khởi tạo DB, đọc cài đặt, điều hướng |
| Scope / Out | SCR-01. **Out:** hiệu ứng chưa đặc tả (OD-10) |
| FR/BR/AC/NFR | FR-M01-01 (Proposed), FR-M01-02…; AC-01…AC-03; NFR-PF-01 |
| Spec / ADR | `01-splash-onboarding.md`; ADR-005, ADR-007 |
| Dependency | B0-T04, B0-T05 |
| Priority | P1 |
| Technical Risk | Thấp |
| Expected Output | Splash + logic định tuyến lần đầu / các lần sau |
| Test Requirements | Widget test định tuyến lần đầu và lần sau |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (OD-10 bố cục, PO chốt hoặc chấp nhận đặc tả văn bản) |
| Human Approval | Có (điều kiện bố cục) |

| Task | B2-T02 Onboarding |
|---|---|
| Module | M01 |
| Objective | 3 màn onboarding dùng 3 video minh họa; bỏ qua được |
| Scope / Out | SCR-02…SCR-04. **Out:** văn bản bản địa hóa chính thức (FR-M01-05 Pending) |
| FR/BR/AC/NFR | FR-M01-03/04/06/07 (Proposed/…); BR-LC-02; AC-04…AC-06, AC-08; NFR-AX-01 |
| Spec / ADR | `01-splash-onboarding.md`; ADR-016 |
| Dependency | B2-T01, B0-T06 |
| Priority | P1 |
| Technical Risk | Thấp–trung bình: phát video (cần package, chờ PO) |
| Expected Output | Onboarding hoạt động; dự phòng khi không phát được video |
| Test Requirements | Widget test luồng; kiểm tải tài nguyên |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (xem và xác nhận video, RE-13; lớp phủ chưa thiết kế) |
| Human Approval | **Có:** package phát video; xác nhận video |

| Task | B2-T03 Điều hướng và Home tối thiểu |
|---|---|
| Module | M06 Home |
| Objective | Khung điều hướng chính và Home chỉ chứa mục GĐ1 (cờ ẩn mục GĐ2+) |
| Scope / Out | SCR-05, FR-M06-xx cho GĐ1. **Out:** thẻ GĐ2 (bước chân, mục tiêu, Streak) |
| FR/BR/AC/NFR | FR-M06-01…08 (xem trạng thái từng FR trong spec); AC-61…AC-65; NFR-PF-01 |
| Spec / ADR | `03-home.md`; ADR-005, ADR-007 |
| Dependency | B0-T04, B0-T07 |
| Priority | P1 |
| Technical Risk | Thấp |
| Expected Output | Home với nút bắt đầu, lối tới Lịch sử/Cài đặt; cờ tính năng theo giai đoạn |
| Test Requirements | Widget test Light/Dark, vài locale |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (SCR-05 thiết kế một phần; PO chấp nhận đặc tả văn bản) |
| Human Approval | Có (chấp nhận đặc tả văn bản) |

| Task | B2-T04 Quyền cơ bản |
|---|---|
| Module | M02 Permissions |
| Objective | Màn giải thích và xin quyền vị trí khi đang dùng, thông báo; xử lý từ chối/từ chối vĩnh viễn; **không** gồm quyền vị trí nền |
| Scope / Out | SCR-30, SCR-32 (phần quyền). **Out:** quyền nền (B3-T10), FR-M02-07 Pending |
| FR/BR/AC/NFR | FR-M02-01…06, 09; BR-GM-01, BR-PV-02; AC-07…AC-11; NFR-PR-02 |
| Spec / ADR | `02-permissions.md`; ADR-008, ADR-014 |
| Dependency | B0-T04; thêm `permission_handler` (PO duyệt) |
| Priority | P0 |
| Technical Risk | Trung bình: hành vi từ chối khác nhau theo hãng; kiểm trên thiết bị thật ở B5 |
| Expected Output | Luồng xin quyền tách khỏi UI qua giao diện domain |
| Test Requirements | Unit test trạng thái quyền (mô phỏng); widget test từ chối |
| Quality Gate | Feature |
| Implementation Readiness | **Technical Spike Required** cho toàn module (`implementation-readiness.md`). Việc tách "quyền cơ bản" là **đề xuất của kế hoạch này, chưa có trong tài liệu readiness**: chỉ làm khi PO chấp nhận tách phạm vi |
| Human Approval | **Có:** package; xác nhận tách phạm vi |

| Task | B2-T05 Cài đặt (đơn vị, ngôn ngữ, giao diện) |
|---|---|
| Module | M12 Settings (+ M13, M14) |
| Objective | Màn cài đặt: km/mi, kg/lb, cm và ft/in, ngôn ngữ, giao diện Light/Dark/System, Auto Pause (mặc định tắt) |
| Scope / Out | SCR-26, SCR-27, SCR-28, SCR-29. **Out:** quyền riêng tư (B2-T07), tài khoản; FR **Proposed** FR-M05-14/15 chỉ làm khi PO xác nhận |
| FR/BR/AC/NFR | FR-M05-01…05, 14, 15 (Proposed); FR-M05-06/07/09/10; BR-AS-05, BR-DM-05, BR-LC-05; AC-51…AC-53, AC-57, AC-60, AC-54…AC-56 |
| Spec / ADR | `12-settings.md`, `13-localization.md`, `14-theme.md`; ADR-005, ADR-016 |
| Dependency | B0-T05, B0-T06, B0-T07 |
| Priority | P1 |
| Technical Risk | Thấp |
| Expected Output | Cài đặt lưu bền, áp dụng ngay |
| Test Requirements | Widget test từng lựa chọn; test lưu và khôi phục; test chuyển đơn vị (làm tròn theo BR-DM-05) |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (FR-M05-15 Proposed; phần chọn/lưu ngôn ngữ và đơn vị là phạm vi con Ready) |
| Human Approval | Có (FR Proposed) |

| Task | B2-T06 Thông tin cá nhân (trong phạm vi đã duyệt) |
|---|---|
| Module | M11 Personal Information |
| Objective | Nhập tùy chọn cân nặng/thông tin cần cho tính toán; cho bỏ qua, bổ sung sau |
| Scope / Out | SCR-31. **Out:** mọi trường và khoảng giá trị chưa duyệt (RE-20) |
| FR/BR/AC/NFR | FR-M05-11, 12; BR-AS-05, BR-CAL-03, BR-WT-01, BR-WT-04; AC-57…AC-59; NFR-PR-01, NFR-DI-05 |
| Spec / ADR | `11-personal-information.md`; ADR-006, ADR-014 |
| Dependency | PO duyệt RE-20; thiết kế SCR-31 |
| Priority | P1 |
| Technical Risk | Thấp (mô hình), nhưng nhạy cảm (dữ liệu sức khỏe): không vào nhật ký/analytics |
| Expected Output | Chưa tạo cho tới khi mở khóa |
| Test Requirements | Sẽ gồm test khoảng giá trị khi PO duyệt |
| Quality Gate | Feature |
| Implementation Readiness | **Blocked** |
| Human Approval | **Có:** RE-20, khoảng giá trị và công thức (D-A13) |

| Task | B2-T07 Quyền riêng tư và đồng ý (màn hình) |
|---|---|
| Module | M15 Privacy |
| Objective | Màn quyền riêng tư và mô hình đồng ý Analytics (mặc định tắt cho tới khi có đồng ý) |
| Scope / Out | SCR-32, SCR-33. **Out:** bật Analytics/Crashlytics thật (GĐ3, Firebase) |
| FR/BR/AC/NFR | FR-XM01-01…09, 11 (FR-XM01-04, 09 **Pending**); BR-PV-01…08; AC-66…AC-72; NFR-PR-01…07 |
| Spec / ADR | `15-privacy.md`; ADR-014, ADR-015, ADR-018 |
| Dependency | PO/pháp lý chốt mô hình đồng ý; quyết Auto Backup |
| Priority | P1 |
| Technical Risk | Cao về tuân thủ; **không tuyên bố tuân thủ pháp lý** |
| Expected Output | Chưa tạo cho tới khi mở khóa; có thể làm khung "không thu thập" trước |
| Test Requirements | Kiểm không có kết nối ra ngoài và không có sự kiện nào khi chưa đồng ý |
| Quality Gate | Feature + Security review |
| Implementation Readiness | **Blocked** |
| Human Approval | **Có:** mô hình đồng ý, xác minh pháp lý |

## 5. Batch 3 – Activity Tracking

Chỉ triển khai chính thức phạm vi có đặc tả được PO chấp nhận **và** đạt spike bắt buộc. Nhóm A làm được trước spike (không ghi GPS nền thật); nhóm B chờ Batch 1.

### Nhóm A – trước spike

| Task | B3-T01 Mô hình hoạt động, máy trạng thái và bộ chỉ số (domain thuần) |
|---|---|
| Module | M06 Activity Lifecycle + M08 Activity Metrics |
| Objective | Máy trạng thái (Idle → Ready → Recording ↔ Paused → Saving → Completed/Cancelled), ba loại thời gian, quãng đường, pace, tốc độ; "--" cho giá trị không đo được |
| Scope / Out | Dart thuần, không phụ thuộc Flutter/Drift. **Out:** calo (B3-T11), bộ lọc GPS chốt (S-07), Auto Pause, và các FR **Proposed** FR-M03-12/18/24/32 cho tới khi PO xác nhận (làm cấu hình hóa, không cố định hành vi) |
| FR/BR/AC/NFR | FR-M03-09…12, 14…18, 24, 27, 28, 32; FR-XM02-01…04, 06…08; BR-AL-01/03/04/06/07/08/09/10, BR-DM-01…06; AC-21…AC-23, AC-24…AC-32, AC-59, AC-73…AC-76; NFR-DI-01, NFR-DI-02, NFR-RL-01 |
| Spec / ADR | `06-activity-lifecycle.md`, `08-activity-metrics.md`; ADR-002, ADR-006, ADR-009 (**Proposed**) |
| Dependency | B0-T03, B0-T08 |
| Priority | P0 |
| Technical Risk | Trung bình: ngưỡng lọc và công thức là **Proposed**; làm cấu hình hóa để thay được |
| Expected Output | Mã domain + bộ test với tuyến mẫu trong `test/fixtures/` |
| Test Requirements | Unit test đầy đủ: chuyển trạng thái hợp lệ/không hợp lệ, ba loại thời gian, mất GPS giữ thời gian và đánh dấu đoạn thiếu (không nội suy), một phiên tại một thời điểm, ngưỡng cảnh báo < 60 giây hoặc < 100 m |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (FR Proposed: M03-12/18/24/32; chấp nhận hộp thoại bằng văn bản) |
| Human Approval | Có (FR Proposed) |

| Task | B3-T02 Lược đồ hoạt động, kho dữ liệu và nhật ký phục hồi |
|---|---|
| Module | M06/M09/M10 (dữ liệu) |
| Objective | Bảng activities, track_points, segments, session_log; `ActivityRepository` đọc/ghi local trước; ghi điểm theo lô |
| Scope / Out | Drift + migration v2. **Out:** outbox/đồng bộ (GĐ3), logic phục hồi (B3-T12) |
| FR/BR/AC/NFR | FR-M03-21…23 (chuẩn bị); BR-AL-05, BR-HI-04; NFR-DI-01, NFR-RL-01, NFR-RL-04, NFR-OF-01 |
| Spec / ADR | `data-model.md`; ADR-002, ADR-006, ADR-009 |
| Dependency | B0-T05, B3-T01 |
| Priority | P0 |
| Technical Risk | Trung bình–cao: độ bền khi bị kill chưa đo (S-06); lô ghi phải thử |
| Expected Output | Schema, DAO, repository, test migration |
| Test Requirements | Unit/DB test: ghi lô, đọc lại, giao dịch, migration; test hiệu năng ghi 20.000 điểm |
| Quality Gate | Feature; **High-risk** khi nối với ghi nền |
| Implementation Readiness | **Ready with Conditions**, chỉ cho lược đồ hoạt động/điểm. Bảng `session_log` và mọi thiết kế khôi phục là **tạm thời (provisional)** cho tới khi S-06 xong và PO quyết ADR-009 (Proposed) |
| Human Approval | Có (review kiến trúc dữ liệu) |

| Task | B3-T03 `LocationService` và nguồn vị trí giả |
|---|---|
| Module | M07 GPS & Map |
| Objective | Giao diện nền tảng (`LocationService`, `ForegroundTracker`) và cài đặt giả phát tuyến mẫu, có gián đoạn |
| Scope / Out | Giao diện + giả. **Out:** cài đặt thật (B3-T09) |
| FR/BR/AC/NFR | FR-M03-03, 29 (Pending); BR-GM-02…04; AC-16, AC-36, AC-37; NFR-GA-03 |
| Spec / ADR | `07-gps-map.md`; ADR-008, ADR-009 |
| Dependency | B0-T03 |
| Priority | P0 |
| Technical Risk | Thấp: giao diện phải đủ rộng để cả phương án A và B (ADR-008) dùng được |
| Expected Output | `core/platform/` giao diện + `FakeLocationService` |
| Test Requirements | Unit test với tuyến giả: có/không tín hiệu, độ chính xác thấp |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (phần giao diện); cài đặt thật là **Technical Spike Required** |
| Human Approval | Không |

| Task | B3-T04 Chọn loại hoạt động và màn chuẩn bị |
|---|---|
| Module | M03 Outdoor/M04 Indoor (vào) |
| Objective | Chọn chạy bộ/đi bộ/đạp xe, Ngoài trời/Trong nhà, màn chuẩn bị (đếm lùi, GPS sẵn sàng) |
| Scope / Out | SCR-06, SCR-07. **Out:** màn Trong nhà SCR-10 (chưa có thiết kế) |
| FR/BR/AC/NFR | FR-M03-01, 02, 04…08, 13, 25, 26, 31; BR-AL-01/02/10, BR-GM-01…05, BR-GS-02; AC-14…AC-17, AC-19, AC-20 |
| Spec / ADR | `04-outdoor-tracking.md`; ADR-007, ADR-008 |
| Dependency | B2-T03, B2-T04 (quyền vị trí), B3-T01, B3-T03 |
| Priority | P0 |
| Technical Risk | Thấp |
| Expected Output | Màn chọn/chuẩn bị chạy trên nguồn giả |
| Test Requirements | Widget test luồng và trạng thái GPS giả |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (một phần phụ thuộc spike; chưa kết luận chạy nền) |
| Human Approval | Có (FR Proposed) |

| Task | B3-T05 Màn theo dõi trực tiếp và điều khiển Pause/Resume/Stop/Cancel |
|---|---|
| Module | M03/M06 |
| Objective | Màn theo dõi (thời gian, quãng đường, pace/tốc độ, "--" khi thiếu), nút điều khiển, hộp thoại xác nhận Stop/Cancel, cảnh báo hoạt động ngắn |
| Scope / Out | SCR-08, SCR-11, SCR-13…SCR-17. **Out:** bản đồ thật (B3-T06); các FR **Proposed** (FR-M03-12/18/24/32) chỉ làm sau khi PO xác nhận, nếu chưa thì để bên ngoài phạm vi |
| FR/BR/AC/NFR | FR-M03-09…12, 14…18, 24, 32; BR-AL-03/04/06/08; AC-18, AC-24…AC-32, AC-66, AC-76 |
| Spec / ADR | `06-activity-lifecycle.md`; ADR-002, ADR-006 |
| Dependency | B3-T01, B3-T02, B3-T03, B3-T04 |
| Priority | P0 |
| Technical Risk | Trung bình: cập nhật giao diện liên tục không làm chậm ghi |
| Expected Output | Luồng tạo → ghi (nguồn giả) → lưu |
| Test Requirements | Widget test từng nút; integration test với nguồn giả (xem B5-T03) |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (hộp thoại chỉ có đặc tả văn bản) |
| Human Approval | Có (chấp nhận đặc tả văn bản) |

| Task | B3-T06 `MapView` trừu tượng và cài đặt Google Maps |
|---|---|
| Module | M07 GPS & Map |
| Objective | Lớp `MapView`, hiển thị vị trí và tuyến (polyline đã đơn giản hóa) |
| Scope / Out | Google Maps sau abstraction. **Out:** bản đồ ngoại tuyến, MapLibre, khóa API vào Git |
| FR/BR/AC/NFR | FR-M03-03, 20; BR-GM-02…04; AC-36, AC-37; NFR-GA-03, NFR-OF-02, NFR-PF-03 |
| Spec / ADR | `07-gps-map.md`, `map-architecture.md`; ADR-010 (**Accepted Direction**) |
| Dependency | B3-T03; thêm `google_maps_flutter` (PO duyệt); PO xác minh SKU và điều khoản Google. **Không tạo/bật khóa API hay billing Google trong GĐ1 nếu PO chưa duyệt:** tới lúc đó chỉ làm `MapView` trừu tượng + bản giả. Phân nhóm: phần giao diện `MapView` + bản giả làm trước spike; **cài đặt Google thuộc nhóm sau spike (S-08, S-09)** |
| Priority | P1 |
| Technical Risk | Trung bình: SKU/giá chưa xác minh; hiệu năng polyline (S-09) |
| Expected Output | `MapView` + bản Google; hiển thị tuyến mẫu |
| Test Requirements | Widget test bằng `MapView` giả; kiểm ghi GPS vẫn chạy khi bản đồ lỗi/mất mạng (S-08) |
| Quality Gate | Feature |
| Implementation Readiness | **Technical Spike Required** (S-08, S-09; xác minh Google trước phát hành) |
| Human Approval | **Có:** package, khóa API, điều khoản |

### Nhóm B – sau Batch 1

| Task | B3-T09 Ghi GPS nền thật (Outdoor) |
|---|---|
| Module | M03 Outdoor Tracking |
| Objective | Cài đặt `LocationService`/`ForegroundTracker` bằng phương án chọn từ S-01; dịch vụ foreground kiểu location; lấy mẫu thích ứng; ghi lô vào Drift độc lập mạng/bản đồ |
| Scope / Out | Android. **Out:** iOS, đồng bộ |
| FR/BR/AC/NFR | FR-M03-03, 29 (Pending), 31; BR-GM-01…05, BR-AL-02; AC-14…AC-17, AC-19, AC-20, AC-27, AC-37, AC-38, AC-40; NFR-BG-01, NFR-BG-02, NFR-BC-01, NFR-GA-01, NFR-GA-02, NFR-GA-04, NFR-PF-02 |
| Spec / ADR | `04-outdoor-tracking.md`; ADR-008, ADR-009, ADR-002 |
| Dependency | **B1-T02 (S-01), B1-T03 (S-02)** PASS thật + PO duyệt; B3-T02, B3-T03 |
| Priority | P0 |
| Technical Risk | **Cao** (RK-1, RK-4): bị hệ điều hành/hãng kết thúc ghi |
| Expected Output | Ghi GPS nền chạy trên thiết bị thật |
| Test Requirements | Unit (lọc, lô), integration với nguồn giả, **kiểm thử thiết bị thật** (nhiều hãng), kiểm điểm thiếu/khoảng trống |
| Quality Gate | **High-risk Change**: Feature + Security/Architect review + test thiết bị thật + Human Approval |
| Implementation Readiness | **Technical Spike Required** |
| Human Approval | **Có** |

| Task | B3-T10 Quyền vị trí nền và hướng dẫn tối ưu pin |
|---|---|
| Module | M02 Permissions |
| Objective | Luồng quyền vị trí nền, thông báo foreground, hướng dẫn pin theo hãng (chỉ hiển thị, không xin miễn tối ưu pin trực tiếp) |
| FR/BR/AC/NFR | FR-M02-07 (**Pending**), FR-M02-08; BR-GM-01, BR-PV-02; AC-12, AC-13; NFR-BG-03, NFR-BG-04 |
| Spec / ADR | `02-permissions.md`; ADR-008, ADR-014 |
| Dependency | B1-T02; PO cập nhật FR-M02-07; kiểm chính sách Play |
| Priority | P0 |
| Technical Risk | Cao: chính sách Play về quyền vị trí nền; cần xác minh khi phát hành |
| Implementation Readiness | **Technical Spike Required** |
| Test Requirements | Test thiết bị thật các nhánh cấp/từ chối quyền, Android 14 và 15/16 |
| Quality Gate | High-risk |
| Human Approval | **Có** |

| Task | B3-T11 Tính calo |
|---|---|
| Module | M08 |
| Objective | Công thức calo theo nguồn được duyệt; thiếu thông tin cá nhân → "--" |
| FR/BR/AC/NFR | BR-CAL-01…06; AC-34, AC-35; NFR-DI-05 |
| Spec / ADR | `08-activity-metrics.md`; ADR-009 |
| Dependency | **PO chốt OD-06/RE-4 (công thức có nguồn) và RE-20** |
| Priority | P2 |
| Technical Risk | Trung bình: không "bịa" số |
| Implementation Readiness | **Blocked** |
| Test Requirements | Unit test với bảng giá trị kỳ vọng do PO duyệt |
| Quality Gate | Feature |
| Human Approval | **Có** |

| Task | B3-T12 Khôi phục phiên |
|---|---|
| Module | M09 Session Recovery |
| Objective | Phát hiện phiên dang dở khi mở lại; cho Tiếp tục/Lưu/Hủy; dữ liệu không mất |
| FR/BR/AC/NFR | FR-M03-21…23, FR-M02-08, FR-M06-09; BR-AL-05; AC-12, AC-13, AC-39, AC-41, AC-42; NFR-BG-03, NFR-BG-04, NFR-RL-01 |
| Spec / ADR | `09-session-recovery.md`; ADR-002, ADR-008, ADR-009 |
| Dependency | **B1-T04 (S-06) và B1-T02 PASS thật**; B3-T02, B3-T09, B3-T10 (quyền nền); PO quyết ADR-009 |
| Priority | P0 |
| Technical Risk | **Cao** (RK-2): Force Stop/OS kill |
| Implementation Readiness | **Technical Spike Required** |
| Test Requirements | Unit (logic phát hiện), integration (giả kill), **thiết bị thật** các kịch bản S-06 |
| Quality Gate | High-risk |
| Human Approval | **Có** |

| Task | B3-T13 Trong nhà (Indoor Tracking) |
|---|---|
| Module | M04 |
| Objective | Hoạt động Trong nhà không GPS: thời gian, và dữ liệu cảm biến khi phù hợp; "--" cho phần không đo được |
| FR/BR/AC/NFR | FR-M03-19, 30; FR-XM02-05; BR-IN-01…03, 05, 06, BR-CAL-05; AC-33…AC-35; NFR-DI-05 |
| Spec / ADR | `05-indoor-tracking.md`; ADR-009, ADR-017 (**Proposed**) |
| Dependency | S-03; PO chốt RE-7; **thiết kế SCR-10** |
| Priority | P1 |
| Technical Risk | Trung bình: độ lệch quãng đường ước tính |
| Implementation Readiness | **Technical Spike Required** |
| Test Requirements | Unit test; so sánh với thực tế theo S-03 |
| Quality Gate | Feature |
| Human Approval | **Có:** RE-7, thiết kế SCR-10, phạm vi ước tính |

| Task | B3-T14 Tự động tạm dừng (Auto Pause) |
|---|---|
| Module | M03 |
| Objective | Tự động tạm dừng khi dừng di chuyển; **mặc định tắt** |
| FR/BR/AC/NFR | FR-M03-05 (Proposed); BR-AL-10 |
| Dependency | S-04 (ngưỡng chưa có); B3-T09 |
| Priority | P2 |
| Implementation Readiness | **Technical Spike Required** (ngưỡng); có thể hoãn khỏi GĐ1 nếu PO đồng ý |
| Human Approval | Có |

## 6. Batch 4 – History & Local Data

B4-T02…T05 bắt đầu được khi B3-T01, B3-T02 xong (dùng hoạt động giả); B4-T01 cần thêm B3-T05. Xóa GĐ1 chỉ cục bộ, có xác nhận, không thùng rác (BR-HI-*); phần bài đăng liên kết (BR-HI-08 Pending) **không làm ở GĐ1**.

| Task | B4-T01 Lưu hoạt động và màn kết quả |
|---|---|
| Module | M10 History |
| Objective | Lưu hoạt động khi Stop; màn kết quả; cảnh báo ngắn vẫn lưu được |
| FR/BR/AC/NFR | FR-M04-01, 02…; BR-HI-01, 02, BR-AL-06; AC-43, AC-44; NFR-DI-01 |
| Spec / ADR | `10-history.md`; ADR-006 |
| Dependency | B3-T01, B3-T02, B3-T05 |
| Priority | P0 |
| Technical Risk | Trung bình: tính toàn vẹn khi lưu |
| Test Requirements | Unit/DB test lưu; widget test màn kết quả |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** (một số màn chưa có ảnh; chấp nhận đặc tả văn bản) |
| Human Approval | Có (đặc tả văn bản) |

| Task | B4-T02 Danh sách lịch sử |
|---|---|
| Module | M10 |
| Objective | Danh sách, phân trang cục bộ, trạng thái trống/đang tải/lỗi |
| FR/BR/AC/NFR | FR-M04-03…05; BR-HI-03; AC-45, AC-46; NFR-PF-04, NFR-SC-01 |
| Dependency | B4-T01 |
| Priority | P0 |
| Technical Risk | Thấp–trung bình: hiệu năng danh sách lớn |
| Test Requirements | Widget test; test hiệu năng với dữ liệu lớn giả |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** |
| Human Approval | Có (đặc tả văn bản) |

| Task | B4-T03 Chi tiết hoạt động |
|---|---|
| Module | M10 |
| Objective | Màn chi tiết: chỉ số, tuyến (qua `MapView`), mốc |
| FR/BR/AC/NFR | FR-M04-06…08; BR-GS-06, BR-IN-04; AC-47, AC-48 |
| Dependency | B4-T01, B3-T06 (bản đồ) |
| Priority | P0 |
| Technical Risk | Trung bình: polyline lớn (S-09) |
| Test Requirements | Widget test; kiểm với tuyến 20.000 điểm |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** cho chỉ số và dữ liệu (dùng `MapView` giả); **phần bản đồ thật: Technical Spike Required** (GPS & Map, B3-T06) |
| Human Approval | Có |

| Task | B4-T04 Chỉnh sửa và xóa hoạt động |
|---|---|
| Module | M10 |
| Objective | Sửa tên/ghi chú theo BR đã duyệt; xóa có xác nhận, không thùng rác. Cách ly dữ liệu theo tài khoản (D-A14) thuộc GĐ3, **không** làm ở GĐ1 |
| FR/BR/AC/NFR | FR-M04-09…11; BR-HI-04 (Approved), BR-HI-06, 07; BR-HI-08 (**Pending**, ngoài GĐ1); AC-49 |
| Spec / ADR | `10-history.md`; ADR-018 (**Accepted Direction**) |
| Dependency | B4-T03 |
| Priority | P1 |
| Technical Risk | Trung bình: xóa không hoàn tác |
| Test Requirements | Unit/DB test xóa; widget test hộp thoại xác nhận |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** |
| Human Approval | Có (FR Proposed) |

| Task | B4-T05 Thống kê cơ bản |
|---|---|
| Module | M10 |
| Objective | Tổng quãng đường, thời gian, số hoạt động theo kỳ, tính từ dữ liệu cục bộ |
| FR/BR/AC/NFR | FR-M04-12, 13; AC-50, AC-51; BR-DM-01…06 |
| Dependency | B4-T01; B3-T01 (bộ chỉ số) |
| Priority | P2 |
| Technical Risk | Thấp |
| Test Requirements | Unit test tổng hợp với dữ liệu mẫu |
| Quality Gate | Feature |
| Implementation Readiness | **Ready with Conditions** |
| Human Approval | Có (FR Proposed) |

## 7. Batch 5 – Integration & QA

| Task | Nội dung | Điều kiện | Readiness | Human Approval |
|---|---|---|---|---|
| B5-T01 | Unit test: rà phủ domain (máy trạng thái, chỉ số, bộ lọc, đơn vị), ngưỡng phủ do PO duyệt | Sau từng task | Ready | Không |
| B5-T02 | Widget test: màn chính Light/Dark và vài locale | Sau B2, B3, B4 | Ready | Không |
| B5-T03 | Integration test: ghi (nguồn giả) → lưu → xem; xóa; đổi cài đặt | Sau B3-T05, B4-T01…T04 | Ready with Conditions | Không |
| B5-T04 | UI/E2E: luồng đầu-đến-cuối trên thiết bị/giả lập | Sau B5-T03 | Ready with Conditions | Không |
| B5-T05 | Regression: chạy toàn bộ `quality-gate.ps1 -Task Feature` sau mỗi batch, ghi exit code | Liên tục | Ready | Gate cuối do PO |
| B5-T06 | **Device test** ghi nền, quyền, khôi phục trên ma trận thiết bị | Sau B3-T09, B3-T10, B3-T12 | Technical Spike Required | **Có** |
| B5-T07 | Development Handoff: tổng hợp tài liệu, kết quả kiểm, rủi ro, điều chưa kiểm chứng | Sau B5-T05 | Ready | Có |
| B5-T08 | QA Assessment (`qa-engineer`) theo AC và kịch bản người dùng | Sau gate | Ready | **Có** |
| B5-T09 | Build APK nội bộ (`build-app.ps1`): chỉ khi gate PASS ≤ 24h và PO cho phép | Sau B5-T08 | Ready with Conditions | **Có** |

AC cần phủ ở Batch 5: toàn bộ 76 AC GĐ1 (31 AC phụ thuộc dữ liệu/quyết định chưa có không thể đóng khi các task tương ứng còn Blocked). Mọi kiểm tra không chạy phải ghi **NOT RUN**, không ghi PASS.

## 8. Vấn đề còn mở theo phạm vi chặn

| Phạm vi chặn | Vấn đề | Task bị ảnh hưởng | Xử lý khi nào | Chủ |
|---|---|---|---|---|
| **Project Foundation** | PO duyệt kế hoạch này; tên ứng dụng/`applicationId` tạm; duyệt `flutter create` và thêm package nền (riverpod, go_router, drift…) | B0-T01…T08 | Trước Batch 0 | PO |
| **Một Technical Spike** | Dự án spike riêng; danh sách ≥ 5 thiết bị và ngân sách; ngưỡng đạt (S-01 tỉ lệ điểm/khoảng trống, S-06 mức mất dữ liệu); ngưỡng pin S-02 | B1-T01…T04 | Trước Batch 1 | PO + Technical Lead |
| **Một module cụ thể** | Personal Information: RE-20, khoảng giá trị (D-A13) | B2-T06 | Khi PO duyệt | PO |
| | Calo: công thức có nguồn (OD-06/RE-4) | B3-T11 | Khi PO duyệt | PO |
| | Privacy: mô hình đồng ý, FR-XM01-04/09, Auto Backup | B2-T07 | Cần pháp lý | PO + pháp lý |
| | Indoor: RE-7 và thiết kế SCR-10 | B3-T13 | Sau S-03 | PO + Design |
| | Quyền nền: FR-M02-07 Pending | B3-T10 | Sau S-01 | PO |
| | Nguồn bản dịch 9 ngôn ngữ; bảng màu Dark; video onboarding | B0-T06, B0-T07, B2-T02 | Trước phát hành | PO |
| | UI Gap: 16 gap UI P0 GĐ1 | B2-T03, B3-T05, B4-* | Chấp nhận đặc tả văn bản hoặc bổ sung thiết kế trước khi làm màn tương ứng | PO + Design |
| **Firebase GĐ3** | Region Firestore (Singapore ưu tiên, chưa chốt; tính lại chi phí trước khi tạo CSDL), Blaze/billing (không kích hoạt), project Firebase production, flavor dev/staging/prod (D-A12), Rules/App Check, BR-HI-08 | Không có task ở GĐ1 | Trước kế hoạch GĐ3 | PO |
| **Phát hành** | Xác minh điều khoản/SKU Google Maps, chính sách Play (quyền vị trí nền, foreground service, targetSdk), pháp lý quyền riêng tư, Git vs Git LFS cho tài nguyên thiết kế | B3-T06, B3-T10, B2-T07, B5-T09 | Trước Release | PO + pháp lý |
| **Xử lý sau** | Spike S-05 (Health Connect, GĐ2), tên chính thức ứng dụng, iOS | — | Sau GĐ1 | PO |

Quyết định cần PO **không** được AI tự phê duyệt: Firestore Region, Blaze, Firebase production, công thức calo, UI Gap, pháp lý, FR/BR/AC/NFR Pending.

## 9. Có thể triển khai ngay và cần Spike hoặc Human Decision

| Nhóm | Task |
|---|---|
| **Làm được ngay sau khi PO duyệt kế hoạch và `flutter create`** | B0-T01…T05, B0-T08; B0-T06/T07 (hạ tầng, chờ nguồn dịch và Dark cho nội dung); B3-T01, B3-T03 (giao diện) |
| Làm được sau Batch 0, có điều kiện nhỏ do PO chấp nhận | B2-T01, B2-T03, B2-T05; B3-T02, B3-T04, B3-T05; B4-T01…T05 (dữ liệu giả) |
| Cần Technical Spike | B3-T06 cài đặt Google (S-08, S-09) và bản đồ thật ở B4-T03, B3-T09 (S-01, S-02), B3-T10 (S-01), B3-T12 (S-06, S-01), B3-T13 (S-03), B3-T14 (S-04), B2-T04 (phạm vi nền) |
| Cần Human Decision | B2-T06 (RE-20), B2-T07 (đồng ý, pháp lý), B3-T11 (công thức calo), B3-T13 (RE-7, SCR-10), B2-T02 (video, package), B0-T06/T07 (bản dịch, Dark) |

## 10. Quy tắc thực thi từng task
1. Trước khi bắt đầu: đọc Development Context của task, kiểm `implementation-readiness.md`, kiểm điều kiện mở khóa.
2. Trong khi làm: giữ trong *Scope*; không thêm package ngoài danh sách đã duyệt; mọi khoảng trống chưa chốt ghi lại, không đoán.
3. Sau khi làm: `dart format`, `flutter analyze`, test; chạy `quality-gate.ps1 -Task <loại>`; báo cáo theo AGENTS.md mục 13 (exit code thực tế, điều chưa chạy).
4. Gate cuối và duyệt do PO; bản ghi duyệt `.harness/approvals/<TaskId>.json` do PO tạo.

---
## Tiến độ (cập nhật 2026-12-12)

Trạng thái do agent báo, chưa phải duyệt của PO. Kiểm chứng thiết bị thật: **chưa có**.

| Task | Trạng thái | Ghi chú |
|---|---|---|
| B0-T01…T08 | Completed | Đã commit `babcb70`; Gate B0-B2 PASS (INTEGRATION, APPROVAL NOT RUN) |
| B1-T01 | Partial | Giao thức + dự án spike `spikes/gps_spike` + APK debug đã build; chưa chạy trên thiết bị |
| B1-T02, T03, T04 | Not Started (NOT RUN) | Cần thiết bị thật và quyết định D1–D6; không có kết luận PASS |
| B1-T05 | Not Started | Không bắt buộc |
| B2-T01 | Completed | Logo thật |
| B2-T02 | Partial | Trình phát 3 video + dự phòng đã làm; chờ PO chép 3 tệp video vào `assets/videos/` |
| B2-T03, T05 | Completed | |
| B2-T04 | Partial | Quyền vị trí khi dùng ứng dụng; thông báo chưa xin; quyền nền chờ Spike |
| B2-T06 | Completed (chờ Gate) | PO duyệt RE-20 ngày 2026-12-13: cân nặng 20–300 kg, chiều cao 100–250 cm (cảnh báo ngoài 120–220), tùy chọn, bỏ năm sinh/giới tính; chưa có ảnh thiết kế SCR-31 |
| B2-T07 | Partial | Có khung "Quyền riêng tư" + xóa toàn bộ dữ liệu (OD-13, PO duyệt 2026-12-13, xác nhận 2 bước, không xóa khi đang có phiên). Mô hình đồng ý/analytics chưa làm (GĐ3) |
| B3-T01, T02, T03, T05 | Completed | Không calo; chưa có `session_log` (chờ S-06) |
| B3-T04 | Partial | Có màn chọn loại + quyền + đếm ngược 3-2-1 (hủy được); chưa có chỉ báo "GPS đã định vị" (cần GPS thật, chờ B3-T09) |
| B3-T06 | Partial | Trừu tượng + bản đồ ngoại tuyến mặc định; Google Maps đã cài sau MapView (PO duyệt dùng tạm 2026-12-13, bật bằng dart-define + khóa trong local.properties); chưa kiểm chứng trên thiết bị, điều khoản/SKU chưa xác minh |
| B3-T09, T10, T12 | Blocked | Chờ S-01/S-02/S-06 PASS thật |
| B3-T11, T13, T14 | Not Started | Calo/Indoor/Auto Pause chờ quyết định hoặc spike |
| B4-T01…T04 | Completed | Lưu, danh sách, chi tiết, sửa/xóa |
| B4-T05 | Partial | Tổng quan trong đầu trang Lịch sử |
| B5 | Not Started | Chưa có `integration_test` |

---
*Hết Task Plan V0.1. Không có Human Approval nào được ghi nhận.*

