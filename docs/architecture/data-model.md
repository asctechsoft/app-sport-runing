# Data Model

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Proposed (ADR-006, 011, 018) |
| Phạm vi | Mô hình khái niệm và chính sách; **chưa phải lược đồ SQL/Firestore cuối** |
| Ký hiệu | L = lưu cục bộ (Drift), F = Firestore, S = Cloud Storage, GĐ = giai đoạn bắt đầu có |

## 1. Nguyên tắc dữ liệu
- Mọi bản ghi đồng bộ có: `id` (UUID sinh ở thiết bị), `created_at`, `updated_at` (UTC), `rev` (số nguyên tăng), `deleted_at` (tombstone), `schema_version`, `owner_uid` (nullable khi chưa đăng nhập).
- Hoạt động ghi khi chưa đăng nhập có `owner_uid = null`; sau đăng nhập được **gán** vào tài khoản (xem `sync-strategy.md` mục 6).
- Số đo lưu theo **đơn vị chuẩn SI** (m, s, kg, cm), đổi đơn vị chỉ ở hiển thị.
- **Giá trị không đo được lưu NULL**, hiển thị "--"; không lưu 0 thay cho "không biết".
- Điểm GPS lưu cả điểm bị loại (cờ `rejected`) **[Proposed]**.

## 2. Bảng tổng hợp thực thể
| Thực thể | Nơi lưu | Nguồn dữ liệu chính | Quan hệ | Vòng đời | Chính sách đồng bộ | Chính sách xóa | Truy cập | Nhạy cảm | Migration |
|---|---|---|---|---|---|---|---|---|---|
| **User** (tài khoản) | F `users/{uid}` + Auth; L bản sao | Auth/Firestore | 1–N mọi thực thể | Tạo khi đăng ký (GĐ3) | Hai chiều, ít thay đổi | Xóa tài khoản: xóa toàn bộ (mục 6 firebase-architecture) | Chủ sở hữu | Email, tên (PII) | Phiên bản schema |
| **User Preferences** | L (shared_preferences + bảng nhỏ); F khi đăng nhập | Thiết bị; F sao lưu | 1–1 User | Từ GĐ1 | LWW theo `updated_at` | Cùng tài khoản | Chủ sở hữu | Thấp | Khóa mới có mặc định |
| **Personal Information** (cân nặng, chiều cao, năm sinh, giới tính — chỉ trường cần để tính chỉ số) | L; F khi đăng nhập | Thiết bị (cục bộ); F sao lưu | 1–1 User | GĐ1–2; **tùy chọn, bỏ qua được** | LWW | Xóa theo yêu cầu/tài khoản | Chủ sở hữu | **Sức khỏe/nhạy cảm** | Cột nullable |
| **Weight Record** | L; F `users/{uid}/weights/{id}` | Thiết bị | N–1 User; liên kết "cân nặng hiện hành" | GĐ2 | Outbox, idempotent theo `id` | Tombstone → xóa F | Chủ sở hữu | **Sức khỏe** | — |
| **Activity Session** | L `activity_sessions`; F `users/{uid}/activities/{id}` (sau khi hoàn tất) | **Thiết bị** | 1–N GPS Track Point; 1–1 Summary; 0–1 Post | `recording→…→saved`; sửa tên/ghi chú; xóa | Chỉ đẩy lên **sau khi hoàn tất** (GĐ3); chưa đẩy phiên đang ghi | Có xác nhận; tombstone; không thùng rác (R9) | Chủ sở hữu; riêng tư mặc định | **Vị trí (nhạy cảm cao)** | Cột mới nullable |
| **GPS Track Point** | **L** `track_points` (chủ yếu); S tệp tuyến nén sau hoàn tất | Thiết bị | N–1 Session | Ghi theo lô khi ghi | **Không gửi từng điểm lên Firestore**; gửi 1 tệp nén lên Storage (GĐ3) | Xóa cùng Session | Chủ sở hữu | **Vị trí** | Bảng riêng; mã hóa tệp nén có số phiên bản |
| **Activity Summary** | L cột/bảng; F nhúng trong tài liệu activity (+ polyline rút gọn) | Tính từ điểm (thiết bị) | 1–1 Session | Tính lại khi sửa dữ liệu | Cùng activity | Cùng activity | Chủ sở hữu | Vị trí (bắt đầu/kết thúc) | Có `metrics_version` để tính lại |
| **Activity Metrics** (chi tiết: chia đoạn km, pace theo đoạn, nhịp) | L `activity_splits`; F không (tính lại được) hoặc nhúng gọn | Dẫn xuất | N–1 Session | Dẫn xuất | Không đồng bộ riêng | Cùng activity | Chủ sở hữu | Thấp-vừa | Tính lại khi đổi công thức |
| **Daily Steps** | L `daily_steps`; F `users/{uid}/dailySteps/{yyyymmdd}` | Health Connect/cảm biến | N–1 User | GĐ2 | Một doc/ngày, LWW theo ngày | Cùng tài khoản | Chủ sở hữu | **Sức khỏe** | — |
| **Goals** | L; F `users/{uid}/goals/{id}` | Thiết bị | N–1 User | GĐ2 | LWW | Tombstone | Chủ sở hữu | Thấp | — |
| **Streak** | **Dẫn xuất** từ hoạt động/mục tiêu (L cache); F không | Tính tại thiết bị | từ Activity/Goals | Tính lại khi xóa/sửa hoạt động | Không | Không có | Chủ sở hữu | Thấp | Cache có thể xóa an toàn |
| **Community Profile** | F `communityProfiles/{uid}` | Firestore | 1–1 User | GĐ4; tách khỏi hồ sơ riêng | Hai chiều | Xóa với tài khoản | **Công khai/giới hạn theo cài đặt** | Tên hiển thị, ảnh (PII) | — |
| **Post** | F `posts/{postId}` (+ S ảnh) | Firestore | N–1 Profile; 0–1 Activity | GĐ4 | Thiết bị tạo → F; đọc phân trang | Xóa bởi chủ bài/quản trị; xóa kèm hoạt động (D-A9) | Theo quyền riêng tư bài | Có thể kèm vị trí (rút gọn) | — |
| **Comment** | F `posts/{id}/comments/{cid}` | Firestore | N–1 Post | GĐ4 | Trực tiếp | Chủ bình luận/chủ bài/quản trị | Người đủ quyền xem bài | Văn bản người dùng | — |
| **Like** | F `posts/{id}/likes/{uid}` | Firestore | N–1 Post | GĐ4 | Trực tiếp; đếm do Functions | Chủ like | Người xem bài | Thấp | — |
| **Follow** | F `follows/{followerUid}_{followeeUid}` | Firestore | User–User | GĐ4 | Trực tiếp | Chủ follow | Hai bên | Quan hệ xã hội | — |
| **Report** | F `reports/{id}` (ghi-chỉ cho người báo cáo) | Firestore | → Post/Comment/User | GĐ4 | Trực tiếp | Giữ theo chính sách (chưa quyết) | **Chỉ quản trị** | Có PII người báo | — |
| **Subscription Entitlement** | F `entitlements/{uid}` **chỉ máy chủ ghi**; L cache đọc | **Máy chủ** (xác minh Play) | 1–1 User | GĐ5 | Client chỉ đọc | Cùng tài khoản/hết hạn | Chủ sở hữu đọc | Dữ liệu thanh toán rút gọn | — |
| **Sync Metadata** | L `outbox`, `sync_state`; F `users/{uid}/meta` (tùy chọn) | Thiết bị | — | GĐ3 | — | Dọn sau xác nhận | Nội bộ | Thấp | — |

## 3. Chi tiết thực thể lõi (GĐ1) – trường [Proposed]
**activity_sessions:** `id, owner_uid?, type (run|walk|cycle), environment (outdoor|indoor), status, started_at_utc, ended_at_utc?, tz_offset_min, total_time_ms, moving_time_ms, paused_time_ms, distance_m?, avg_pace_s_per_km?, avg_speed_mps?, max_speed_mps?, elevation_gain_m?, calories_kcal?, steps?, name?, note?, source_device, app_version, metrics_version, last_flush_at, created_at, updated_at, rev, deleted_at?, sync_state`.
**track_points:** `session_id, seq, ts_utc, mono_ms, lat, lon, h_acc_m, alt_m?, v_acc_m?, speed_mps?, bearing_deg?, segment_id, flags(rejected|gap_start|paused|auto_paused)`; khóa chính `(session_id, seq)`; chỉ mục theo `session_id`.
**Hỗ trợ GĐ5 (CR-02):** lưu **điểm thô đầy đủ** (độ chính xác, tốc độ, độ cao, mã đoạn, cờ), thời điểm UTC + mốc đơn điệu → đủ để tính lại pace theo đoạn/độ dốc/phân tích tim sau này và **xuất GPX** (GPX cần vĩ/kinh độ, độ cao, thời gian: đều được lưu). Nhịp tim/cadence: **chưa có nguồn ở GĐ1**; thêm cột nullable khi có.

## 4. Lưu tuyến và dung lượng
Ước tính **[Proposed]**: 1 điểm ≈ 40–60 byte nén/delta; 1 giờ ở 1 Hz = 3.600 điểm ≈ 150–220 KB trong SQLite (có chỉ mục lớn hơn), tệp tuyến nén ≈ 30–60 KB/giờ. Cần đo thực tế (S-02). Chính sách giữ: giữ điểm thô vô thời hạn cục bộ trừ khi người dùng xóa hoạt động; có thể thêm "dọn điểm bị loại" sau.
Tệp tuyến tải lên: định dạng nhị phân/delta + gzip, có `format_version`; kèm đường rút gọn (≤ ~200 điểm, vài KB) lưu trong tài liệu Firestore để hiển thị danh sách/nguồn cấp mà **không tải tệp tuyến**.

## 5. Thông tin cá nhân – khoảng giá trị hợp lệ đề xuất (RE-20, chưa duyệt)
Nguyên tắc: chặn lỗi nhập vô lý, không loại người dùng thật. Căn cứ là phạm vi sinh học thực tế và giới hạn ghi nhận kỷ lục; **không phải tiêu chuẩn y tế**.
| Trường | Khoảng đề xuất | Căn cứ |
|---|---|---|
| Cân nặng | 20–300 kg (hiển thị theo đơn vị người dùng) | Dưới 20 kg gần như không có người trưởng thành; trên 300 kg là cực hiếm nhưng tồn tại; cho phép nhập để không chặn người thật |
| Chiều cao | 100–250 cm | Người trưởng thành thực tế; có cảnh báo (không chặn) ngoài 120–220 cm |
| Năm sinh (tùy chọn) | tuổi 10–100 tại thời điểm hiện tại | Dưới 10 không thuộc đối tượng dự kiến; **không thu thập tuổi nếu không cần chỉ số** |
| Giới tính (tùy chọn) | Nam/Nữ/Không muốn nêu | Chỉ dùng nếu công thức calories cần; có thể bỏ khỏi GĐ1 |
Hệ quả: ngoài khoảng → báo lỗi nhập; thiếu dữ liệu → "--" ở chỉ số phụ thuộc. Dữ liệu trẻ em và chính sách tuổi tối thiểu: **chưa quyết, cần xác minh pháp lý**.

## 6. Xóa
- **Hoạt động:** xác nhận → đánh dấu `deleted_at` + `sync_state=pending_delete` → cập nhật thống kê/mục tiêu/Streak cục bộ → khi đã đồng bộ xóa trên F/S thì dọn hẳn khỏi cục bộ. **Không thùng rác ở bản đầu** (R9).
- **Phụ thuộc:** bài đăng liên kết → xử lý theo D-A9 (đề xuất xóa kèm cảnh báo).
- **Bản sao:** ảnh/tệp tuyến trên Storage xóa cùng; bản sao ở bài đăng của người khác (nếu có chia sẻ lại): chưa có tính năng chia sẻ lại → không phát sinh.
- **Xóa tài khoản:** xóa mọi dữ liệu theo `firebase-architecture.md` mục 9.

## 7. Migration
`schema_version` ở DB; Drift migration có kiểm thử với DB mẫu mỗi phiên bản; **thêm cột nullable** là mặc định; không xóa cột trong phiên bản kế tiếp. Tài liệu Firestore có `schema_version`; client chịu được trường lạ (bỏ qua). Khi `metrics_version` đổi, tính lại chỉ số từ điểm thô.

---
*Hết Data Model V0.1.*
