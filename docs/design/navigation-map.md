# Navigation Map – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Draft, đề xuất AI; chưa Human Approved |
| Liên quan | `screen-inventory.md` (Screen ID), `user-flow.md` |

## 1. Cấu trúc điều hướng theo giai đoạn

| GĐ | Thanh điều hướng chính | Ghi chú |
|---|---|---|
| 1 | **Trang chủ, Chạy, Lịch sử, Cài đặt** (4 mục) [R5, R6] | Nút Chạy nhấn mạnh như ảnh hiện tại |
| 2 | Trang chủ, **Tiến độ**, Chạy, Lịch sử, Hồ sơ/Cài đặt | Ảnh hiện tại dùng 5 mục này (nhãn cuối là 'Hồ sơ') |
| 3 | Như GĐ2; **Cài đặt** tách khỏi **Hồ sơ/Tài khoản** | U-22 |
| 4 | Thêm **Cộng đồng** (vị trí tab hoặc từ Trang chủ: chưa có ảnh) | Gap |
| 5–6 | Premium, Góp ý, Trợ giúp từ Cài đặt/Hồ sơ | |

**[Đề xuất AI]:** ở GĐ1 giữ thứ tự Trang chủ, Chạy, Lịch sử, Cài đặt; mục Chạy nổi bật kiểu nút tròn; khi lên 5 mục ở GĐ2 nút Chạy ở giữa như ảnh. Vị trí chính xác chờ thiết kế (Gap G-02).

## 2. Sơ đồ điều hướng GĐ1

```mermaid
flowchart TD
  SPL[SCR-01 Splash] --> FIRST{Lần đầu?}
  FIRST -- Có --> ONB[SCR-02..04 Onboarding]
  FIRST -- Không --> REC{Có phiên dở dang?}
  ONB --> REC
  REC -- Có --> RCV[SCR-18 Khôi phục]
  REC -- Không --> HOME
  RCV --> HOME
  subgraph TABS[Thanh điều hướng GĐ1]
    HOME[SCR-05 Trang chủ]
    RUN[SCR-06 Chọn hoạt động]
    HIS[SCR-19 Lịch sử]
    SET[SCR-26 Cài đặt]
  end
  HOME <--> RUN
  HOME <--> HIS
  HOME <--> SET
  RUN --> PREP[SCR-07 Chuẩn bị]
  PREP --> CD[SCR-08 Đếm ngược]
  CD --> REC1[SCR-09 / SCR-10 Đang ghi]
  REC1 --> PAUSE[SCR-11 Tạm dừng]
  PAUSE --> REC1
  PAUSE --> SUM[SCR-13 Tóm tắt]
  SUM --> SAVE[SCR-14 Lưu]
  SAVE --> HIS
  HIS --> DET[SCR-23 Chi tiết]
  DET --> EDIT[SCR-24 Sửa]
  DET --> DEL[SCR-25 Xóa]
  HIS --> FLT[SCR-21 Lọc]
  SET --> UNIT[SCR-27 Đơn vị]
  SET --> LANG[SCR-28 Ngôn ngữ]
  SET --> THEME[SCR-29 Giao diện]
  SET --> PERM[SCR-30 Quyền]
  SET --> PI[SCR-31 Thông tin cá nhân]
  SET --> WIPE[SCR-33 Xóa dữ liệu]
```

## 3. Bảng điều hướng chi tiết GĐ1

| Từ | Thao tác | Tới | Điều kiện | Quay lại |
|---|---|---|---|---|
| SCR-01 | Tự động | SCR-02 hoặc SCR-18/05 | Lần đầu → Onboarding; có phiên dở dang → Khôi phục | Không (không quay lại Splash) |
| SCR-02/03 | Tiếp tục | trang kế | — | Trang trước (cử chỉ vuốt) |
| SCR-02/03 | Bỏ qua | SCR-05 | — | Không |
| SCR-04 | Bắt đầu | SCR-05 | — | Trang trước |
| SCR-05 | Thẻ Bắt đầu / nút Chạy | SCR-06 | — | Quay về SCR-05 |
| SCR-05 | Thẻ hoạt động gần nhất | SCR-23 | Có hoạt động | SCR-05 |
| SCR-06 | Chọn loại + chế độ → Bắt đầu | SCR-07 hoặc SCR-32 | Cần quyền vị trí (Ngoài trời) nếu chưa có → SCR-32 | Tab trước |
| SCR-07 | Bắt đầu | SCR-08 | Ngoài trời cần GPS sẵn sàng hoặc người dùng chọn chờ; Trong nhà không cần GPS | SCR-06 |
| SCR-08 | Hủy | SCR-07 | — | — |
| SCR-08 | Hết đếm ngược | SCR-09 hoặc SCR-10 | — | Không |
| SCR-09/10 | Tạm dừng | SCR-11 | — | — |
| SCR-11 | Tiếp tục | SCR-09/10 | — | — |
| SCR-11 | Giữ 2 giây để kết thúc | SCR-15 (nếu quá ngắn) hoặc SCR-13 | Ngưỡng quá ngắn (đề xuất) | — |
| SCR-11 | Hủy (có xác nhận) | SCR-16 → SCR-05 | Xác nhận | — |
| SCR-13 | Tiếp tục để lưu | SCR-14 | — | SCR-13 (không về trạng thái ghi) |
| SCR-13 | Hủy bỏ | SCR-16 | — | — |
| SCR-14 | Lưu | SCR-19 (hoạt động mới trên cùng) hoặc SCR-23 | Lỗi → SCR-17 | SCR-13 |
| SCR-19 | Chọn thẻ | SCR-23 | — | SCR-19 (giữ vị trí cuộn, bộ lọc) |
| SCR-19 | Bộ lọc | SCR-21 | — | SCR-19 |
| SCR-23 | Sửa | SCR-24 | — | SCR-23 |
| SCR-23 | Xóa | SCR-25 → SCR-19 | Xác nhận | — |
| SCR-26 | Mục cài đặt | SCR-27…33 | — | SCR-26 |
| Bất kỳ | Thu hồi quyền khi đang ghi | Cảnh báo tại chỗ (SCR-12) | — | Không rời phiên |

## 4. Quy tắc truy cập
| Quy tắc | Nội dung |
|---|---|
| Không cần đăng nhập | Mọi màn GĐ1 truy cập được khi chưa đăng nhập |
| Một phiên | Khi có phiên đang ghi hoặc dở dang, SCR-06 không bắt đầu phiên mới; chuyển người dùng về phiên hiện tại |
| Nút Back hệ thống khi đang ghi | Không thoát khỏi phiên; hiển thị xác nhận hoặc thu nhỏ ứng dụng (ghi nền) [Đề xuất AI] |
| Luồng ghi toàn màn hình | Ẩn thanh điều hướng từ SCR-07 đến SCR-14 |
| Phụ thuộc quyền | Ngoài trời cần vị trí; hoạt động thể chất và thông báo xin khi chức năng cần (R7) |
| Màn chưa triển khai | Không có mục điều hướng tới màn ở GĐ sau |

## 5. Trạng thái quay lại
| Tình huống | Hành vi đề xuất |
|---|---|
| Quay lại từ chi tiết về lịch sử | Giữ tháng, bộ lọc, vị trí cuộn |
| Sau khi lưu | Về Lịch sử (hoạt động mới trên cùng) hoặc Chi tiết; chọn chờ thiết kế |
| Sau khi hủy hoạt động | Về Trang chủ |
| Ứng dụng bị dừng khi đang ghi | Mở lại → SCR-18 trước Trang chủ |
| Đổi ngôn ngữ | Áp dụng ngay, giữ nguyên màn hiện tại |
| Thu hồi quyền vị trí | Giữ dữ liệu đã ghi, cảnh báo, cho Lưu hoặc Bỏ |

## 6. Bản đồ điều hướng tổng thể GĐ2–6

```mermaid
flowchart LR
  subgraph GD1[GĐ1 Core Tracking]
    H1[Home] --- R1[Chạy] --- L1[Lịch sử] --- S1[Cài đặt]
  end
  subgraph GD2[GĐ2 Fitness & Health]
    H2[Home đầy đủ] --- PRG[Tiến độ] --- GL[Mục tiêu / Streak / Nhắc nhở]
    PRG --- REC[Kỷ lục]
    H2 --- STP[Bước, quãng đường, thời gian ngày]
    S1 --- DS[Nguồn dữ liệu] 
    S1 --- WT[Cân nặng]
  end
  subgraph GD3[GĐ3 Account & Cloud]
    LOG[Đăng nhập Google] --- PRF[Hồ sơ & tài khoản] --- BK[Sao lưu & đồng bộ]
  end
  subgraph GD4[GĐ4 Community]
    FEED[Cộng đồng] --- SH[Chia sẻ] --- PUB[Hồ sơ công khai]
    FEED --- RP[Báo cáo / Chặn]
  end
  subgraph GD5[GĐ5 Monetization]
    PRM[Premium] --- ADV[Phân tích nâng cao] --- GPX[Xuất GPX]
  end
  subgraph GD6[GĐ6 Release]
    FB[Góp ý] --- HP[Trợ giúp / Điều khoản / Chính sách]
  end
  GD1 --> GD2 --> GD3 --> GD4 --> GD5 --> GD6
  PRF -. cần .-> FEED
  L1 -. dữ liệu .-> ADV
```

| Phụ thuộc | Nội dung |
|---|---|
| GĐ3 → GĐ4 | Cộng đồng cần tài khoản và hồ sơ |
| GĐ1 → GĐ5 | Dữ liệu GĐ1 phải đủ cho phân tích nâng cao và GPX |
| GĐ1 → GĐ2 | Lịch sử/xóa ảnh hưởng thống kê, mục tiêu, Streak |

---
*Hết Navigation Map V0.1.*
