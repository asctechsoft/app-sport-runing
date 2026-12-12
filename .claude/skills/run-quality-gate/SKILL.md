---
name: run-quality-gate
description: Chạy Quality Gate theo loại task và diễn giải kết quả trung thực.
---
# run-quality-gate

## Input
Loại task (Documentation|SmallBugFix|Feature|HighRisk|Spike|Release), TaskId.

## Workflow
1. Chạy `powershell -NoProfile -ExecutionPolicy RemoteSigned -File scripts/quality-gate.ps1 -Task <loại> -TaskId <id>` (thêm `-Integration`/`-Build` nếu phạm vi yêu cầu).
2. Đọc `.harness/logs/latest-gate.json` và log từng bước.
3. Báo từng check với trạng thái thực tế: PASS/FAIL/NOT RUN/NOT APPLICABLE và exit code.
4. FAIL: sửa nguyên nhân thật rồi chạy lại. Không sửa script/hook/cấu hình gate để vượt.

## Output
Bảng kết quả theo check + verdict (PASS/FAIL/INCOMPLETE) + đường dẫn log.

## Stop conditions
- Verdict INCOMPLETE: không gọi là xong; nêu điều kiện thiếu.
- Gate FAIL lặp lại sau hai lần sửa: dừng và báo.
- Cần Human Approval mà chưa có bản ghi.

## Done when
Verdict được báo đúng như script trả về; mọi điều kiện NOT RUN/NOT APPLICABLE được nêu; không có kết quả giả.
