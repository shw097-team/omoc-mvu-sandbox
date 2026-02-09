關鍵片段（omoc-mvu workflow）

on:
  pull_request:
    types: [opened, synchronize, reopened, ready_for_review]
  merge_group:
    types: [checks_requested]

jobs:
  quality_gates:
    name: quality-gates

說明：workflow.name = omoc-mvu，job.name = quality-gates，組合產生 check-run 名稱 'omoc-mvu / quality-gates'，並在 merge_group types: [checks_requested] 下能被 Merge Queue 使用。
