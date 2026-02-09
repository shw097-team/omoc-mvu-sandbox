UI 搬運卡：修正 Ruleset 的 required checks（移除 Any source 並改為 GitHub Actions <job name>）

操作步驟（Repository 管理員必做）：
1) 前往：GitHub → Organization / Repository (Spartoi-development-team / omoc-mvu-sandbox) → Settings → Rulesets（或 Branches → Branch protection rules，視 UI 版本）
2) 找到目前套用於 main 的 Ruleset（或對應保護分支）→ 點選 Edit
3) 在 Required status checks 區塊：
   a) 找到 literal 名稱 "omoc-mvu / quality-gates"，來源顯示為 "Any source" → 點選刪除（Remove）
   b) 新增一條 required check：來源選擇 "GitHub Actions"（或類似選項），在下拉清單選擇或輸入 check 名稱："quality-gates"（請確保與 workflow job.name 完全一致）
4) 儲存變更並截圖（截圖要求請見 ui_carry_ruleset_fix_proof.md）

備註：若 UI 無法直接選擇 "quality-gates"（可能需要先執行 workflow 或在 Ruleset 中手動輸入名稱），請先在 PR #2 上用 workflow_dispatch 或確保 PR 已觸發該 workflow，以便在下拉清單出現該檢查名稱。
