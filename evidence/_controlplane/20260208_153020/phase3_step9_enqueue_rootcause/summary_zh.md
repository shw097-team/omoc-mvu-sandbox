# GitHub Workflows 盤點報告

**掃描時間**: 2026-02-08T15:30:20Z  
**Repository**: Spartoi-development-team/omoc-mvu-sandbox  
**分支**: main  
**PR**: #2

---

## 一、Workflow 檔案清單

發現 **2** 個 workflow 檔案：

1. `.github/workflows/omoc-mvu-quality-gates.yml`
2. `.github/workflows/ci.yml`

---

## 二、Workflows 解析摘要

### Workflow 1: `omoc-mvu-quality-gates.yml`

- **Workflow 名稱**: `omoc-mvu`
- **觸發事件**: 
  - `pull_request` (types: opened, synchronize, reopened, ready_for_review)
  - `merge_group` ✅ **包含 merge_group**
  - `workflow_dispatch` (支援手動觸發)
  
- **Jobs**:
  1. **router** (job_id: `router`, job_name: `router`)
     - 無 quality 關鍵字
  2. **quality_gates** (job_id: `quality_gates`, job_name: `quality-gates`)
     - ✅ **包含 'quality' 關鍵字**
     - ⚠️ **產生 check-run 名稱**: `omoc-mvu / quality-gates`
     - 說明: GitHub Actions 在執行時會將 workflow name 與 job name 組合成 check-run 名稱，格式為 `<workflow_name> / <job_name>`

### Workflow 2: `ci.yml`

- **Workflow 名稱**: `OMOC-MVU CI`
- **觸發事件**:
  - `push` (branches: **)
  - `pull_request` (branches: main)
  - ❌ **不包含 merge_group**
  
- **Jobs**:
  1. **ssot-validation** (job_id: `ssot-validation`, job_name: `Validate SSOT Structure`)
     - 無 quality 關鍵字
  2. **link-check** (job_id: `link-check`, job_name: `Check Documentation Links`)
     - 無 quality 關鍵字

---

## 三、'quality-gates' 字串搜尋結果

### 搜尋統計
- **總匹配次數**: 246 次
- **涉及檔案數**: 89 個檔案

### 關鍵位置

#### 1. **原始碼 (Workflow 定義)**
- **檔案**: `.github/workflows/omoc-mvu-quality-gates.yml`
- **行號**: 134
- **內容**: `name: quality-gates`
- **說明**: 這是 job name 的定義，執行時會產生 check-run 名稱 `omoc-mvu / quality-gates`

#### 2. **文件引用** (67 次)
位於以下文件：
- `_ssot/omoc-mvu-pack.md` (34 次)
- `docs/runbook.md` (2 次)
- `docs/blueprint.md` (5 次)
- `docs/reference/Hybrid_Model_Dispatch.md` (5 次)
- `docs/reference/Web_Evidence_Appendix.md` (17 次)
- `docs/reference/GitHub_ControlPlane_Appendix.md` (1 次)
- `docs/runbook/RUNBOOK_OMOC-MVU_Delivery.md` (2 次)
- `docs/trigger-omoc-quality-gates.md` (1 次)

這些文件中一致引用 `omoc-mvu / quality-gates` 作為預期的 required check 名稱。

#### 3. **證據檔案** (175 次)
- **目錄**: `evidence/_controlplane/*/`
- **內容**: 包含多個階段的驗收證據：
  - 20260208T135730Z/phase3_step6_unblock_quality_gates_and_mq/
  - 2026-02-08T13-40-00Z/phase3_step4_fix_ruleset_and_mq/
  - 2026-02-08T13-20-00Z/phase3_step3_fixloop/
  - 2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/
  - 20260208T133630Z/phase3_step5_mq_reverify/
  - 2026-02-08T13-03-36Z/phase3_step1_inventory/
  - 2026-02-08T13-12-00Z/phase3_step2_runtime_checks/
  - 2026-02-08T12-54-26Z/phase3_inventory/
  - 20260208T140000Z/phase3_step6_unblock_quality_gates_and_mq/
  - 20260208T144800Z/phase3_step8_enqueue_forensics/
- **說明**: 歷史驗收流程中產生的 workflow runs、job 分析、ruleset 檢查、merge queue 調查等證據

---

## 四、Check-Run Context 產生者

能夠產生 check-run context 的 job：

| Workflow | Job ID | Job Name | Check-Run 名稱 |
|----------|--------|----------|----------------|
| omoc-mvu | quality_gates | quality-gates | **omoc-mvu / quality-gates** |

**說明**:
- GitHub Actions 中，check-run 的名稱由 workflow name 和 job name 組合而成
- 格式: `<workflow_name> / <job_name>`
- 雖然 workflow 檔案中 `jobs.quality_gates.name` 寫的是 `quality-gates`
- 但執行時會自動組合成 `omoc-mvu / quality-gates`
- 這個名稱會出現在 GitHub PR 的 "Checks" 標籤中
- 可被 Branch Protection Rules 或 Merge Queue 的 required checks 引用

---

## 五、重要發現

1. **僅有一個 workflow 支援 merge_group**: 
   - `omoc-mvu-quality-gates.yml` 包含 `merge_group` 觸發
   - `ci.yml` **不支援** merge_group

2. **Check-Run 名稱格式說明**:
   - Ruleset 或 Branch Protection 中的 required checks 應使用完整名稱 `omoc-mvu / quality-gates`
   - 或僅使用 job name `quality-gates` (取決於 GitHub UI 的來源選擇方式)

3. **歷史證據顯示**:
   - 曾經存在 Ruleset 配置問題：required check 來源設為 "Any source" 而非 "GitHub Actions"
   - 多次驗收流程嘗試確認 PR 線與 merge_group 線的 quality-gates job 是否成功執行
   - 證據檔案記錄了修正過程與驗收標準

---

## 輸出檔案路徑

所有結果已輸出至以下位置：

```
evidence/_controlplane/20260208_153020/phase3_step9_enqueue_rootcause/
├── workflows_files.json          # Workflow 檔案清單
├── workflows_parsed.json         # Workflow 結構化解析
├── quality_strings_locations.json # 'quality-gates' 字串位置
└── summary_zh.md                 # 本報告 (中文摘要)
```

---

**報告結束**
