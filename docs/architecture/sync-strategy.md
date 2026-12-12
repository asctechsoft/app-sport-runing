# Sync Strategy

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Proposed (ADR-011, 018). Có hiệu lực từ GĐ3; GĐ1–2 không đồng bộ |

## 1. Mô hình
**Local-first, đẩy bất đồng bộ.** Ghi vào SQLite trong cùng giao dịch với một dòng `outbox`. `SyncEngine` đọc outbox và đẩy tới Firestore/Storage khi có mạng và đã đăng nhập. Kéo thay đổi bằng truy vấn `updated_at > cursor` theo từng bộ sưu tập của người dùng. Người dùng **không** chờ đồng bộ để thấy dữ liệu.

## 2. Outbox
| Trường | Ý nghĩa |
|---|---|
| `op_id` | UUID, **khóa idempotency** |
| `entity`, `entity_id`, `op` (upsert/delete) | Đối tượng |
| `payload_hash`, `attempts`, `next_retry_at`, `last_error` | Thử lại |
Thứ tự: theo thực thể; hoạt động trước, tệp tuyến sau (tài liệu activity ở trạng thái `route_pending` cho tới khi tệp tải lên thành công, sau đó cập nhật `route_uploaded`).
**Thử lại:** lùi theo cấp số nhân có nhiễu (ví dụ 30 s → 2 phút → 10 phút → 1 giờ, trần 6 giờ) **[Proposed]**; dừng thử khi lỗi quyền hạn (cần đăng nhập lại) hoặc hạn mức.

## 3. Idempotency
- ID hoạt động sinh ở thiết bị → `set()` vào `users/{uid}/activities/{id}` **lặp lại không tạo bản trùng**.
- Tệp tuyến: đường dẫn cố định theo `activityId` + `rev`; tải lại ghi đè an toàn.
- Thao tác tạo bài đăng dùng `postId` do client sinh.

## 4. Xung đột
| Thực thể | Quy tắc [Proposed] |
|---|---|
| Hoạt động (sửa tên/ghi chú) | Last-writer-wins theo `updated_at` do **máy chủ** (`serverTimestamp`) khi đẩy; kèm `rev`; sửa trùng hiếm vì một thiết bị chủ yếu |
| Dữ liệu đo (điểm, chỉ số) | **Bất biến sau khi hoàn tất**; thiết bị tạo là nguồn duy nhất; không có xung đột |
| Xóa vs sửa | **Xóa thắng** (tombstone); sửa đến sau xóa bị bỏ |
| Cân nặng, mục tiêu | LWW theo bản ghi |
| Bước chân theo ngày | Giá trị lớn hơn thắng hoặc nguồn Health Connect thắng; **cần quyết khi làm GĐ2** |
| Nhiều thiết bị | **Chưa có yêu cầu**; thiết kế cho phép (dựa trên ID + tombstone) nhưng **không cam kết** hỗ trợ nhiều thiết bị chủ động ở GĐ3 |

## 5. Offline
Mọi thao tác ghi chạy được ngoại tuyến; outbox tăng. Bộ nhớ đệm ngoại tuyến của Firestore SDK chỉ dùng cho dữ liệu cộng đồng (đọc); **dữ liệu hoạt động của người dùng luôn đọc từ SQLite**, không từ cache Firestore.

## 6. Chuyển dữ liệu cục bộ khi đăng nhập lần đầu
| Tình huống | Hành vi đề xuất |
|---|---|
| Tài khoản mới, có dữ liệu cục bộ | Tự động gán `owner_uid`, đẩy toàn bộ (có thể hỏi người dùng nếu lượng lớn/dữ liệu di động) |
| Tài khoản cũ trên thiết bị mới trống | Kéo xuống |
| Tài khoản cũ **và** có dữ liệu cục bộ chưa đăng nhập | Hợp nhất: giữ cả hai; ID duy nhất nên không trùng; hỏi người dùng nếu xung đột hồ sơ cá nhân/cân nặng (một nguồn thật cho cân nặng) |
| Đăng xuất | **Đã quyết R10:** không tự xóa dữ liệu cục bộ; **cách ly theo tài khoản** (mọi truy vấn lọc theo `owner_uid` của phiên hiện tại; dữ liệu `owner_uid = A` không hiển thị khi đăng nhập B hoặc ở trạng thái khách; dữ liệu khách `owner_uid = null` chỉ hiển thị ở trạng thái khách cho tới khi được gán). "Xóa dữ liệu trên máy này" là lựa chọn riêng, **chưa được duyệt** |
| Đổi tài khoản trên cùng thiết bị | Dữ liệu `owner_uid` khác **không** trộn; cảnh báo, tách theo chủ |
Điểm cần PO xác nhận: **hành vi khi đăng xuất** (đề xuất mặc định giữ dữ liệu trên máy); đưa vào bảng quyết định của `architecture.md` như D-A14.

## 7. Xóa đồng bộ
`delete` trong outbox → xóa tài liệu và tệp tuyến trên Storage → khi cả hai xác nhận mới xóa bản ghi cục bộ. Nếu hoạt động có bài đăng: theo D-A9. Nếu thiết bị ngoại tuyến lâu, tombstone được giữ cho đến khi gửi xong. Tombstone trên F không cần giữ lâu vì chưa hỗ trợ đa thiết bị; **[Proposed]** xóa thẳng tài liệu.

## 8. Chi phí đồng bộ
Một hoạt động ≈ 1–2 ghi Firestore + 1 tệp Storage; **không có ghi theo từng điểm**. Kéo thay đổi dùng con trỏ `updated_at` để chỉ đọc thay đổi mới. Chi tiết ở `cost-estimation.md`.

## 9. Quan sát và gỡ lỗi
Màn hình trạng thái đồng bộ (đang chờ N mục, lỗi lần cuối); nhật ký đồng bộ **không chứa nội dung hoạt động hay tọa độ**.

## 10. Kiểm thử
Mô phỏng mạng chập chờn, ứng dụng bị kill giữa chừng, đẩy trùng, xóa trong khi đang tải lên, thay đổi tài khoản.

---
*Hết Sync Strategy V0.1.*
