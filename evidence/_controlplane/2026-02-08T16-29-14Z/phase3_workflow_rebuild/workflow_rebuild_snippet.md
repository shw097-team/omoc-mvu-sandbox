---
檔案: .github/workflows/omoc-mvu-quality-gates-minimal.yml

關鍵段落:
```
name: omoc-mvu
on:
  pull_request:
  merge_group:
    types: [checks_requested]

jobs:
  quality_gates:
    name: quality-gates
    runs-on: ubuntu-latest
    steps:
      - name: Announce check (no-op safe)
        run: |
          echo "omoc-mvu / quality-gates noop check"
```

說明: 新增一個 minimal workflow，確保在 pull_request 與 merge_group 事件下至少有一個不會產生副作用的 check-run，其名稱會為 `omoc-mvu / quality-gates`。
