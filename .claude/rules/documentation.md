---
paths:
  - "docs/**"
  - "AGENTS.md"
  - "CLAUDE.md"
---
# Documentation rules
- Không tạo tài liệu trùng lặp: sửa tài liệu nguồn. `docs/specs/` chỉ **liên kết** về nguồn, không sao chép nguyên văn.
- Giữ ID (FR/BR/AC/NFR/ADR/SCR) ổn định; thêm lịch sử phiên bản thay vì xóa.
- Trạng thái dùng đúng từ vựng (Confirmed/Proposed/Pending; Approved; Accepted/Accepted Direction/Proposed). **Không tự ghi Human Approval.**
- Điều chưa kiểm chứng ghi rõ "chưa xác nhận"; không viết như đã xác minh.
- Sau khi sửa tài liệu: chạy `scripts/check-docs.ps1`.
