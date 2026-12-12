# GPS & Activity Tracking Architecture

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Proposed (ADR-008, 009, 017) |
| Quy ước | Thuật toán, công thức, ngưỡng **chưa kiểm chứng** được đánh dấu **[Proposed]** kèm kế hoạch kiểm thử thiết bị thật (mục 12). **Không có phần nào trong tài liệu này được coi là đã xác minh bằng chạy thật** |

## 1. Vòng đời phiên hoạt động
```mermaid
stateDiagram-v2
  [*] --> Idle
  Idle --> Preparing: Người dùng chọn Bắt đầu
  Preparing --> Idle: Từ chối quyền / hủy
  Preparing --> Recording: Đủ điều kiện (Ngoài trời: có quyền và tín hiệu; Trong nhà: không cần GPS)
  Recording --> Paused: Tạm dừng thủ công / tự động (nếu bật)
  Paused --> Recording: Tiếp tục
  Recording --> Stopping: Kết thúc
  Paused --> Stopping: Kết thúc
  Stopping --> Saved: Lưu (có hoặc không qua cảnh báo hoạt động ngắn)
  Stopping --> Discarded: Bỏ (đã xác nhận)
  Stopping --> Recording: Quay lại ghi
  Recording --> Discarded: Hủy sau xác nhận
  Recording --> Recovering: Khởi động lại sau khi tiến trình bị hệ điều hành kết thúc
  Paused --> Recovering: tương tự
  Recovering --> Recording: Tiếp tục
  Recovering --> Saved: Lưu
  Recovering --> Discarded: Bỏ
  Saved --> [*]
  Discarded --> [*]
```
- **Một phiên tại một thời điểm.** Bản ghi phiên có trạng thái bền (`recording|paused|stopping|saved|discarded`) trong DB, nên máy trạng thái **tái dựng được sau khi tiến trình chết**.
- Loại hoạt động (chạy/đi bộ/đạp xe) và môi trường (Ngoài trời/Trong nhà) cố định khi bắt đầu; ảnh hưởng đơn vị (pace với chạy/đi bộ, speed với đạp xe), nguồn đo và hiệu chỉnh.
- Tạm dừng: **tách ba loại thời gian** (tổng, di chuyển, tạm dừng; thời gian tạm dừng không tính vào di chuyển).

## 2. Ghi GPS
**Dòng dữ liệu:** `Nguồn vị trí → bộ lọc → bộ ghi lô → SQLite (track_points) → (song song) luồng cho UI`.
- Bộ ghi lô: gom điểm **5 điểm hoặc 5 giây** (giá trị **[Proposed]**), ghi trong một giao dịch Drift; sau mỗi lô cập nhật `last_flush_at` của phiên (heartbeat). Mục đích: tối thiểu dữ liệu mất khi tiến trình bị kết thúc đột ngột.
- Mỗi điểm lưu: thứ tự, thời gian thiết bị (UTC), vĩ độ, kinh độ, độ chính xác ngang, độ cao (nếu có), tốc độ và hướng do nguồn cung cấp (nếu có), mã đoạn (segment), cờ (đã lọc, bị loại, nghi nhiễu). **Điểm bị lọc vẫn có thể lưu cờ `rejected`** để phục vụ phân tích GĐ5 và gỡ lỗi, thay vì xóa (quyết định lưu giữ **[Proposed]**, đánh đổi: tốn thêm dung lượng).
- **Chu kỳ lấy mẫu [Proposed]:** mục tiêu ~1 s khi chạy/đạp xe, ~2 s khi đi bộ; bộ lọc khoảng cách tối thiểu ~3 m; độ chính xác yêu cầu "cao". Giá trị phải hiệu chỉnh khi thử.

## 3. Ghi nền và dịch vụ foreground trên Android
| Thực tế (tài liệu Android Developers đã đọc 2026-12-11) | Hệ quả thiết kế |
|---|---|
| Dịch vụ foreground kiểu vị trí cần `android:foregroundServiceType="location"` và quyền `FOREGROUND_SERVICE_LOCATION` (Android 14, ứng dụng nhắm API 34 trở lên), cộng quyền vị trí đã cấp | Khai báo manifest và đã cấp quyền **trước** khi khởi động dịch vụ |
| Từ API 31, **không được khởi động dịch vụ foreground từ nền** (trừ ngoại lệ) | Chỉ bắt đầu ghi **khi ứng dụng đang hiển thị** (người dùng bấm Bắt đầu) |
| Dịch vụ vị trí bắt đầu khi ứng dụng đang hiển thị vẫn nhận vị trí ở nền với quyền "khi đang dùng" | Có thể **không** bắt buộc xin quyền vị trí nền (`ACCESS_BACKGROUND_LOCATION`) cho ghi hoạt động; **cần xác minh bằng thử và đối chiếu chính sách Play**. Tránh xin quyền nền nếu không cần (giảm rủi ro duyệt) |
| Ứng dụng nền không có dịch vụ foreground chỉ nhận cập nhật vị trí vài lần mỗi giờ | **Không** dùng `workmanager`/cách khác để ghi GPS |
| Tiến trình ở trạng thái cached có thể bị kết thúc bất kỳ lúc nào; tiến trình có dịch vụ foreground được coi quan trọng hơn | Đây là lý do dùng dịch vụ foreground; **không phải bảo đảm** |
| Play: loại dịch vụ foreground phải khai báo trong Play Console; vị trí nền cần khai báo riêng | Hồ sơ phát hành cần mô tả mục đích (ghi hoạt động do người dùng bắt đầu) |

**Hai phương án triển khai [Proposed] – chọn bằng spike S-01:**
| | **A. Plugin (`geolocator` 14.2.0, MIT) với cấu hình thông báo foreground** | **B. Dịch vụ Kotlin gốc ghi vào nhật ký tệp, Dart đọc lại** |
|---|---|---|
| Ưu | Ít mã gốc; đã có thông báo foreground | Ghi không phụ thuộc engine Dart; sống sót khi giao diện/engine bị hủy |
| Nhược | Phụ thuộc engine Dart còn sống; chưa biết hành vi khi người dùng vuốt đóng ứng dụng khỏi gần đây trên từng hãng | Nhiều mã gốc hơn; phải bảo trì bên Android; đồng bộ nhật ký vào DB |
| Khi chọn | Nếu spike chứng minh ghi liên tục tin cậy | Nếu A mất dữ liệu khi vuốt đóng ứng dụng hoặc trên thiết bị tiết kiệm pin mạnh |
`flutter_foreground_task` 11.0.3 (MIT) là phương án trung gian cho A. `flutter_background_service`, `background_locator_2` không chọn (ít cập nhật hoặc ngừng).

**Thông báo foreground:** hiển thị trạng thái ghi, thời gian, quãng đường, nút Tạm dừng/Kết thúc (nội dung do thiết kế duyệt). Thông báo này là điều kiện bắt buộc của dịch vụ foreground, **không thể bỏ**.

## 4. Tắt màn hình, tạm dừng, tiếp tục, dừng, hủy
- Tắt màn hình: dịch vụ foreground tiếp tục; `wakelock_plus` (tùy chọn, mặc định **không** giữ sáng màn hình) chỉ cho màn hình đang xem.
- Tạm dừng: dừng cộng quãng đường và thời gian di chuyển; **có thể giữ nguồn vị trí hoặc tắt để tiết kiệm pin** (đánh đổi: giữ nguồn → tự phát hiện di chuyển cho Auto Pause nhanh hơn; **[Proposed]: giữ nguồn khi Auto Pause bật, tắt khi tạm dừng thủ công** sau X giây — X xác định qua kiểm thử).
- Dừng: màn Kết thúc → áp dụng cảnh báo hoạt động ngắn (R9: **dưới 60 giây, hoặc Ngoài trời đo được dưới 100 m**; không áp dụng ngưỡng quãng đường cho Trong nhà hoặc khi không đủ dữ liệu GPS; người dùng vẫn có thể lưu; ngưỡng ban đầu, đánh giá lại khi kiểm thử).
- Hủy: chỉ sau xác nhận; xóa phiên và điểm liên quan.
- **Tự động tạm dừng:** mặc định **TẮT** (R7/R9); khi bật, ngưỡng phát hiện (tốc độ/thời gian đứng yên) **chưa có giá trị** — xác định qua đánh giá và kiểm thử (S-04).

## 5. Mất GPS và mất mạng
| Tình huống | Hành vi |
|---|---|
| Mất tín hiệu GPS | **Thời gian vẫn chạy**; không nội suy quãng đường; đánh dấu **đoạn thiếu** (cờ ở điểm trước/sau, `segment` mới khi có lại); chỉ báo mất GPS trên UI |
| Có lại GPS | Đoạn mới; **không nối thẳng điểm cuối trước mất với điểm đầu sau mất vào quãng đường** (quyết định **[Proposed]**; đánh đổi: có thể thiếu quãng đường thật) |
| Mất mạng | **Không ảnh hưởng ghi**; chỉ ảnh hưởng nền bản đồ và đồng bộ |
| Mất nền bản đồ | Vẫn ghi; hiển thị đường polyline trên nền trống hoặc chỉ số liệu |
| Quyền bị thu hồi khi đang ghi | Dịch vụ ghi dừng nhận điểm; **giữ thời gian**; thông báo cho người dùng và hướng dẫn cấp lại |
| Tắt dịch vụ vị trí hệ thống | Như mất GPS; cảnh báo |

## 6. Lọc nhiễu GPS [Proposed]
Quy trình theo thứ tự; mọi ngưỡng **là giá trị khởi đầu để hiệu chỉnh**:
1. Loại điểm có độ chính xác ngang kém (khởi đầu: > 30 m).
2. Loại điểm có **tốc độ ngầm định** vượt trần theo loại hoạt động (khởi đầu: đi bộ 4 m/s, chạy 10 m/s, đạp xe 25 m/s) — nhảy vị trí.
3. Bỏ điểm cách điểm hợp lệ trước dưới khoảng cách tối thiểu khi đang đứng yên (giảm "rung").
4. Làm mượt nhẹ (trung bình trượt hoặc Kalman đơn giản) **chỉ cho hiển thị tuyến**, **không** sửa dữ liệu thô đã lưu.
5. Độ cao: **không dùng để tính quãng đường**; nếu hiển thị độ cao tích lũy thì làm mượt và dán nhãn ước tính (thiết bị khác nhau, độ chính xác độ cao thấp hơn ngang).
Khoảng cách tính bằng công thức haversine hoặc tương đương trên elipsoid; đủ chính xác cho quãng đường vài chục km (sai số thuật toán so với nhiễu GPS không đáng kể).

## 7. Chỉ số
| Chỉ số | Công thức/nguồn | Điều kiện hiển thị "--" |
|---|---|---|
| Quãng đường (Ngoài trời) | Tổng khoảng cách giữa các điểm hợp lệ liên tiếp **trong cùng đoạn** | Không đo được hoặc không đủ GPS |
| Quãng đường (Trong nhà) | Từ cảm biến phù hợp (bước chân × sải bước ước tính) **[Proposed]**, nếu đo được; nếu không, **không hiển thị** | Không đo được |
| Thời gian: tổng, di chuyển, tạm dừng | Từ đồng hồ đơn điệu + mốc phiên; di chuyển = tổng − tạm dừng | — |
| Pace (chạy/đi bộ) | thời gian di chuyển / quãng đường | Quãng đường bằng 0 hoặc thiếu |
| Speed (đạp xe) | quãng đường / thời gian di chuyển | tương tự |
| Calories | `MET × cân nặng(kg) × giờ` **[Proposed]**; bảng MET theo loại hoạt động/tốc độ chưa được rà soát nguồn | Thiếu cân nặng hoặc quãng đường/tốc độ; **không bịa** |
| Bước chân | Cảm biến bước của thiết bị (Trong nhà khi phù hợp) hoặc Health Connect (GĐ2) | Không hỗ trợ/không cấp quyền |
Thời gian dùng **đồng hồ đơn điệu** (không đổi khi người dùng chỉnh giờ hệ thống) kèm mốc UTC để hiển thị.

## 8. Phục hồi phiên
**Phân biệt hai tình huống (không gộp):**
| | **Hệ điều hành kết thúc tiến trình** (thiếu bộ nhớ, tối ưu pin, crash) | **Người dùng Force Stop** |
|---|---|---|
| Cơ sở | Tiến trình cached có thể bị kết thúc bất kỳ lúc nào (tài liệu Android) | Ứng dụng chuyển sang trạng thái "stopped"; theo tài liệu, ứng dụng stopped **không nhận broadcast ngầm định** cho tới khi người dùng mở lại. Việc báo thức/job có bị chặn và việc ứng dụng có được khởi động lại hay không: **chưa xác nhận từ trang đã đọc, cần kiểm thử** |
| Khả năng tự khởi động lại dịch vụ ghi | Có thể, nếu dịch vụ được thiết kế `START_STICKY`; **không bảo đảm** và dịch vụ foreground **không thể khởi động lại từ nền** theo giới hạn API 31 (có thể nhận ngoại lệ) | **Coi là không** |
| Việc cần làm | Phát hiện ở lần mở sau (hoặc khi dịch vụ tự bật lại): phiên `recording/paused` với `last_flush_at` cũ | Giống cột trái: chỉ phát hiện ở lần mở sau |
| Dữ liệu | Còn đến lô cuối đã ghi | Còn đến lô cuối đã ghi |
**Quy trình khi mở ứng dụng:** nếu còn phiên chưa kết thúc → hộp thoại **Tiếp tục / Lưu / Bỏ** (R7). Khoảng thời gian không có dữ liệu giữa `last_flush_at` và hiện tại được đánh dấu **đoạn thiếu** (không tính quãng đường); thời gian của khoảng này **không tự động tính là thời gian di chuyển**: **[Proposed]** tính vào "tạm dừng không rõ" và cho người dùng xác nhận khi Lưu. Không hứa phục hồi đầy đủ.

## 9. Tối ưu pin [Proposed]
Mức lấy mẫu thích ứng (giảm tần suất khi đứng yên), tránh bật bản đồ liên tục trong khi màn hình tắt, ghi theo lô, tắt nguồn vị trí khi tạm dừng lâu. Hướng dẫn người dùng về tối ưu pin của hãng: chỉ hiển thị hướng dẫn; **không** xin miễn tối ưu pin trực tiếp (Play hạn chế yêu cầu này cho trường hợp "chấp nhận được" theo tài liệu). Mục tiêu tiêu hao pin: chưa có; đo ở S-02.

## 10. Bước chân và Health Connect (GĐ2)
- Health Connect tương thích Android SDK 28 trở lên; `StepsRecord`, tổng hợp `COUNT_TOTAL`; đọc nền cần `READ_HEALTH_DATA_IN_BACKGROUND`; lịch sử: Android 14 trở lên không giới hạn dữ liệu của chính ứng dụng, 30 ngày cho dữ liệu ứng dụng khác; Android thấp hơn 30 ngày, muốn xa hơn cần `PERMISSION_READ_HEALTH_DATA_HISTORY` (theo tài liệu đã đọc). **Giới hạn tốc độ và việc Health Connect là mô-đun nền tảng hay ứng dụng riêng ở từng phiên bản Android: chưa xác nhận.**
- Gói `health` 14.0.0 (MIT) là ứng viên; **cần spike S-05** (quyền, độ trễ, nhiều nguồn trùng bước, Play Console khai báo dữ liệu sức khỏe).
- Nguồn bước **trùng** (cảm biến vs Health Connect): một nguồn quy định cho mỗi ngày **[Proposed]**: Health Connect khi người dùng cấp quyền, ngược lại cảm biến thiết bị.
- Dữ liệu sức khỏe là nhạy cảm: xem `security-privacy.md`.

## 11. Trong nhà
Không GPS, không bản đồ tuyến. Đo qua cảm biến khi phù hợp (bước chân; gia tốc kế qua `sensors_plus` 7.1.1 để tăng độ tin cậy nhịp/chuyển động **[Proposed]**). Khi không đo được quãng đường: chỉ ghi dữ liệu khả dụng (thời gian, bước nếu có); hiển thị "--" cho phần còn lại. Hiệu chỉnh sải bước: **chưa quyết**, spike S-03.

## 12. Kế hoạch kiểm thử thiết bị thật (không thay thế bằng giả lập)
| Mã | Nội dung | Tiêu chí cần chốt |
|---|---|---|
| S-01 | Ghi Ngoài trời ≥ 60 phút, màn hình tắt, trên ≥ 5 thiết bị (Samsung, Xiaomi, OPPO/realme, Pixel, một thiết bị thấp cấp) và ≥ 2 phiên bản Android (14, 15/16) | Tỉ lệ điểm đủ, khoảng trống, hành vi khi vuốt đóng ứng dụng, khi tiết kiệm pin bật |
| S-02 | Đo tiêu hao pin trong 60 phút chạy với các cấu hình lấy mẫu | Ngưỡng chấp nhận: chưa có, do PO/NFR quyết |
| S-03 | Trong nhà (băng chạy, đi quanh nhà): độ lệch quãng đường vs thực | Có hay không đưa ước tính quãng đường Trong nhà vào GĐ1 |
| S-04 | Tự tạm dừng: dừng đèn đỏ, đi chậm, đi bộ lẫn chạy | Ngưỡng phát hiện |
| S-05 | Health Connect: quyền, trùng nguồn, độ trễ | Phạm vi GĐ2 |
| S-06 | Recovery: kết thúc tiến trình bằng công cụ, Force Stop, cạn pin, khởi động lại máy | Dữ liệu còn lại, thời gian phát hiện |
| S-07 | Chất lượng GPS: đô thị đông, tán cây, hầm, so với đồng hồ chuẩn hoặc tuyến đo trước | Ngưỡng lọc |
| S-08 | Mất/có mạng, tắt nền bản đồ trong khi ghi | Ghi không bị gián đoạn |
Kết quả kiểm thử phải được ghi và dùng để cập nhật ADR-008/009 trước khi chốt GĐ1.

---
*Hết Activity Tracking Architecture V0.1.*
