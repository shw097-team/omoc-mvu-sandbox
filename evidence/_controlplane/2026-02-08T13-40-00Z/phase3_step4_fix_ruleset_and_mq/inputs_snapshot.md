Phase3 Step4 Inputs Snapshot

時間 (UTC): 2026-02-08T13:40:00Z
Repository: /workspaces/omoc-mvu-sandbox
優先檢查 PR: #2 (feat/mq-smoke-20260208T035421Z)

引用的先前證據（必須納入本輪裁決）:
- evidence/_controlplane/2026-02-08T13-03-36Z/phase3_step1_inventory.md
- evidence/_controlplane/2026-02-08T13-03-36Z/phase3_step1_inventory.json
- evidence/_controlplane/2026-02-08T13-12-00Z/phase3_step2_runtime_checks/
- evidence/_controlplane/2026-02-08T13-20-00Z/phase3_step3_fixloop/

外部跡證（使用者提供截圖）:
- 使用者截圖指出 Ruleset 的 required checks 含有 literal: "omoc-mvu / quality-gates"，來源顯示為 "Any source"（非 GitHub Actions）。

目標：修正 Ruleset 中的 required checks，使其來源為 GitHub Actions 的 <job name>（預期 job.name = "quality-gates"），並驗證 PR 線與 merge_group 線的 job 成功。
