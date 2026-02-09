Phase3.4 下一步：PR 合併隊列 (Merge Queue) 與 Environment 閘門驗收

時點: 2026-02-08T18:34:00Z (UTC)

目的:
- 建立/補齊 PR（含證據）並機械驗證 merge_group 在入隊後能回報 required checks
- 指引管理員建立 environment 'omoc-advanced' 並啟用 required reviewers + prevent_self_review

核心規則 (引用官方):
1) Rulesets required status checks 必須以 job name 精確比對，格式為 `<job name>` 或對 reusable workflow 為 `<job name> / <reusable job>` (docs.github.com)
2) Merge queue 情境必須在 workflow 中包含 `merge_group` 事件觸發，否則加入 merge queue 時 required checks 不會被觸發/回報（docs.github.com）
3) Environment 的 required reviewers 與 prevent_self_review 會導致 job 進入等待核准 (Review deployments)

撤銷方式:
- revert 該 commit 或在 PR 中移除修改（patch_gitdiff.patch 已存證）
