TEST_TRACK: TT-CHKNAME-FORMAT

問題描述：部分人員在驗收時誤以為 required status checks 的名稱包含 workflow name（如 "omoc-mvu / quality-gates"），但 GitHub 的 required checks 使用的是 check-run 的 name（通常對應 job.name 或檢查程式所報告的名稱）。需要建立機械化與手動的驗證流程以避免誤判。

參考（官方文件）：
- 請參考 GitHub 文件對於 required status checks 與檢查名稱格式的說明（https://docs.github.com/.../managing-rulesets/troubleshooting-rules）。

驗證步驟（機械化）：
1) 使用 Actions API / Checks API 抓取目標 commit 的 check-runs → 取得 check_run.name 列表。
2) 取得 workflow run 的 jobs 列表 → 取得 job.name 列表。
3) 建立 normalized_check_names[] 以 job.name 作為基準，比對 API 的 check_run.name 是否等於 job.name 或可被對應。

解除條件（何時從 TEMP_CLOSED / FAIL 解除）：
- 若至少一個來源（API 或 UI）顯示 check_run.name 或 job.name 與期望一致 (job.name == "quality-gates" 或 UI 顯示 runtime 列為 "omoc-mvu / quality-gates" 且對應 job 名稱為 "quality-gates"），即可解除該測試點。

輸出證據（必須包含）：
- check-runs raw JSON
- workflow run jobs raw JSON
- parsed mapping JSON（normalized_check_names）
- UI 截圖（若 API 不一致時）
