Human-in-the-loop 操作卡（執行一次 rerun，共 3 步）

步驟 1 — 觸發 rerun（建議）
- 在 PR #2 頁面 → Checks 面板右上 → 點「Re-run jobs」或
- 在本地 PR 分支執行空提交：
  - git checkout feat/mq-smoke-20260208T035421Z
  - git commit --allow-empty -m "trigger omoc-mvu quality-gates check (empty commit)"
  - git push origin HEAD

步驟 2 — 檢查 Check Runs
- 等待 1~3 分鐘，前往 PR Checks 面板，確認是否出現以下：
  - 名稱：omoc-mvu / quality-gates
  - 狀態：in_progress → success（或 at least in_progress）
  - 若出現，請擷取截圖包含：PR URL、Check name、開始時間、結束時間（若有）

步驟 3 — 若 Merge Queue 可用
- 若 PR 已 enqueue，請於 Merge Queue Entry 中確認 merge_group run 同樣出現名為 omoc-mvu / quality-gates 的 check，並截圖 entry 界面

提交證據時，請把截圖上傳到 evidence/_controlplane/20260208T161200Z/phase3_workflow_rebuild/ 並回報我，我會自動驗證 check-run 的 raw JSON。
