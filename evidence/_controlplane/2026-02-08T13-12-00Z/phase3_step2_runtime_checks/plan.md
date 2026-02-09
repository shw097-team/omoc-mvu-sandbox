Phase3 Step2 計畫 (runtime checks)

目的：驗證 PR 與 merge_group 下是否能觀測到 check-run 名稱「omoc-mvu / quality-gates」並為 success；若任一失敗則按 Fail 分類進入修補或 UI 搬運流程。

判定規則：
- A) PR checks：必須在 PR #2（優先）或最新 open PR 的 Checks 中看到 check-run 名稱完全包含字串 `omoc-mvu / quality-gates`，且該 check 結論為 `success`。
- B) merge_group runs：必須存在至少一個 workflow run 的 event==`merge_group`，且該 run 所有相關 check-run 中包含名稱 `omoc-mvu / quality-gates` 並且結論為 `success`。

Step 1 (實作)：
1. 使用 GH CLI（或 REST API）查找目標 PR（優先 #2）；抓取 PR head commit 的 check-runs，萃取 name 與 conclusion。
2. 查找 Actions workflow_runs 並以 event==merge_group 過濾；若無結果（空陣列），則視為 merge_group run 不存在，進入 Fail-Closed (F1) 路徑。
3. 將原始 API 回應（去敏）與萃取結果寫入 evidence/*.json。

Fail 分類與處理流程（最小修改原則）
- F1: merge_group run 不存在
  - 不直接改碼。建立 UI 搬運卡 (ui_carry_card.md) 給 repo 管理員，說明如何在 GitHub UI 啟用或觸發 merge queue 測試；同時建立 TEST_TRACK TT-GH-MQ-AVAIL。
- F2: merge_group run 存在，但缺少預期 check-run（或名稱不符）
  - 僅修改 .github/workflows/omoc-mvu-quality-gates.yml（一次一處改動），例如: 確認 job 的 runs-on 與 steps 不會 skip；或加入明確的 workflow_dispatch 參數以便手動重跑。
- F3: check 名稱偏離（不是 omoc-mvu / quality-gates）
  - 只允許在 workflow name 或 job.name 做最小修補（但避免把 job.name 改為包含 workflow name 以免重複）。優先修正文檔/驗收腳本來以 runtime 組合比對。
- F4: check 存在但失敗
  - 下載 logs，提出最小修補（例如 adjust step、修正測試檔案），修改只限於允許路徑，並重跑，直到 success。

證據輸出（預期檔案）
- pr_checks_raw.json
- pr_checks_parsed.json
- merge_group_runs_raw.json
- merge_group_checks_parsed.json

每一輪（含第一次）都必須產生一個 round_{n} 子資料夾並記錄變更與 verdict。
