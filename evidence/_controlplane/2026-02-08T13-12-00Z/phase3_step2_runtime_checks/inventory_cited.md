引用自： evidence/_controlplane/2026-02-08T13-03-36Z/phase3_step1_inventory.md

逐字引用（重要段落）：

1) .github/workflows/omoc-mvu-quality-gates.yml 是否存在？

- 結論：存在。
- 路徑：/workspaces/omoc-mvu-sandbox/.github/workflows/omoc-mvu-quality-gates.yml

2) 該 workflow 的 on: 區塊是否同時包含 pull_request 與 merge_group？（逐字列出）

- 結論：是，兩者皆存在。

- on: 區塊（逐字列出，原始檔案行數相對位置約為 3–16）：

  on:
    pull_request:
      types: [opened, synchronize, reopened, ready_for_review]
    merge_group:
    workflow_dispatch:
      inputs:
        force_needs_upgrade_gate:
          description: "Override needs_upgrade_gate (true|false). Highest priority."
          required: false
          default: ""
        force_target_environment:
          description: "Override target environment (omoc-default|omoc-advanced). Highest priority."
          required: false
          default: ""

3) jobs.quality-gates.name 是否「完全等於」：`omoc-mvu / quality-gates`？（逐字列出）

- 要求字串（逐字）：
  `omoc-mvu / quality-gates`

- 實際在 workflow 中 jobs 下的設定：
  - job key: `quality_gates`（YAML key）
  - job.name（逐字）：`quality-gates`（位於檔案中 name 欄位，原始行約為 34）

- 結論：否。jobs.quality-gates.name 並不等於 `omoc-mvu / quality-gates`；實際為 `quality-gates`。

（以上為逐字摘錄，來源檔案已記錄）
