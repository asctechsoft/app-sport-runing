# Development Context – B0-T01 Khởi tạo Flutter project

| Mục | Giá trị |
|---|---|
| Task | B0-T01 (xem `core-tracking-task-plan.md` mục 2) |
| Phiên bản | **V0.1** (2026-12-11) – ngữ cảnh tối thiểu cho agent thực hiện |
| Trạng thái | **Chưa bắt đầu.** Cần Human Approval trước khi chạy `flutter create` |
| Readiness | **Ready** (phạm vi con "Khung kỹ thuật", ADR-004…007 Accepted). Đây là đánh giá AI, không phải phê duyệt |

## 1. Mục tiêu
Tạo dự án Flutter chỉ cho Android, chạy được ứng dụng mẫu tối thiểu, `flutter analyze` sạch, `flutter test` chạy. **Không** thêm tính năng nào.

## 2. Quy tắc project áp dụng
- Android First; iOS không tạo. Gói duy nhất (không monorepo).
- Không chạy lệnh ngoài danh sách bên dưới; mọi `flutter create` và `pub add` bị hook hỏi, cần PO đồng ý trong phiên.
- Không đọc/sửa/in `google-services.json` và các tệp bí mật; không tạo tệp cấu hình Firebase.
- Không commit/push nếu PO chưa yêu cầu. Không dùng `--force`, `--no-verify`.
- Không sửa `.claude/settings.json`, `scripts/hooks/`, `scripts/quality-gate.ps1`, `scripts/check-docs.ps1` để vượt gate.
- Giao tiếp tiếng Việt; mã, ID, tên tệp giữ nguyên. Chuỗi hiển thị dùng l10n (từ B0-T06), không chuỗi cứng trong UI.

## 3. Spec và ADR liên quan
| Nguồn | Nội dung cần |
|---|---|
| `docs/architecture/source-structure.md` | Cấu trúc thư mục mục tiêu (chỉ tạo thư mục có tệp) |
| `docs/architecture/technology-stack.md` | Phiên bản công cụ và danh sách package đã chọn |
| `docs/decisions/technology-constraints.md` | `minSdk 28`, `targetSdk 36` (kiểm lại khi phát hành) |
| ADR-001, ADR-007 | Flutter Android-first; feature-first |
| `docs/specs/implementation-readiness.md` mục 2 | Khung kỹ thuật là phạm vi con Ready |
| `.claude/rules/architecture.md`, `coding.md`, `testing.md`, `git.md`, `security.md` | Quy tắc mã, test, Git, bảo mật |

## 4. Công nghệ đã chọn (đã xác minh trong môi trường)
Flutter 3.50.0 stable, Dart 3.14.0, JDK 17.0.12, Android SDK platforms 36/36.1/37.0. Riverpod, go_router, Drift cài ở B0-T04/T05 (cần duyệt package), **không** cài ở task này.

## 5. Quyết định cần PO trước khi chạy (chưa có)
1. Đồng ý chạy `flutter create`.
2. Tên package Dart và `applicationId` tạm (tên dự án là tạm thời).
3. Vị trí dự án: gốc kho hiện tại (`D:\App_Start\app-sport-runing`) hay thư mục con. Đề xuất: gốc kho, vì `source-structure.md` mô tả gốc dự án là gốc kho và `.gitignore` đã viết cho gốc.
4. Có tạo mẫu `test/` mặc định không (đề xuất: xóa test mẫu sau khi có test thật).

## 6. Phạm vi tệp dự kiến
**Tạo:** `pubspec.yaml`, `pubspec.lock`, `analysis_options.yaml`, `lib/main.dart`, `android/**`, `test/widget_test.dart` (mẫu, thay ở B0-T08), `.metadata`, `README.md` mặc định nếu có (xem xét xóa để tránh tài liệu trùng).
**Không chạm:** `docs/**`, `.claude/**`, `scripts/**`, `.gitignore` (đã bao gồm Flutter/Android), tài nguyên thiết kế.
**Kiểm sau khi tạo:** `git status` không liệt kê tệp bí mật; `pubspec.lock` không bị bỏ qua (`git check-ignore -v pubspec.lock` rỗng).

## 7. Lệnh dự kiến (PO duyệt từng lệnh bị hỏi)
```powershell
flutter create --platforms=android --org <org-tam> --project-name <ten_goi> .
flutter analyze
flutter test
```
Không thêm tùy chọn `--template`/`--overwrite` nếu chưa được PO đồng ý. Nếu thư mục không rỗng gây xung đột, **dừng và hỏi**, không ghi đè.

## 8. Tiêu chí hoàn thành
- [ ] Dự án chỉ có nền tảng Android; `flutter analyze` không lỗi/cảnh báo; `flutter test` PASS.
- [ ] Không có tệp bí mật hoặc cấu hình Firebase mới; `git status` chỉ liệt kê tệp dự kiến.
- [ ] `pubspec.lock` có mặt và không bị Git bỏ qua.
- [ ] `quality-gate.ps1 -Task Feature` chạy; FORMAT/ANALYZE/TEST có kết quả thật (không còn NOT APPLICABLE); REVIEW và APPROVAL ghi rõ chưa có.
- [ ] Báo cáo theo AGENTS.md mục 13 với exit code thực tế; điều chưa chạy ghi NOT RUN.

## 9. Kế hoạch kiểm thử
`dart format --set-exit-if-changed .`, `flutter analyze`, `flutter test`, rồi `scripts/quality-gate.ps1 -Task Feature -TaskId B0-T01`. Chưa chạy `flutter build` ở task này (B0-T02).

## 10. Vấn đề chặn
| Vấn đề | Loại | Ghi chú |
|---|---|---|
| Task Plan chưa được PO duyệt | Chặn bắt đầu | Cần trước mọi việc |
| `flutter create` chưa được duyệt | Chặn task này | Hook sẽ hỏi |
| Tên package/`applicationId`, vị trí dự án | Chặn task này | Mục 5 |
| Không chặn: S-01/S-02/S-06, RE-20, calo, Firebase, region, Dark, bản dịch | Không liên quan task này | Xem Task Plan mục 8 |

## 11. Ngoài phạm vi
Package ngoài mặc định, flavor, Firebase, bất kỳ màn hình sản phẩm, quyền Android bổ sung, bản đồ, GPS.
