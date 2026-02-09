GitHub 官方規則（引用並摘錄）

1) Rulesets 的 required status checks：以 check name（通常為 job name）為準
- 摘錄：Required status checks 必須以精確的檢查名稱指定；它不依賴 workflow 檔名或矩陣參數。來源：Troubleshooting required status checks（GitHub Docs）。
- URL: https://docs.github.com/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/troubleshooting-required-status-checks

2) merge_group 事件與 merge queue
- 摘錄：當 PR 被加入 merge queue 時，若使用 GitHub Actions 作為 required checks，相關 workflow 必須包含 merge_group 事件（建議 types: [checks_requested]）以便在加入 queue 時觸發檢查。來源：Events that trigger workflows（merge_group 條目）與 Managing a merge queue。
- URLs:
  - https://docs.github.com/actions/using-workflows/events-that-trigger-workflows#merge_group
  - https://docs.github.com/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue

3) Waiting for status to be reported 與缺失 check-run 的處理
- 摘錄："Waiting for status to be reported" 表示 required check 尚未在該 SHA 上回報；需要找出缺失的 check-run/context 並觸發相應的檢查。來源：Troubleshooting required status checks（Handling skipped but required checks）與 About status checks。
- URL: https://docs.github.com/pull-requests/collaborating-with-pull-requests/collaborating-on-repositories-with-code-quality-features/troubleshooting-required-status-checks

（本檔作為官方規則引用於本次驗收 evidence。）
