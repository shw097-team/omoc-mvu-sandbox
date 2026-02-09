GitHub 官方規則摘要（摘錄）

1) Required status checks 必須以「精確 check 名稱」指定
- 摘要：在分支保護設定中，required status checks 以檢查名稱（check name）為準；若設定為特定檢查，需確保檢查名稱精確對齊。文檔：Troubleshooting required status checks（GitHub Docs）
- URL: https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/troubleshooting-required-status-checks

2) 若使用 GitHub Actions 作為 required checks，workflow 必須包含 merge_group 觸發
- 摘要：當 repo 使用 Actions 作為 required checks，若 PR 加入 merge queue，需要 workflow 同時註冊 merge_group 事件 (types: [checks_requested])，否則將不會在 merge_group 時觸發檢查，導致合併失敗。
- 文檔：Events that trigger workflows（merge_group 條目）
- URL: https://docs.github.com/actions/using-workflows/events-that-trigger-workflows#merge_group

3) Job 被 skipped 或因條件未執行時，可能導致狀態停留 Pending/不被報告
- 摘要：若 workflow 因 path/branch filter 被 skip，相關檢查會停留 Pending；若 job 因 conditional 被 skip，job 可能回報 success 或 skipped，必須檢查 job.if / paths / branches。建議檢查 job.if 與 paths/branches 條件以確保在 merge_group 情境下能正確執行。
- 文檔：Troubleshooting required status checks（Handling skipped but required checks）與 Workflow syntax（Control jobs with conditions）
- URL: https://docs.github.com/actions/using-workflows/events-that-trigger-workflows

（已收集的官方文件副本與摘錄存放於本 evidence 目錄，供後續驗證使用。）
