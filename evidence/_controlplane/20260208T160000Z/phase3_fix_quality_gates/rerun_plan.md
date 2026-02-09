Rerun Plan（用戶操作指南，精準步驟）

1) 建議在 PR #2 中執行一次空白提交（re-run checks）：
   - 在本地 branch 上執行：git commit --allow-empty -m "trigger workflow for quality-gates" && git push
   - 或在 GitHub UI 中按下 "Re-run jobs"（若可用）或重新開啟 PR

2) 等待 circa 1-3 minutes，然後檢查 PR Checks 面板：
   - 期望看到新的 check-run：`omoc-mvu / quality-gates` 並進入 in_progress → success
   - 如果仍顯示 Expected，檢查 Actions workflow runs 頁面是否有觸發該 workflow

3) 若 merge queue 已啟用，觀察 PR 是否能成功 enqueue 並在 queue 產生 predictive merge SHA 並執行對應 check runs

驗證依據（機械）：
- 檢查 /repos/.../commits/<sha>/check-runs 回傳中包含 name == "omoc-mvu / quality-gates"；或 PR Checks 面板列出該 check 的 html link
- 若發生，紀錄 check-run 的 id 與 html_url，並把 screenshot 提交到 evidence
