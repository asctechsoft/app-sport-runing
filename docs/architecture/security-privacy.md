# Security & Privacy Architecture

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Proposed (ADR-014, 015, 018) |
| Lưu ý pháp lý | Tài liệu này **không** tuyên bố tuân thủ bất kỳ luật hay chính sách nào. Mục 9 liệt kê điều **cần xác minh** với chuyên gia pháp lý |

## 1. Phân loại dữ liệu
| Loại | Ví dụ | Mức | Vị trí |
|---|---|---|---|
| Vị trí | Điểm GPS, tuyến, điểm bắt đầu/kết thúc | **Rất nhạy cảm** (có thể lộ nhà, nơi làm việc, thói quen) | SQLite; tệp nén trên Storage (GĐ3) |
| Sức khỏe | Cân nặng, chiều cao, năm sinh, giới tính, bước chân, calories, nhịp tim (nếu có) | **Nhạy cảm** | SQLite; Firestore khi đăng nhập |
| Tài khoản | Email, tên, UID, token | Cá nhân | Firebase Auth/Firestore |
| Cộng đồng | Bài, bình luận, ảnh, quan hệ theo dõi | Tùy chế độ hiển thị | Firestore/Storage |
| Thanh toán | Biên nhận Play, trạng thái đăng ký | Tài chính (rút gọn) | Máy chủ; `entitlements` |
| Chẩn đoán | Crash log, sự kiện analytics | Phải **không chứa** các loại trên | Crashlytics/Analytics |

## 2. Dữ liệu trên thiết bị
- SQLite trong thư mục riêng của ứng dụng (cách ly hệ điều hành Android); **mã hóa DB (SQLCipher)**: chưa đề xuất ở GĐ1 (thêm phức tạp, khóa vẫn trên cùng thiết bị); **sao lưu tự động của Android** (Auto Backup) có thể đưa DB lên đám mây của Google → **[Proposed]**: quyết định tường minh `allowBackup`/quy tắc sao lưu (loại trừ DB tuyến hoặc cho phép có chủ đích); cần xác minh hành vi.
- `flutter_secure_storage` chỉ nếu thực sự có bí mật cục bộ; hiện **không có** bí mật cần lưu (token do SDK Firebase quản lý).
- Ảnh hoạt động lưu trong bộ nhớ riêng của ứng dụng; xuất/chia sẻ ra ngoài chỉ khi người dùng chọn.
- Chặn ảnh chụp màn hình: không cần.

## 3. Quyền truy cập và chia sẻ
Hoạt động **riêng tư mặc định**. Chia sẻ là hành động chủ động (GĐ4): chọn hiển thị; tùy chọn **ẩn đoạn đầu/cuối tuyến** (vùng riêng tư quanh nhà) **[Proposed]**, tránh lộ địa chỉ. Không có chia sẻ tự động.

## 4. Security Rules và App Check
Theo `firebase-architecture.md` mục 4, 5, 8. Quy tắc cốt lõi: mặc định từ chối; chủ sở hữu theo `uid`; `entitlements` chỉ máy chủ ghi.

## 5. Analytics và đồng ý
- **Sự kiện danh sách trắng cố định** (ví dụ: bắt đầu/kết thúc phiên theo loại, màn hình xem, lỗi đã phân loại), **không tham số tự do chứa văn bản người dùng**.
- **Cấm:** tọa độ, tuyến, giá trị cân nặng/chiều cao/sức khỏe chính xác, email, tên, nội dung bài đăng.
- Thu thập chỉ **sau khi người dùng đồng ý** (màn hình đồng ý, mặc định chưa đồng ý ở khu vực cần); có thể tắt trong Cài đặt; khi từ chối thì tắt thu thập Analytics và (tùy quyết định) Crashlytics. **Mô hình đồng ý chi tiết do pháp lý xác nhận** (D-A10).
- Số liệu sử dụng nên tổng hợp (ví dụ khoảng quãng đường thay vì giá trị).

## 6. Nhật ký và báo lỗi
`AppLogger` lọc trước khi ghi: loại tọa độ (mẫu số thực kiểu vĩ/kinh độ), email, token, giá trị sức khỏe; bản release **không in** nội dung dữ liệu hoạt động. Crashlytics chỉ nhận loại lỗi, ngăn xếp, mã phiên bản; không gửi khóa tùy chỉnh chứa dữ liệu người dùng. Cần kiểm thử tự động: quét nhật ký tìm mẫu tọa độ.

## 7. Bí mật và cấu hình môi trường (liên quan `google-services.json`)
**Hiện trạng đã kiểm tra (chỉ tồn tại/kích thước):** tệp `google-services.json` (2.515 byte) ở thư mục gốc; **chưa có `.gitignore`**; tệp ở trạng thái chưa theo dõi và **không bị Git bỏ qua**, nên có nguy cơ bị `git add .` đưa vào lịch sử. Không có nội dung nào được đọc, sửa, in hay công khai.
**Cập nhật R10:** `.gitignore` đã được PO yêu cầu và được tạo ở thư mục gốc (xem mục 7A). Mô hình nhiều project/flavor vẫn là đề xuất.
**Đề xuất ban đầu (mục 1 đã thực hiện; các mục còn lại chưa):**
1. Tạo `.gitignore` trước commit mã nguồn đầu tiên với các mẫu: `google-services.json`, `**/google-services.json`, `GoogleService-Info.plist`, `*.jks`, `*.keystore`, `key.properties`, `local.properties`, `.env*`, tệp khóa API.
2. Chuyển tệp vào `android/app/src/<flavor>/google-services.json` theo từng môi trường (xem `firebase-architecture.md` mục 10); dùng `google-services.json.example` (**giá trị giả**) trong Git để mô tả cấu trúc.
3. CI cấp tệp thật từ kho bí mật của CI (biến môi trường mã hóa/secret file), không có trong repo.
4. Khóa Maps, khóa ký phát hành: ngoài Git; khóa API hạn chế theo tên gói và SHA-1.
5. Nếu tệp đã từng bị commit: xoay khóa và làm sạch lịch sử (hiện chưa có commit chứa tệp: lịch sử chỉ có hai commit tài liệu — **cần kiểm tra lại** nếu PO đã đẩy nhánh khác).
6. Ghi chú: coi tệp cấu hình Firebase là **cấu hình riêng của dự án**, không phải thứ để công khai; việc nó chứa khóa "có thể công khai hay không" phụ thuộc cấu hình, **không kết luận khi chưa đọc**.

## 8. Quyền riêng tư theo thiết kế
- Giảm thu thập: thông tin cá nhân chỉ trường cần để tính chỉ số, **bỏ qua được** (R9).
- Quyền người dùng: xuất dữ liệu (GPX GĐ5; xuất dữ liệu cá nhân đầy đủ: **chưa có yêu cầu**), xóa hoạt động, xóa tài khoản.
- Lưu giữ: dữ liệu giữ đến khi người dùng xóa; sao lưu của Firebase và nhật ký: thời hạn **chưa xác định**.
- Trẻ em: chưa quyết độ tuổi tối thiểu.
- Truy cập nội bộ (nhân viên): chỉ quản trị qua Admin SDK, ghi vết; chưa thiết kế chi tiết.

## 9. Điều pháp lý cần xác minh (không tuyên bố tuân thủ)
| Mục | Cần xác minh |
|---|---|
| Luật bảo vệ dữ liệu cá nhân tại thị trường mục tiêu (ví dụ Việt Nam và các quốc gia của 9 ngôn ngữ) | Cơ sở xử lý, đồng ý, quyền chủ thể, chuyển dữ liệu ra nước ngoài (máy chủ Firebase) |
| GDPR/UK, CCPA hoặc tương đương nếu có người dùng ở đó | Áp dụng hay không; cơ chế đồng ý |
| Dữ liệu sức khỏe/vị trí là loại nhạy cảm | Yêu cầu đồng ý rõ ràng, đánh giá tác động |
| Chính sách Google Play: Data safety, khai báo dịch vụ foreground, quyền vị trí, Health Connect, xóa tài khoản trong ứng dụng và trên web | Điều khoản hiện hành khi nộp hồ sơ |
| Quảng cáo (AdMob) và đồng ý (UMP) | Theo khu vực |
| Thanh toán/thuế bán hàng số | Ngoài phạm vi kiến trúc |
| Điều khoản và chính sách quyền riêng tư của ứng dụng | Cần soạn và duyệt |

## 10. Mối đe dọa chính và biện pháp
| Rủi ro | Biện pháp |
|---|---|
| Lộ địa chỉ qua tuyến công khai | Mặc định riêng tư; vùng ẩn đầu/cuối; cảnh báo khi chia sẻ |
| Client giả mạo Premium | Entitlement do Function ghi; Rules cấm client ghi |
| Lạm dụng Firestore/Storage (script) | App Check + Rules + hạn mức/báo động ngân sách |
| Spam cộng đồng | Xác minh email, giới hạn tạo, báo cáo, (rate limit qua Functions) |
| Rò rỉ qua nhật ký/analytics | Lọc + quét tự động + danh sách sự kiện trắng |
| Lộ khóa/`google-services.json` | Mục 7 |
| Sao lưu hệ điều hành đưa dữ liệu lên đám mây | Quyết định tường minh về Auto Backup |
| Chi phí đột biến (tấn công/lỗi) | Ngân sách và cảnh báo ở Google Cloud; hạn chế truy vấn |

---
*Hết Security & Privacy V0.1.*

## 7A. Cấu hình Firebase client và bí mật máy chủ (R10)
- **Cấu hình client Firebase** (`google-services.json`): định danh dự án cho ứng dụng; theo chính sách dự án hiện tại **không đưa vào Git**. **Ẩn tệp này không phải cơ chế bảo mật cơ sở dữ liệu**: dữ liệu được bảo vệ bởi Security Rules, App Check và Auth.
- **Khóa tài khoản dịch vụ (service account), private key, keystore ký ứng dụng, `key.properties`, `.env`**: **bí mật thật**, tuyệt đối không vào Git, không vào ứng dụng, xoay khóa nếu lộ.
- Ảnh/video thiết kế (≈ 52 MB): đề xuất ở `docs/specs/spec-index.md` mục 9 (Git LFS hoặc giữ nguyên); **không tự di chuyển hoặc xóa**.
