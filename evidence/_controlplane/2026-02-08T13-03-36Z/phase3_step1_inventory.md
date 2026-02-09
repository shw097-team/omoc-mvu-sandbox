# Phase3 Step1 Inventory

時間 (UTC): 2026-02-08T13:03:36Z

目標：針對 repository 中 .github/workflows/omoc-mvu-quality-gates.yml 檔案，產出可審計的事實清單（不修改任何檔案）。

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

4) 差異與最小修補建議（只提出，不動手）

- 差異說明（精簡）：
  - 目標字串 `omoc-mvu / quality-gates` 為「workflow name」與「job.name」在 GitHub Actions runtime 中組合後的呈現形式（格式："<workflow name> / <job.name>"）。
  - 在檔案中，workflow name 為 `omoc-mvu`（位於檔案首），job.name 為 `quality-gates`，因此 runtime check-run 名稱會是 `omoc-mvu / quality-gates`，與期望的檢核顯示相符，但 literal 的 jobs.quality-gates.name 欄位並不等於該完整字串。

- 最小修補建議（選項式，請選一）：
  1. 不做程式碼修改（推薦）：若驗收條件是「在 GitHub 的 Check Runs 中看到名稱 `omoc-mvu / quality-gates`」，目前設定已滿足（因為 runtime 為 `<workflow name> / <job.name>`）。因此無需變更代碼，只需以 runtime check-run 名稱作為驗收判準。
  2. 若驗收明確要求 jobs.quality-gates.name 欄位 literal 就必須等於 `omoc-mvu / quality-gates`（不建議）：可將該 job 的 name 改為 `omoc-mvu / quality-gates`。示例修改（僅示意，請勿直接套用）：

```yaml
jobs:
  quality_gates:
    name: "omoc-mvu / quality-gates"
    # ...
```

    - 風險與副作用：這會造成 runtime check-run 名稱變為 `omoc-mvu / omoc-mvu / quality-gates`（因 workflow name 仍為 `omoc-mvu`），會產生重複且不美觀的顯示；因此通常不建議採用。

  3. 若堅持 literal 比對，建議替代做法是修改驗收邏輯（automation）以比對 runtime check-run 名稱（`<workflow name> / <job.name>`），而非比對 jobs.quality-gates.name 的欄位。

---

附註：本檔案僅為事實盤點與建議，不包含任何程式碼修改。所有原始片段已自 repo 中讀取並逐字複製入上方內容，可作為可審計證據。
