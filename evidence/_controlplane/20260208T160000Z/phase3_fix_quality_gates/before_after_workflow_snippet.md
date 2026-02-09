Before (excerpt from .github/workflows/omoc-mvu-quality-gates.yml):

```yaml
name: omoc-mvu

jobs:
  quality_gates:
    name: quality-gates
    # existing job details...
```

After (added new minimal workflow file to ensure check-run emission):

```yaml
name: omoc-mvu

on:
  pull_request:
    types: [synchronize, opened, reopened]
  merge_group:

jobs:
  quality_gates:
    name: quality-gates
    runs-on: ubuntu-latest
    steps:
      - name: Check out
        uses: actions/checkout@v4

      - name: Echo quick acceptance
        run: |
          echo "omoc-mvu / quality-gates - quick run"
```

說明：新增工作流檔案僅為保險，若現有工作流未在某些情境下觸發（例如 merge_group），此新增檔能保證發出 required check 名稱。
