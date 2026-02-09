Inputs Snapshot（來自使用者與系統偵測）

- 使用者截圖（已採信）：Ruleset required checks 現在顯示三項：
  - Validate SSOT Structure — GitHub Actions
  - Check Documentation Links — GitHub Actions
  - quality-gates — GitHub Actions
  （使用者提供之截圖為本次重要輸入，已被記錄）

- 使用者截圖（已採信）：PR 畫面顯示 quality-gates 為 Expected / Waiting（使用者提供，已記錄於本 evidence）。

- 系統偵測（自動）：PR #2 head SHA = f75d17b22086d56449906fe7f4e0c8564d67904a（見 pr_summary.json），但 pull_request workflow runs 的 run head_sha 例示為 57d8cea42d61b9...（抓取自先前 evidence/pr_runs_parsed.json）。

備註：本檔為 Step0 inputs 快照，供後續機械分析使用。
