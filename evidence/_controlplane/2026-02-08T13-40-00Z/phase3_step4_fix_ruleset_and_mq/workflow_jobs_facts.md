Workflow Jobs Facts (逐字)

來源檔案： .github/workflows/omoc-mvu-quality-gates.yml

- workflow name: omoc-mvu
- on: 包含 pull_request, merge_group, workflow_dispatch
- jobs:
  - job id/key: router
    - name: router
  - job id/key: quality_gates
    - name: quality-gates

has_merge_group_trigger: true
