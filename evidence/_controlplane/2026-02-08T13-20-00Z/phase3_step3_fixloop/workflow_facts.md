Workflow 檔案： .github/workflows/omoc-mvu-quality-gates.yml

逐字事實摘錄（來源檔案：同檔，已複製到 evidence）

- workflow name: omoc-mvu
- on: 區塊（逐字）:
  on:
    pull_request:
      types: [opened, synchronize, reopened, ready_for_review]
    merge_group:
    workflow_dispatch:
      inputs:
        force_needs_upgrade_gate: ...
        force_target_environment: ...

- jobs:
  - router (name: router)
  - quality_gates (job id/key: quality_gates, job.name: quality-gates)

疑點檢查：
- 無在 workflow 層面看到限制 branches: 或 paths: 對 pull_request 的限制 → PR 觸發應正常。
- merge_group 事件存在但是否有 merge queue 實際產生 merge_group run 依賴 repo 的 merge queue 啟用與 PR 入隊（外部狀態）。
