# User Flow – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Draft, đề xuất AI; chưa Human Approved |
| Quy ước | Screen ID theo `screen-inventory.md`; **[Quyết định]** từ Human, **[Đề xuất AI]** chưa duyệt; hộp đứt nét là điểm phụ thuộc quyết định mở |
| Liên quan | `navigation-map.md`, `screen-specifications.md` |

## F1. Splash và Onboarding (GĐ1)
**FR:** FR-M01-01…07 · **AC:** AC-01…06 · Tài nguyên: `img_logo.png`, 3 video [Quyết định R8]

```mermaid
flowchart TD
  A[Mở ứng dụng] --> B[SCR-01 Splash img_logo.png]
  B --> C{Đã xem onboarding?}
  C -- Rồi --> Z[Kiểm tra phiên dở dang → SCR-05]
  C -- Chưa --> D[SCR-02 Video 1]
  D -- Tiếp tục --> E[SCR-03 Video 2]
  D -- Bỏ qua --> Z
  E -- Tiếp tục --> F[SCR-04 Video 3]
  E -- Bỏ qua --> Z
  F -- Bắt đầu --> Z
  D -. video lỗi .-> D2[Hiển thị nội dung thay thế, vẫn Tiếp tục/Bỏ qua]
```
Ghi chú: không đăng nhập, không xin quyền trong onboarding (quyền xin theo ngữ cảnh, R7). Xem lại onboarding từ Cài đặt: đề xuất (FR-M05-15). Thời lượng Splash và bố cục: [Đề xuất AI].

## F2. Điều hướng chính
Xem `navigation-map.md` mục 2–3.

## F3. Bắt đầu hoạt động: loại hoạt động, Ngoài trời/Trong nhà (GĐ1)
**FR:** FR-M03-01…06, 31, FR-M02-02, 06 · **AC:** AC-07…20

```mermaid
flowchart TD
  H[SCR-05 Trang chủ / nút Chạy] --> T[SCR-06 Chọn Đi bộ / Chạy bộ / Đạp xe]
  T --> M{Ngoài trời hay Trong nhà?}
  M -- Ngoài trời --> P{Có quyền vị trí?}
  P -- Chưa --> X[SCR-32 Giải thích rồi hộp quyền hệ thống]
  X -- Cho phép --> G
  X -- Từ chối --> XD[Hướng dẫn mở cài đặt hoặc dùng Trong nhà]
  P -- Có --> G[SCR-07 Chuẩn bị: trạng thái GPS]
  M -- Trong nhà --> I[SCR-07 Chuẩn bị Trong nhà: không GPS]
  G --> S[Bắt đầu]
  I --> S
  S --> C[SCR-08 Đếm ngược 3-2-1]
  C -- Hủy --> G
  C --> R[SCR-09 hoặc SCR-10 Đang ghi]
```
Ghi chú: thiết bị thiếu GPS/cảm biến → chế độ liên quan bị vô hiệu kèm giải thích (FR-M03-31). Trong nhà có thể cần quyền hoạt động thể chất khi người dùng chọn: xin theo ngữ cảnh. Luyện tập tự do là mặc định GĐ1.

## F4. Ghi nhận: tạm dừng, tiếp tục, kết thúc, hủy (GĐ1)
**FR:** FR-M03-07…16, 27, 28 · **AC:** AC-20…32

```mermaid
stateDiagram-v2
  [*] --> Chuẩn_bị
  Chuẩn_bị --> Đếm_ngược: Bắt đầu
  Đếm_ngược --> Chuẩn_bị: Hủy
  Đếm_ngược --> Đang_ghi
  Đang_ghi --> Tạm_dừng: Tạm dừng
  Tạm_dừng --> Đang_ghi: Tiếp tục
  Đang_ghi --> Tạm_dừng: Auto Pause (nếu người dùng bật)
  Tạm_dừng --> Tóm_tắt: Giữ 2 giây để kết thúc
  Tóm_tắt --> Quá_ngắn: Dưới ngưỡng (đề xuất)
  Quá_ngắn --> Lưu: Vẫn lưu
  Quá_ngắn --> [*]: Bỏ
  Tóm_tắt --> Lưu: Tiếp tục để lưu
  Tóm_tắt --> Xác_nhận_hủy: Hủy bỏ
  Tạm_dừng --> Xác_nhận_hủy: Hủy
  Xác_nhận_hủy --> [*]: Xác nhận
  Xác_nhận_hủy --> Tạm_dừng: Không
  Lưu --> [*]: Đã lưu, riêng tư
```
Ba loại thời gian [Quyết định R8]: **tổng thời gian**, **thời gian vận động**, **thời gian tạm dừng**; tạm dừng không tính vào thời gian vận động. Auto Pause mặc định **tắt** [R7]. Kết thúc cần thao tác có chủ ý (giữ 2 giây, đã có ở UI-05). Ngoài trời: pace (chạy bộ, đi bộ) hoặc tốc độ (đạp xe).

## F5. Mất GPS, mất mạng, nền (GĐ1)
**FR:** FR-M03-20, 21, 22, 25, 29 · **AC:** AC-36…39

```mermaid
flowchart TD
  R[Đang ghi Ngoài trời] --> E{Sự kiện}
  E -- Mất/yếu GPS --> G1[SCR-12 Cảnh báo, thời gian vẫn chạy]
  G1 --> G2[Đánh dấu đoạn thiếu dữ liệu, không nội suy tuyến, không cộng quãng đường]
  G2 -- GPS trở lại --> R
  E -- Mất Internet --> N1[Bản đồ nền có thể trống, tuyến vẫn vẽ]
  N1 --> R
  E -- Tắt màn hình / sang ứng dụng khác --> B1[Ghi tiếp ở nền, có chỉ báo phiên đang ghi]
  B1 --> R
  E -- Thu hồi quyền vị trí --> Q1[Cảnh báo, giữ dữ liệu đã ghi]
  Q1 --> Q2[Lưu hoặc Bỏ]
  E -. hệ điều hành hạn chế nền .-> L1[Cảnh báo và hướng dẫn]
```
Phụ thuộc mở: ngưỡng điểm GPS nhiễu (BR-GM-03), giới hạn nền (OD-12).

## F6. Khôi phục hoạt động dở dang (GĐ1)
**FR:** FR-M03-23, FR-M06-09 · **AC:** AC-41, 42

```mermaid
flowchart TD
  A[Ứng dụng bị dừng bất thường khi đang ghi] --> B[Mở lại ứng dụng]
  B --> C[SCR-18 Có hoạt động chưa hoàn tất]
  C -- Tiếp tục --> D[Quay lại đang ghi]
  C -- Lưu --> E[SCR-14 Lưu phần hợp lệ]
  C -- Bỏ --> F[Xóa phiên dở dang → SCR-05]
  C -. dữ liệu hỏng một phần .-> G[Lưu phần hợp lệ và báo rõ phần mất]
```
Trong giới hạn hệ điều hành [Quyết định R7].

## F7. Lưu, chỉnh sửa, xóa hoạt động (GĐ1)
**FR:** FR-M03-16…18, 24, 32, FR-M04-08…11 · **AC:** AC-30…32, 47…49

```mermaid
flowchart TD
  S[SCR-13 Tóm tắt] --> V[SCR-14 Lưu: tên, cảm nhận, ghi chú, ảnh, riêng tư]
  V -- Lưu --> OK{Hợp lệ và lưu được?}
  OK -- Có --> HIS[SCR-19 Lịch sử]
  OK -- Dữ liệu sai --> VE[Báo lỗi tại trường, giữ nội dung]
  OK -- Lỗi lưu --> ER[SCR-17 Lỗi, thử lại, không mất dữ liệu]
  HIS --> DET[SCR-23 Chi tiết]
  DET -- Sửa --> ED[SCR-24 Sửa tên/ghi chú] --> DET
  DET -- Xóa --> DC[SCR-25 Xác nhận, nêu hệ quả] -- Xóa --> HIS
  DC -- Hủy --> DET
```
Sau xóa: cập nhật thống kê, mục tiêu, Streak (GĐ2), bài đăng (GĐ4) [R7]. Xóa vĩnh viễn: [Đề xuất AI]. Mặc định riêng tư.

## F8. Lịch sử (GĐ1)
**FR:** FR-M04-01…07, 13 · **AC:** AC-43…46, 50, 51

```mermaid
flowchart TD
  H[SCR-19 Lịch sử theo tháng] -->|Chưa có dữ liệu| E[SCR-20 Trạng thái trống → Bắt đầu chạy]
  H -->|Chọn tháng| M[SCR-22 Chọn tháng]
  H -->|Bộ lọc| F["SCR-21 Lọc: loại hoạt động, thời gian (đề xuất)"]
  F --> H
  M --> H
  H -->|Chọn thẻ| D[SCR-23 Chi tiết]
  H -. đang tải/lỗi .-> L[Loading / Lỗi + Thử lại]
```

## F9. Cài đặt và thông tin cá nhân (GĐ1)
**FR:** FR-M05-01…15 · **AC:** AC-52…60

```mermaid
flowchart TD
  S[SCR-26 Cài đặt] --> U[SCR-27 Đơn vị]
  S --> L[SCR-28 Ngôn ngữ]
  S --> T[SCR-29 Giao diện: Light / Dark / System]
  S --> P[SCR-30 Quyền truy cập]
  S --> I[SCR-31 Thông tin cá nhân]
  S --> W["SCR-33 Xóa dữ liệu trên thiết bị (đề xuất)"]
  I --> V{Hợp lệ?}
  V -- Có --> OK[Lưu cục bộ, không cần đăng nhập]
  V -- Không --> ER[Báo lỗi, không lưu]
  OK -. thiếu cân nặng/chiều cao .-> CAL[Calo hiển thị '--' và nhắc bổ sung ở SCR-13/23]
```

## F10. Quyền truy cập theo ngữ cảnh (GĐ1)
**FR:** FR-M02-01…09 · **AC:** AC-07…13 · [Quyết định R7]

```mermaid
flowchart TD
  A[Chức năng cần quyền] --> B[SCR-32 Giải thích lý do]
  B --> C[Hộp quyền hệ thống]
  C -- Cho phép --> D[Tiếp tục chức năng]
  C -- Từ chối --> E[Chức năng liên quan hạn chế + hướng dẫn, phần khác vẫn dùng]
  E --> F[SCR-30 Mở cài đặt hệ thống]
  D -. thu hồi sau .-> G[Cảnh báo, không mất dữ liệu]
```
Vị trí khi bắt đầu Ngoài trời; hoạt động thể chất khi Trong nhà dùng cảm biến hoặc đếm bước (GĐ2); thông báo khi có phiên ghi hoặc nhắc nhở. Không xin tất cả quyền cùng lúc.

## Luồng tổng thể GĐ2–5 (mức tổng thể, chưa chi tiết)

### F11. Fitness & Health (GĐ2)
```mermaid
flowchart LR
  H[Home đầy đủ] --> ST[Bước / Quãng đường / Thời gian ngày]
  H --> PG[Tiến độ tuần-tháng-năm] --> REC[Kỷ lục]
  PG --> GOAL[Mục tiêu tuần] --> RM[Nhắc nhở]
  GOAL --> STK[Streak]
  S[Cài đặt] --> DS[Nguồn dữ liệu / nền tảng sức khỏe]
  S --> WT[Theo dõi cân nặng]
  WT -. cùng nguồn .- PI[Thông tin cá nhân GĐ1]
```
### F12. Account (GĐ3)
```mermaid
flowchart LR
  P[Hồ sơ] --> L[Đăng nhập Google hoặc Để sau]
  L --> M["Hợp nhất dữ liệu cục bộ (quy tắc mở)"]
  M --> BK[Sao lưu & đồng bộ]
  P --> DA[Xóa tài khoản]
```
### F13. Community (GĐ4)
```mermaid
flowchart LR
  F[Cộng đồng Khám phá / Đang theo dõi] --> PR[Hồ sơ công khai tối thiểu]
  H[Lịch sử / Chi tiết] --> SEL[Chọn hoạt động] --> SH[Chia sẻ: ẩn điểm đầu/cuối, bản đồ, đối tượng xem] --> F
  F --> RP[Báo cáo / Chặn]
  RP --> AD[Công cụ quản trị]
```
### F14. Premium (GĐ5)
```mermaid
flowchart LR
  N[Người dùng mới] --> TR[1 tháng Premium] -->|Hết hạn không đăng ký| FR[Free có quảng cáo]
  FR --> PM[Gói Premium: tháng / năm]
  PM --> ST[Quản lý / khôi phục gói]
  PM --> ADV[Phân tích nâng cao] 
  PM --> GPX[Xuất GPX]
```

---
*Hết User Flow V0.1.*
