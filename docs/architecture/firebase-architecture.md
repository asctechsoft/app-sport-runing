# Firebase Architecture

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Proposed (ADR-003 là ràng buộc PO; ADR-012, 013, 015, 018 Proposed) |
| Ràng buộc | Chưa tạo project, chưa deploy, chưa bật dịch vụ trả phí, **không thay đổi Firebase Console**. `google-services.json` ở thư mục gốc **không được đọc, sửa, công khai, hay đưa vào Git** |
| Giá | Xem `cost-estimation.md` (trang chính thức đọc 2026-12-11) |

## 1. Phân loại: SDK client làm trực tiếp được gì, cái gì cần backend tin cậy
| Việc | SDK client + Security Rules | Cần Cloud Functions/backend tin cậy |
|---|---|---|
| Đăng ký/đăng nhập (email, Google) | ✔ | — |
| Ghi/đọc dữ liệu riêng của người dùng (`users/{uid}/…`) | ✔ (Rules theo `uid`) | — |
| Tải/xóa tệp tuyến/ảnh của chính mình | ✔ (Storage Rules) | — |
| Bài đăng, bình luận, thích, theo dõi | ✔ ghi bởi client (Rules kiểm tra chủ sở hữu, độ dài, trường cho phép) | Bộ đếm chính xác (like/comment count) và chống lạm dụng: **Functions trigger** (GĐ4) |
| Xác minh biên nhận Google Play, cấp Premium | ✘ **không được tin client** | ✔ Function gọi Google Play Developer API; ghi `entitlements/{uid}` |
| Xóa tài khoản và toàn bộ dữ liệu | Client xóa được dữ liệu riêng nhưng **không đủ** cho dữ liệu cộng đồng/đệ quy | ✔ Function callable (hoặc extension chính thức; **chưa xác minh**) |
| Gửi thông báo cho người theo dõi | ✘ | ✔ Function + FCM |
| Kiểm duyệt (xử lý báo cáo, ẩn nội dung) | ✘ | ✔ công cụ quản trị (Admin SDK) — **phạm vi chưa quyết** |
| Nguồn cấp (feed) | Truy vấn trực tiếp (`whereIn` theo danh sách theo dõi, giới hạn nhỏ) | Fan-out khi số theo dõi lớn: Functions |
Không dựng REST API riêng cho mọi thứ: Firestore + Rules đủ cho CRUD của người dùng; chỉ **một nhóm nhỏ callable/trigger Functions** cho các việc cần tin cậy.

## 2. Xác thực
- Phương thức GĐ3: email/mật khẩu và Google (theo thiết kế UI-26..28); **phương thức khác chưa quyết**. Xác thực số điện thoại: **không đề xuất** (tính phí theo SMS, đơn giá chưa xác nhận).
- Luồng: ghi **ẩn danh (chưa đăng nhập)** → tùy chọn đăng ký/đăng nhập → chuyển dữ liệu cục bộ (`sync-strategy.md` mục 6). **Không dùng ẩn danh của Firebase** (không cần: dữ liệu cục bộ đã là "khách"); tránh thêm loại tài khoản.
- Đăng xuất, đổi mật khẩu, quên mật khẩu: theo SDK. Xác minh email trước khi dùng cộng đồng **[Proposed]**.
- Xóa tài khoản trong ứng dụng (yêu cầu cửa hàng cần xác minh): mục 9.

## 3. Cloud Firestore – cấu trúc [Proposed]
```
users/{uid}                              profile riêng, cài đặt, thông tin cá nhân (tùy chọn)
users/{uid}/activities/{activityId}      tóm tắt + polyline rút gọn + tham chiếu tệp tuyến
users/{uid}/weights/{id}
users/{uid}/dailySteps/{yyyymmdd}
users/{uid}/goals/{id}
users/{uid}/meta/sync                    (tùy chọn)
entitlements/{uid}                       CHỈ máy chủ ghi
communityProfiles/{uid}                  công khai theo cài đặt
posts/{postId}                           bài đăng (chủ: authorUid, activityId?, visibility, đếm)
posts/{postId}/comments/{commentId}
posts/{postId}/likes/{uid}
follows/{followerUid}_{followeeUid}
reports/{reportId}                       chỉ tạo, chỉ quản trị đọc
```
Lý do: dữ liệu riêng dưới `users/{uid}` giúp Rules đơn giản và truy vấn theo chủ; cộng đồng ở cấp gốc để truy vấn chéo người dùng. Tài liệu activity không chứa điểm GPS; **tối đa vài KB** (giới hạn tài liệu 1 MiB không phải vấn đề).

## 4. Security Rules – nguyên tắc (mô tả, chưa viết rules)
- Mặc định **từ chối**; mở theo từng đường dẫn.
- `users/{uid}/**`: chỉ `request.auth.uid == uid`; xác thực loại và độ dài trường; không cho client sửa các trường do hệ thống quản lý (`rev` do máy chủ, `entitlement`).
- `entitlements/{uid}`: client **chỉ đọc** bản của mình; ghi **chỉ** từ Admin SDK (Functions).
- `communityProfiles`: đọc theo cài đặt hiển thị; ghi chỉ chủ.
- `posts`: tạo bởi người xác thực email; `authorUid == auth.uid`; không cho sửa `authorUid`, đếm; đọc theo `visibility`; hoạt động riêng tư **không bao giờ** xuất hiện trong bài đăng nếu chưa chia sẻ.
- `reports`: tạo được, không đọc/sửa lại; quản trị qua Admin SDK.
- Kiểm thử Rules bằng Firebase Emulator trước khi triển khai (khi được phép dùng); **chưa chạy**.

## 5. Storage Rules – nguyên tắc
Đường dẫn `users/{uid}/routes/{activityId}.bin` chỉ chủ đọc/ghi; giới hạn kích thước (ví dụ tối đa vài MB) và kiểu nội dung; `posts/{postId}/images/*` chủ bài ghi, đọc theo quyền bài; ảnh **loại bỏ metadata vị trí (EXIF)** ở phía client trước khi tải lên **[Proposed]**. Giá trị cụ thể chưa chốt.

## 6. Chỉ mục và phân trang
Chỉ mục kép cần: hoạt động theo `started_at desc` (đơn trường, tự động), bài đăng theo `createdAt desc` kèm `visibility`/`authorUid`, theo dõi theo `followerUid`. Phân trang bằng `startAfter` (con trỏ), **cỡ trang 20** (đề xuất); không dùng `offset` (tính phí đọc mọi tài liệu bị bỏ qua). Chỉ mục khai báo trong tệp cấu hình (chưa tạo).

## 7. Cộng đồng, thông báo, kiểm duyệt
- Nguồn cấp: GĐ4 bắt đầu bằng truy vấn trực tiếp bài của người đang theo dõi + bài công khai gần đây; đo rồi mới cân nhắc fan-out.
- Thông báo FCM: khi có người thích/bình luận/theo dõi (Functions trigger), **chỉ khi người dùng đã cho phép thông báo** (Android 13+ cần quyền runtime).
- Kiểm duyệt: báo cáo → hàng đợi quản trị; **quy trình, công cụ, người vận hành và thời hạn xử lý chưa quyết** (cần PO). Lọc nội dung tự động: chưa đề xuất.

## 8. App Check
Bật cho Firestore, Storage, Functions từ GĐ3 với **Play Integrity** (nhà cung cấp cho Android; điều kiện/hạn mức chưa xác nhận từ trang đã đọc — trang giá chỉ ghi "no-cost, quota varies"). Chế độ giám sát trước, ép buộc sau. App Check **không thay thế Rules**.

## 9. Xóa tài khoản và dữ liệu
Luồng đề xuất: người dùng xác nhận (kèm nhập lại thông tin xác thực nếu SDK yêu cầu) → callable `deleteAccount` → xóa Firestore theo cây `users/{uid}` + bài đăng, bình luận, like, follow, báo cáo do người đó tạo (theo chính sách) → xóa Storage `users/{uid}/**` và ảnh bài → xóa người dùng Auth. Thời hạn hoàn tất, sao lưu, nhật ký lưu giữ: **cần xác định cùng bộ phận pháp lý**. Không tuyên bố tuân thủ. Dữ liệu trên thiết bị: giữ hoặc xóa theo lựa chọn.

## 10. Môi trường
| Môi trường | Firebase project | Flavor Android | Mục đích |
|---|---|---|---|
| Dev | Riêng | `dev` (`applicationId` có hậu tố) | Phát triển, Emulator |
| Test/Staging | Riêng | `staging` | QA, App Distribution |
| Production | Riêng | `prod` | Phát hành |
Mỗi môi trường một project và một `google-services.json` đặt theo flavor (`android/app/src/<flavor>/`). **Không tạo project trong phạm vi này.** `google-services.json` hiện ở thư mục gốc (ngoài vị trí tiêu chuẩn) chưa rõ thuộc môi trường nào vì **chưa đọc nội dung**; PO xác nhận khi triển khai.

## 11. Dịch vụ không dùng/hoãn
Performance Monitoring hoãn; Realtime Database không dùng; Dynamic Links không đề cập (khác trạng thái); Cloud Messaging chỉ từ GĐ4; A/B Testing chưa cần.

---
*Hết Firebase Architecture V0.1.*
