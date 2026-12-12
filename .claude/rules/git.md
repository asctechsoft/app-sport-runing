# Git rules
- Không `git push`, không merge, không rebase/force, không `--no-verify`, không xóa nhánh/lịch sử, không `git add -f`.
- Chỉ commit khi PO yêu cầu; thông điệp ngắn, nêu lý do. Không commit tệp nhạy cảm (kiểm tra `git status` và `git diff --cached --name-only` trước).
- Không bỏ qua nhầm: `pubspec.lock`, mã nguồn, `docs/`, `.claude/settings.json`, `scripts/`. Dùng `git check-ignore -v <path>` để kiểm tra.
- Tài nguyên thiết kế ≈ 52 MB: chưa quyết Git thường hay LFS; **không** tạo `.gitattributes` hay di chuyển tệp khi PO chưa quyết (`docs/specs/spec-index.md` mục 9).
- Làm việc trên nhánh task khi PO yêu cầu; không làm trực tiếp trên `main` cho thay đổi mã.
