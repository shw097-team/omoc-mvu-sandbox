Phase3 Step3 Inputs Snapshot

時間 (UTC): 2026-02-08T13:20:00Z
Repository: /workspaces/omoc-mvu-sandbox
目標分支 (base): main
優先檢查 PR: #2 (feat/mq-smoke-20260208T035421Z)

引用的先前證據（必須納入本輪裁決）:
- evidence/_controlplane/2026-02-08T13-03-36Z/phase3_step1_inventory.md
- evidence/_controlplane/2026-02-08T13-03-36Z/phase3_step1_inventory.json
- evidence/_controlplane/2026-02-08T13-12-00Z/phase3_step2_runtime_checks/pr_checks_parsed.json
- evidence/_controlplane/2026-02-08T13-12-00Z/phase3_step2_runtime_checks/merge_group_checks_parsed.json
- evidence/_controlplane/2026-02-08T13-12-00Z/phase3_step2_runtime_checks/ui_carry_card.md

本輪關鍵初步發現：
- target workflow 檔案 .github/workflows/omoc-mvu-quality-gates.yml 存在且已複製到本 evidence 資料夾。
- PR #2 的 head commit 有多個成功的 check-runs，但 API 回傳的 check_run.name 列表中未顯示 literal 字串 "omoc-mvu / quality-gates"。
- 針對該 workflow 的 workflow_runs 中未找到 event==merge_group 的紀錄（merge_group runs 空），因此 merge_queue/merge_group 尚未在此次樣本上被觸發。
