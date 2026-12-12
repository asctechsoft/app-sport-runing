# Cost Estimation

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – ước tính theo giả định; **không phải cam kết, không phải báo giá** |
| Ngày lấy giá | 2026-12-11 |
| Nguồn giá | firebase.google.com/pricing; firebase.google.com/docs/firestore/pricing; cloud.google.com/firestore/pricing; developers.google.com/maps/billing-and-pricing/pricing; mapbox.com/pricing; maptiler.com/cloud/pricing; stadiamaps.com/pricing |
| Giới hạn độ tin cậy | Xem mục 2: có đơn giá **không gắn được với vị trí cụ thể** hoặc **không đọc được**. Không dùng tài liệu này để hứa "miễn phí" |
| Tiền tệ | USD |

## 1. Giả định (mỗi kịch bản dùng cùng giả định, chỉ đổi số người dùng)
| Giả định | Cơ sở (cơ bản) | Ghi chú |
|---|---|---|
| Người dùng hoạt động tháng (MAU) | **100 / 1.000 / 10.000** | Theo yêu cầu |
| DAU/MAU | **30%** | **Giả định**, không có dữ liệu thị trường. Ứng dụng thể thao thường thấp hơn hoặc xấp xỉ; cần đo |
| Hoạt động/người/tháng | **12** (≈ 3/tuần); 70% Ngoài trời | Giả định |
| Tuyến nén | **50 KB**/hoạt động Ngoài trời | Giả định, cần đo (S-02) |
| Ghi Firestore/hoạt động | **2,2** + 4 ghi hồ sơ/người/tháng | Tạo + sửa nhỏ |
| Đọc Firestore/DAU/ngày | **12** (GĐ3); **+90** (GĐ4: nguồn cấp, bình luận, thích) | Giả định |
| Chia sẻ cộng đồng | **15%** hoạt động được đăng; mỗi bài **7 ghi** (bài, thích, bình luận, bộ đếm); 50% có ảnh **300 KB** | Giả định |
| Xem ảnh | **20 ảnh/DAU/ngày** | Giả định; không có nén/thumbnail ở cơ sở |
| Tích lũy lưu trữ | **12 tháng** | Thể hiện ở mức cao nhất của năm đầu |
| Kịch bản "cao" | Gấp đôi hoạt động và lượt xem | Độ nhạy |
| Kịch bản "thumbnail" | Ảnh hiển thị **60 KB** (có bản thu nhỏ) | Độ nhạy; cần tính năng tạo thumbnail (Functions hoặc nén ở thiết bị) |

## 2. Đơn giá đã đọc và phần chưa xác nhận
| Dịch vụ | Đã đọc | Chưa xác nhận |
|---|---|---|
| **Firestore** (trang `cloud.google.com/firestore/pricing`) | Hạn mức miễn phí: 50.000 đọc/ngày, 20.000 ghi/ngày, 20.000 xóa/ngày, 1 GiB lưu trữ, 10 GiB truyền ra/tháng. Bảng giá: đọc **$0,03**, ghi **$0,09**, xóa **$0,01** mỗi 100.000 tài liệu (cột mặc định). Lưu trữ **$0,000205479**/GiB (đơn vị thời gian không ghi) | Bảng **không nêu vị trí** áp dụng (nam5, châu Á, châu Âu đều có trong danh sách). Dùng các số trên cho mọi kịch bản như **giả định chung**. Đơn giá lưu trữ không quy đổi được sang GiB-tháng nên **không tính tiền lưu trữ Firestore** (khối lượng nhỏ: vài GiB sau 1 năm ở 10.000 người dùng) |
| **Cloud Storage** (trang giá Firebase) | Bucket `appspot` mặc định: 5 GB miễn phí rồi **$0,026**/GB; tải xuống 1 GB/ngày miễn phí rồi **$0,12**/GB. Bucket `*.firebasestorage.app`: 5 GB-tháng, 100 GB/tháng tải xuống, 5.000 tải lên, 50.000 tải xuống miễn phí (chỉ `us-central1`, `us-west1`, `us-east1`) | Giá vượt hạn mức của bucket `*.firebasestorage.app`; trang `cloud.google.com/storage/pricing` không đọc được. Tính theo bucket mặc định (**thận trọng**) |
| **Cloud Functions** | 2 triệu lượt gọi/tháng miễn phí, sau đó $0,40/triệu; 400.000 GB-giây và 200.000 CPU-giây miễn phí | Số liệu từ trang Firebase; trang cloud.google.com chưa xác nhận |
| **Authentication** | Miễn phí đến 50.000 MAU (Identity Platform); xác thực điện thoại tính theo SMS | Đơn giá SMS (không dùng) |
| **FCM, Crashlytics, Analytics, App Check, App Distribution, Performance Monitoring** | Ghi "no-cost" (App Check: hạn mức thay đổi) | Hạn mức chi tiết App Check |
| **Remote Config** | Miễn phí đến 100.000 lượt tải/ngày; trả phí từ 2026-09-01 ($0,000006/yêu cầu cho 100.001–10 triệu/ngày) | — |
| **Gói Spark/Blaze** | Spark không cần phương thức thanh toán; Functions và Storage ghi "Not applicable" ở Spark (suy ra cần Blaze; **chưa có câu chữ trực tiếp**) | Cơ chế chặn chi phí ở Spark |
| **Google Maps** (SDK di động) | SKU "Maps SDK" (Essentials): **không giới hạn** miễn phí | SKU áp cho plugin Flutter trên Android, điều khoản caching/ngoại tuyến |
| **Mapbox** | Miễn phí đến 25.000 MAU rồi $4,00/1.000 MAU | Điều khoản ngoại tuyến |
| **MapTiler/Stadia** | Xem `map-architecture.md` | Chỉ dùng nếu đổi nhà cung cấp |
| **Google Play Billing/AdMob** | Không phát sinh chi phí hạ tầng của dự án; **phí dịch vụ/hoa hồng Play: chưa xác minh** | Hoa hồng, phí tài khoản nhà phát triển |

## 3. Kết quả ước tính (Firebase, mỗi tháng, USD)
Công thức: đọc/ghi tính theo **hạn mức theo ngày** (trừ 50.000 đọc, 20.000 ghi mỗi ngày rồi nhân 30). Chi phí = Firestore + Storage (lưu trữ tháng 12 + tải ảnh) + Functions.
| Kịch bản | Đọc/ngày GĐ4 | Ghi/ngày GĐ4 | Firestore | Storage lưu trữ (tháng 12) | Tải ảnh xuống | Functions | **Tổng GĐ4 (cơ bản)** | **Tổng, ảnh có thumbnail** | **Tổng, kịch bản cao** |
|---|---|---|---|---|---|---|---|---|---|
| 100 MAU | ≈ 3.100 | ≈ 140 | $0 | $0 (≈ 0,8 GB) | $0 | $0 | **≈ $0** | ≈ $0 | ≈ $0 |
| 1.000 MAU | ≈ 30.600 | ≈ 1.400 | $0 | $0,09 (≈ 8 GB) | $2,88 (≈ 1,8 GB/ngày) | $0 | **≈ $3** | ≈ $0,02 | ≈ $10 |
| 10.000 MAU | ≈ 306.000 | ≈ 14.300 | $2,30 (≈ 7,7 triệu đọc vượt mức/tháng) | $2,02 (≈ 83 GB) | $61 (≈ 18 GB/ngày) | $0 (≈ 57.000 lượt) | **≈ $65** | **≈ $13** | **≈ $135** |
Chi phí **chỉ GĐ3** (đồng bộ riêng, chưa cộng đồng): ≈ $0 ở 100 và 1.000 MAU; ≈ **$1** ở 10.000 MAU (chủ yếu lưu trữ tuyến).

**Điều rút ra (dựa trên giả định):**
1. Firestore và Functions **không phải chi phí chính** ở 10.000 MAU; mức miễn phí theo ngày gần như bao trùm GĐ3.
2. **Tải ảnh cộng đồng là chi phí lớn nhất** (≈ 94% ở kịch bản cơ bản 10.000 MAU) nếu không có thumbnail/nén; có thumbnail giảm xuống còn ≈ $13. → **Nén và thumbnail ảnh nằm trong thiết kế** GĐ4 (ADR-013).
3. Cần **gói Blaze** (có phương thức thanh toán) ngay khi dùng Storage/Functions (GĐ3–4) dù chi phí thực tế gần 0: đặt **ngân sách và cảnh báo** trước khi bật.
4. Nếu dùng bucket `*.firebasestorage.app` (100 GB/tháng tải xuống miễn phí) chi phí tải ảnh ở 10.000 MAU cơ bản sẽ nhỏ hơn đáng kể, **nhưng chỉ áp ở 3 vùng của Mỹ**; ảnh hưởng độ trễ cho người dùng ngoài Mỹ và vị trí dữ liệu. Chưa xác nhận giá vượt mức.
5. Độ nhạy lớn nhất là DAU/MAU, số ảnh xem, kích thước ảnh. Dự báo thực tế chỉ có sau khi đo.

## 4. Chi phí khác (không thuộc Firebase)
| Hạng mục | Ước tính | Trạng thái |
|---|---|---|
| Bản đồ (Google Maps SDK di động) | $0 nếu SKU như bảng giá (chưa xác nhận) | Xác minh trước phát hành |
| Bản đồ phương án dự phòng | MapTiler Flex $30/tháng hoặc Stadia Starter $20/tháng (giá niêm yết đã đọc) | Chỉ nếu đổi nhà cung cấp |
| Phân phối thử | App Distribution no-cost | — |
| Giám sát | Crashlytics, Analytics no-cost | — |
| Công cụ quản trị/kiểm duyệt (nhân sự) | **Chưa ước tính** | Phụ thuộc quy trình (D-A) |
| Phí cửa hàng, hoa hồng, thuế | **Chưa xác minh** | Ngoài phạm vi kiến trúc |
| Tên miền/trang chính sách quyền riêng tư | **Chưa ước tính** | — |
| Thiết bị thử nghiệm thật (S-01) | **Chưa ước tính** | PO quyết ngân sách |

## 5. Biện pháp kiểm soát chi phí
Ngân sách và cảnh báo tại Google Cloud; Rules ngăn truy vấn rộng; phân trang cỡ 20; không dùng `offset`; thumbnail và nén ảnh; giới hạn kích thước tải lên; chỉ đồng bộ hoạt động đã hoàn tất; không ghi từng điểm GPS; Remote Config tắt tính năng tốn kém khi cần; theo dõi theo ngày trong tháng đầu sau phát hành.

## 6. Việc cần làm trước khi tin vào các con số
Đo DAU/MAU, số hoạt động, kích thước tuyến thật; xác nhận vị trí và đơn giá Firestore/Storage trên bảng giá Google Cloud đúng vị trí; xác nhận SKU Google Maps; lặp lại tính toán.

---
*Hết Cost Estimation V0.1.*
