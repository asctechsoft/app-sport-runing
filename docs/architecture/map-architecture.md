# Map Architecture

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Proposed (ADR-010) |
| Nguồn giá/điều khoản | Trang chính thức đã đọc 2026-12-11 (xem mục 2). Điều không đọc được ghi "chưa xác nhận" |

## 1. Nguyên tắc
1. **Tách hai đường:** ghi GPS (dịch vụ → SQLite) không phụ thuộc nền bản đồ. Bản đồ chỉ **đọc** điểm đã lưu hoặc luồng của phiên để vẽ polyline.
2. Mất Internet hoặc mất nền bản đồ **không** dừng ghi; UI vẫn hiển thị số liệu và polyline trên nền trống.
3. Dùng giao diện `MapView` trung tính (vẽ polyline, marker, camera, kiểu bản đồ, vùng chạm) để **đổi nhà cung cấp mà không đổi nghiệp vụ**.
4. Chức năng liên quan bản đồ bị ẩn nếu chưa triển khai (R9).

## 2. So sánh nhà cung cấp
| Tiêu chí | **Google Maps** (`google_maps_flutter` 2.20.1, BSD-3, flutter.dev) | **Mapbox** (`mapbox_maps_flutter` 3.37.0) | **MapLibre** (`maplibre_gl` 0.28.1, `maplibre` 0.4.1; BSD-3) + nguồn tile | `flutter_map` 8.4.0 + tile |
|---|---|---|---|---|
| Chi phí SDK di động | Trang giá: SKU "Maps SDK" (Essentials) **không giới hạn miễn phí**; SKU "Dynamic Maps" (web/dịch vụ khác) tính 10.000 lượt miễn phí/tháng rồi $7,00/1.000. **Chưa xác nhận SKU nào áp cho plugin Flutter trên Android** (cần đọc tài liệu cuối cùng trước khi chốt) | Miễn phí đến 25.000 MAU, sau đó $4,00/1.000 MAU (25.001–125.000), $3,20, $2,40; trên 1,25 triệu liên hệ bán hàng | SDK miễn phí; chi phí tile do nhà cung cấp tile | SDK miễn phí; chi phí tile |
| Giấy phép | Điều khoản Google Maps Platform (cần khóa API, thanh toán bật) | Điều khoản Mapbox | MapLibre Native: **BSD 2-Clause** (github maplibre-native) | BSD-3 |
| Polyline | Có, tốt | Có | Có | Có |
| Ngoại tuyến | **Chưa xác nhận** (trang điều khoản không đọc được) | Chưa xác nhận | Có thể nếu nguồn tile cho phép lưu; tự lưu PMTiles | Phụ thuộc nguồn tile; `flutter_map_tile_caching` là **GPL-3.0** → không dùng |
| Hiệu năng/độ ổn định Flutter | Ổn định, plugin chính thức; nhiều người dùng (1,3 triệu tải) | Plugin chính thức Mapbox; gắn tài khoản | `maplibre_gl` 0.28 (trước 1.0), `maplibre` 0.4 mới: **rủi ro ổn định** | Thuần Dart, nhẹ, tùy biến |
| Mở rộng toàn cầu | Tốt, dữ liệu rộng, 9 ngôn ngữ nhãn | Tốt | Phụ thuộc nhà cung cấp tile | Phụ thuộc tile |
| Rủi ro chính | Chi phí bất ngờ nếu SKU khác dự kiến; khóa nhà cung cấp | Chi phí tăng theo MAU | Thêm một nhà cung cấp tile cần mua/tự lưu | Như MapLibre |

**Nguồn tile cho MapLibre/flutter_map:**
| Nguồn | Điều đã xác nhận | Kết luận |
|---|---|---|
| OSM `tile.openstreetmap.org` | Chỉ nỗ lực tốt nhất, không SLA; phải tự đặt User-Agent và ghi nguồn; lưu đệm tối thiểu 7 ngày; **cấm dùng ngoại tuyến và tải hàng loạt/tải trước**; có thể thu hồi quyền truy cập thương mại | **Không dùng cho sản phẩm** |
| MapTiler Cloud | Gói Free: 5.000 phiên/tháng, 100.000 yêu cầu API; mô tả "thử nghiệm, PoC, cá nhân, phi thương mại"; vượt mức thì dịch vụ tạm dừng; Flex $30/tháng | Phi thương mại ở gói Free → cần gói trả phí khi phát hành |
| Stadia Maps | Free 200.000 credit/tháng nhưng **không được dùng thương mại**; Starter $20/tháng, 1 triệu credit, được dùng thương mại; lưu tạm thời được ở mọi gói, lưu bền cần gói Standard trở lên | Cần gói trả phí |
| Protomaps (PMTiles, tự lưu) | Định dạng PMTiles qua HTTP Range; dự án BSD và ODbL; bản đồ nền cần ghi nguồn OpenStreetMap; toàn hành tinh ~120 GB; lưu trên kho tương thích S3, tính phí theo số GET | Rẻ khi lớn nhưng **tự vận hành** |

## 3. Đề xuất [Proposed]
- **GĐ1: Google Maps** sau `MapView`, **không có tải bản đồ ngoại tuyến**. Lý do: không giới hạn lượt ở SKU SDK di động theo bảng giá, plugin chính thức, polyline tốt, rủi ro kỹ thuật thấp nhất. Điều kiện: PO chấp nhận (D-A1); xác minh SKU và điều khoản caching/ngoại tuyến **trước khi** phát hành; bật cảnh báo ngân sách.
- **Phương án dự phòng:** MapLibre + nguồn tile trả phí (Stadia/MapTiler) hoặc Protomaps tự lưu, nếu Google đổi giá/điều khoản hoặc cần ngoại tuyến thật.
- **Không dùng:** Mapbox (chi phí theo MAU không có lợi thế), OSM tile công cộng, `flutter_map_tile_caching` (GPL-3.0).
- **Ngoại tuyến:** GĐ1 chỉ ngoại tuyến cho **ghi và xem số liệu/polyline**. Bản đồ nền ngoại tuyến là tính năng riêng, quyết khi chọn nhà cung cấp tile cho phép.

## 4. Hành vi khi nền bản đồ không có
Hiển thị polyline trên nền đơn sắc (màu theo theme) và nhãn "Bản đồ không khả dụng". Vị trí hiện tại vẫn cập nhật nếu có GPS. Ảnh chụp tuyến (chia sẻ) dùng bản vẽ độc lập nếu cần; **chức năng ảnh chụp bản đồ chưa thiết kế chi tiết**.

## 5. Hiệu năng
Vẽ polyline từ điểm đã **đơn giản hóa** (Douglas–Peucker, dung sai theo mức thu phóng) khi hoạt động dài; dữ liệu đầy đủ giữ cho phân tích/GPX. Giới hạn số đối tượng đồ họa; chưa đo (spike S-09: hoạt động 5 giờ, 20.000 điểm).

## 6. Bảo mật khóa API
Khóa Maps nằm trong cấu hình theo flavor, **hạn chế theo tên gói và chữ ký SHA-1** ở Cloud Console; không đưa vào Git công khai (xem `security-privacy.md` mục 7).

---
*Hết Map Architecture V0.1.*
