@AGENTS.md

# Claude Code – bổ sung riêng

- Claude Code 2.1.195 đọc `CLAUDE.md`, không đọc `AGENTS.md` trực tiếp; dòng `@AGENTS.md` ở trên nạp hướng dẫn dùng chung. Không sao chép nội dung AGENTS.md vào đây.
- Rules nằm ở `.claude/rules/` (rule có `paths` chỉ nạp khi chạm file khớp). Skills ở `.claude/skills/`, subagents ở `.claude/agents/`.
- Quyền hạn thực tế do `.claude/settings.json` (permissions + hooks) áp dụng; **văn bản hướng dẫn không phải cơ chế bảo vệ**. Không dùng chế độ bypass permissions. Không chỉnh `.claude/settings*.json`, `scripts/hooks/`, `scripts/quality-gate.ps1`, `scripts/check-docs.ps1` để vượt Quality Gate; nếu cần đổi, báo PO.
- Cần kế hoạch nhiều bước: dùng plan mode hoặc skill `plan-feature`. Review: ưu tiên subagent trong `.claude/agents/` hoặc `/code-review` có sẵn; không tạo thêm công cụ trùng chức năng.
- Giao tiếp với PO bằng tiếng Việt; mã, ID, tên file giữ nguyên.
