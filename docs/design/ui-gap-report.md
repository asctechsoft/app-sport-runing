# UI Gap Report – Sport Running

| Mục | Giá trị |
|---|---|
| Phiên bản | **V0.1** – Draft |
| Đầu vào | `screen-inventory.md`, `screen-specifications.md`, `design-system.md`, Business Context U-1…U-23 |
| Nguyên tắc | **Không yêu cầu thiết kế lại màn mà ảnh hiện tại đã đủ thông tin.** Chỉ bổ sung màn, trạng thái còn thiếu; ưu tiên đặc tả văn bản khi đủ |

Ưu tiên: **P0** chặn chốt thiết kế GĐ1; **P1** cần trước khi hoàn thiện GĐ1; **P2** có thể bổ sung sau.

## Danh sách gap
| Gap ID | Màn liên quan | Nội dung thiếu | Ảnh hưởng | Ưu tiên | Đề xuất xử lý | Ảnh hay văn bản | Gốc | Trạng thái (R9) |
|---|---|---|---|---|---|---|---|---|
| G-01 | Toàn bộ GĐ1 | Không có ảnh Dark Mode | Không kiểm chứng được Light/Dark/System; nguy cơ nhân đôi công việc UI (R-10) | P0 | Đặc tả token Dark bằng văn bản (`design-system.md` mục 9); thiết kế Dark các màn chính ghi ảnh sau khi PO duyệt bảng màu | Đặc tả văn bản trước; ảnh nếu PO muốn chốt thị giác | UI-xx; Dark | **Mở** |
| G-02 | Thanh điều hướng | Ảnh có 5 mục (có Tiến độ, Hồ sơ); GĐ1 chỉ 4 mục; vị trí nút Chạy nổi chưa có ảnh | Sai nav so với R5 nếu dùng ảnh nguyên bản | P0 | Dùng 4 mục Trang chủ, Chạy, Lịch sử, Cài đặt; giữ nút Chạy nổi (đề xuất) | Chỉ cần đặc tả văn bản | U-18… | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-03 | SCR-05 | Home GĐ1 tối thiểu: ảnh là Home GĐ2 đầy đủ (bước, hoạt động tuần, chuông) | Hiển thị tính năng chưa triển khai | P0 | Đặc tả Home chỉ có thẻ Bắt đầu và Hoạt động gần nhất; bỏ phần GĐ2 | Chỉ cần đặc tả văn bản | U-17 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-04 | SCR-07 | Công tắc Tự động tạm dừng và Hướng dẫn giọng nói đang BẬT trong ảnh | Mâu thuẫn với quyết định mặc định TẮT (R7) | P0 | Đặt Auto Pause mặc định TẮT khi triển khai; không chỉnh ảnh gốc | Chỉ cần đặc tả văn bản | R7 | **Mở** – mặc định TẮT đã quyết; chỉnh khi thiết kế (ảnh gốc không sửa) |
| G-05 | SCR-06, SCR-07 | Công tắc Ngoài trời/Trong nhà nằm ở màn Chuẩn bị, không có ở màn Chọn hoạt động; thứ tự hai màn chưa rõ | Luồng chọn chế độ không nhất quán (U-3, U-5) | P0 | Đề xuất thứ tự: Chọn hoạt động → Chuẩn bị (có công tắc chế độ) → Đếm ngược | Chỉ cần đặc tả văn bản | U-3, U-5 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-06 | SCR-09, 13, 19, 23 | Mọi ảnh ghi/tóm tắt/lịch sử theo chạy bộ; đi bộ (pace) và đạp xe (tốc độ) chưa có biến thể | Nhãn, đơn vị, icon sai cho 2 hoạt động | P1 | Đặc tả bảng ánh xạ hoạt động → nhãn/đơn vị/icon (pace hoặc tốc độ) | Chỉ cần đặc tả văn bản | U-4 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-07 | SCR-10 | Không có màn ghi Trong nhà | Thiếu màn trong luồng lõi | P0 | Dựng từ SCR-09 bỏ bản đồ; chỉ thời gian khi không ước tính được | Đặc tả văn bản trước; ảnh nếu PO muốn chốt thị giác | U-3 | **Mở** |
| G-08 | SCR-12 | Không có trạng thái mất/yếu GPS, đoạn thiếu dữ liệu | Không đáp ứng quyết định R7 về mất GPS | P0 | Banner + nét đứt đoạn thiếu (đề xuất) | Đặc tả văn bản trước; ảnh nếu PO muốn chốt thị giác | R7 | **Mở** |
| G-09 | SCR-13, 23 | Biến thể Trong nhà, ô '--', nhắc bổ sung thông tin cá nhân khi thiếu calo; calo chưa hiện trên ảnh | Không đáp ứng '--' và nhắc (R7) | P0 | Đặc tả ô calo 'ước tính', '--', liên kết 'Cập nhật thông tin cá nhân' | Chỉ cần đặc tả văn bản | R7 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-10 | SCR-14, 17, 24 | Lỗi validation và lỗi lưu chưa có | Không kiểm thử được AC-31, AC-32 | P1 | Viền đỏ + nhắc dưới ô; khối lỗi + Thử lại | Chỉ cần đặc tả văn bản | — | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-11 | SCR-15 | Hộp thoại hoạt động quá ngắn | Yêu cầu R8 chưa có màn | P0 | Hộp thoại Bỏ / Vẫn lưu; ngưỡng đề xuất chưa duyệt | Đặc tả văn bản trước; ảnh nếu PO muốn chốt thị giác | R8 | **Mở** |
| G-12 | SCR-16 | Hộp thoại xác nhận hủy | Yêu cầu R8 | P0 | Hộp thoại chuẩn nguy hiểm | Chỉ cần đặc tả văn bản | R8 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-13 | SCR-18 | Màn khôi phục hoạt động dở dang | Yêu cầu R7 | P0 | Hộp thoại ba nút Tiếp tục/Lưu/Bỏ | Đặc tả văn bản trước; ảnh nếu PO muốn chốt thị giác | R7 | **Mở** |
| G-14 | SCR-20 | Phân biệt 'chưa có hoạt động' và 'lọc không có kết quả' | Người dùng hiểu sai | P2 | Thêm trạng thái lọc rỗng với nút Xóa bộ lọc | Chỉ cần đặc tả văn bản | — | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-15 | SCR-21 | Bottom sheet Bộ lọc | Nút Bộ lọc không dẫn đâu | P1 | Bottom sheet theo mẫu UI-20 | Chỉ cần đặc tả văn bản | — | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-16 | SCR-23 | Màn chi tiết hoạt động | Không xem lại được ngoài thẻ (U-21) | P0 | Dựng từ bố cục SCR-13 + SCR-14, thêm menu Sửa/Xóa | Đặc tả văn bản trước; ảnh nếu PO muốn chốt thị giác | U-21 | **Mở** |
| G-17 | SCR-25 | Hộp thoại xác nhận xóa nêu hệ quả | Yêu cầu R7, R8 | P0 | Hộp thoại nguy hiểm | Chỉ cần đặc tả văn bản | R7, R8 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-18 | SCR-26 | Cài đặt GĐ1: UI-27 trộn Premium, tài khoản, cộng đồng, góp ý | Hiển thị mục chưa triển khai (U-22) | P0 | Đặc tả rút gọn 5–7 hàng (mục 'SCR-26') | Chỉ cần đặc tả văn bản | U-22 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-19 | SCR-29 | Màn chọn Light/Dark/System | Thiếu chức năng R4 | P1 | Radio như SCR-28 | Chỉ cần đặc tả văn bản | — | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-20 | SCR-31 | Màn Thông tin cá nhân | Thiếu nơi nhập cân nặng/chiều cao (calo) | P0 | Form cân nặng, chiều cao; trường tùy chọn đề xuất | Đặc tả văn bản trước; ảnh nếu PO muốn chốt thị giác | RE-20 | **Mở** |
| G-21 | SCR-32 | Giải thích quyền cho hoạt động thể chất và thông báo; trạng thái 'Đã cấp', 'Từ chối vĩnh viễn' ở SCR-30 | Chỉ có vị trí | P1 | Mở rộng mẫu thẻ UI-02 | Chỉ cần đặc tả văn bản | R7 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-22 | SCR-02…04 | Nội dung video chưa được xem; nút Tiếp tục/Bỏ qua/Bắt đầu, chấm trang chưa có; ngôn ngữ chữ trong video | Không biết cần chồng chữ nào; nguy cơ chữ một ngôn ngữ | P0 | PO xác nhận nội dung video; thiết kế lớp nút/chấm trang phủ lên video | Cần ảnh thiết kế | U-2, RE-13 | **Mở** – lớp văn bản/nút/chỉ báo đã quyết [R9]; cần thiết kế lớp phủ; nội dung video chưa xác nhận |
| G-23 | SCR-01 | Bố cục Splash (nền, kích thước logo, thời lượng) | Chưa chốt | P2 | Logo giữa, nền theo giao diện, ≤ 2 giây (đề xuất) | Chỉ cần đặc tả văn bản | U-1 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-24 | Toàn bộ GĐ1 | Loading, Error, Disabled chung | Không đồng nhất khi triển khai | P1 | Bộ mẫu Loading/Error trong design-system | Chỉ cần đặc tả văn bản | — | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-25 | Toàn bộ GĐ1 | Chưa kiểm tra bố cục với 9 ngôn ngữ | Nguy cơ vỡ giao diện (R-9) | P1 | Kiểm tra với Deutsch, 日本語 trên màn dày chữ (SCR-07, 14, 30) | Đặc tả văn bản trước; ảnh nếu PO muốn chốt thị giác | U-12 | **Mở** |
| G-26 | SCR-09 | Chỉ báo ghi nền (thông báo hệ điều hành) và hướng dẫn khi hệ điều hành hạn chế | Người dùng không biết ứng dụng còn ghi | P1 | Mô tả nội dung thông báo; phụ thuộc OD-12 | Chỉ cần đặc tả văn bản | OD-12 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-27 | SCR-33 | Xóa dữ liệu thiết bị | Đề xuất AI chưa duyệt | P2 | Có thể bỏ khỏi GĐ1 | Chỉ cần đặc tả văn bản | OD-13 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-28 | SCR-22 | Chọn tháng cho Lịch sử | Chỉ có mẫu tuần/tháng/năm của Tiến độ | P2 | Tái dùng mẫu, bỏ Tuần/Năm | Chỉ cần đặc tả văn bản | — | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-29 | SCR-49 | Tab 'Dinh dưỡng' trong UI-22 (Future Roadmap) | Hiển thị tính năng ngoài phạm vi | P1 | Không đưa vào; bỏ khi thiết kế lại UI-22 | Chỉ cần đặc tả văn bản | PRD 3 | **Mở** |
| G-30 | SCR-54 | Theo dõi cân nặng (GĐ2) | Chỉ thấy tiêu đề tab | P1 | Thiết kế ở GĐ2 | Cần ảnh thiết kế | RE-12 | **Mở** |
| G-31 | SCR-52 | Streak (GĐ2) | Không có màn (U-6) | P1 | Thiết kế ở GĐ2 | Cần ảnh thiết kế | U-6 | **Mở** |
| G-32 | SCR-62, 63 | Xóa tài khoản; trạng thái sao lưu/hợp nhất (GĐ3) | Không có màn (U-11) | P1 | Thiết kế ở GĐ3 | Cần ảnh thiết kế | U-11 | **Mở** |
| G-33 | SCR-75…78 | Báo cáo, chặn, tìm người, quản lý bài, công cụ quản trị (GĐ4) | Menu ⋮ chưa có nội dung (U-9, U-10) | P0 (GĐ4) | Thiết kế ở GĐ4 | Cần ảnh thiết kế | U-9, U-10 | **Mở** |
| G-34 | SCR-80…85 | Free sau trial, quản lý gói, quảng cáo, khóa Premium, phân tích nâng cao, GPX (GĐ5) | U-7, U-8, U-13 | P1 (GĐ5) | Thiết kế ở GĐ5 sau khi có spec Ads | Cần ảnh thiết kế | U-7, U-8, U-13 | **Mở** |
| G-35 | SCR-92 | Trợ giúp, Điều khoản, Chính sách (GĐ6) | U-23 | P1 (GĐ6) | Thiết kế ở GĐ6 | Chỉ cần đặc tả văn bản | U-23 | **Mở** |
| G-37 | SCR-32, SCR-02…04 | Chưa có chỗ hiển thị thông điệp quyền riêng tư tóm tắt (FR-XM01-05) | Yêu cầu quyền riêng tư không có màn | P1 | Gắn vào SCR-32 và trang cuối onboarding bằng một dòng + liên kết chính sách (chưa có chính sách ở GĐ1: chỉ thông điệp ngắn) | Chỉ cần đặc tả văn bản | RE-9 | **Mở** – chấp nhận đặc tả văn bản thay ảnh [R9]; chưa coi là hoàn thành |
| G-36 | Toàn bộ | Không có thiết kế iOS | Android trước; iOS Future Roadmap | P2 | Không làm; ghi nhận | Chỉ cần đặc tả văn bản | U-12 | **Mở** |

## Tổng hợp
| Chỉ số | Số |
|---|---|
| Tổng gap | 37 |
| GĐ1 (G-01…G-28, G-37): P0 | 16 |
| GĐ1: P1 | 9 |
| GĐ1: P2 | 4 |
| GĐ2–6 (G-29…G-35, mức tổng thể) | 7 |
| Ngoài phạm vi (G-36 iOS) | 1 |
| Cần ảnh thiết kế mới | 6 |
| Ảnh nếu PO muốn chốt thị giác | 8 |
| Chỉ cần đặc tả văn bản | 23 |

## Màn GĐ1 cần ảnh mới (theo mức cần thiết)
Bắt buộc ảnh trước khi chốt: **SCR-02…04 lớp nút/chấm trang (G-22)**. Nên có ảnh: SCR-10 (G-07), SCR-12 (G-08), SCR-15 (G-11), SCR-18 (G-13), SCR-23 (G-16), SCR-31 (G-20), Dark Mode (G-01). Các màn còn lại đặc tả văn bản đủ.

---
*Hết UI Gap Report V0.1.*
