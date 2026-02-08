## Human-in-the-loop Trigger Card

請在 GitHub PR UI 執行下列其中一項：

1) 在 PR Checks 面板按下 "Re-run jobs"（或 Re-run all jobs）
2) 或者在 PR 上推一個空提交：
   git commit --allow-empty -m "trigger CI" && git push

必要截圖欄位（請擷取並貼回至 post_trigger_proof.md）:
- PR 頁面頂部的 Checks 列表（包含每個 check 的名稱與狀態）
- 點入該 check 的詳細頁面，顯示 check-run 名稱（應為: `omoc-mvu / quality-gates`）與狀態
- 若使用 Merge Queue，貼上 merge_group run 的檢查頁面 URL 與截圖
