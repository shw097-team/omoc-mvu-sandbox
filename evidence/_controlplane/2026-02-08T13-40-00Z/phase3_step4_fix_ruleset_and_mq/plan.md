Phase3 Step4 計畫（修正 Ruleset 與驗證 Merge Queue）

目標：移除 Ruleset 中 Any source 的 literal required check "omoc-mvu / quality-gates"，改為 GitHub Actions 的 job name（quality-gates），並驗證 PR 與 merge_group 兩條線均能產生該 job 成功的證據。

判定規則：
- PASS：PR 下可見 target job (quality-gates) 成功，且若 PR 入隊則有 event==merge_group 的 workflow run 並且該 job 成功；Ruleset 的 required check 來源顯示為 GitHub Actions（或等價）。
- TEMP_CLOSED：無法觸發 merge_group（merge queue 未啟用或 PR 未入隊） → 生成 UI 搬運卡並要求使用者操作。
- FAIL：Ruleset 修正後仍未有 job 成功或名稱不一致（需建立 TEST_TRACK 並回溯）。

步驟：
1) 機械探查 workflow jobs（已執行並記錄於 workflow_jobs_facts）
2) 生成 ui_carry_ruleset_fix.md 與 ui_carry_ruleset_fix_proof.md，指示使用者如何在 UI 刪除 Any source 的 literal required check 並新增 GitHub Actions 的 job name required check（quality-gates），並請使用者截圖修前/修後
3) 等待使用者完成 UI 搬運並提供證據；若使用者無法操作，則 TEMP_CLOSED 並提供解除條件
4) 使用者提供修後證據後，自動抓 PR runs/jobs 並檢證（寫入 runtime/）→ 若 PASS，產出 final_verdict.json=PASS，否則進入修補迴圈
