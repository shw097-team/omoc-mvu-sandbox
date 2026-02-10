# Phase 3.6 Skills Supply Chain - 計畫卡

UTC: 20260210T053239Z

目的：為 Phase 3.6 Step2~Step6 做初始化準備，列出預期產物與驗收證據清單，並引用 SSOT anchors 以便可回溯。

必備 checks（名稱不可更動）：
- skills-supplychain / pinact|zizmor|scorecard

引用（SSOT 錨點與來源位置，請使用此清單做為 single-source-of-truth）：
- OMOCMVU-RB-SKILLS-SUPPLYCHAIN -> _ssot/omoc-mvu-pack.md:685
- OMOCMVU-WI-SKILLS-SUPPLYCHAIN -> _ssot/omoc-mvu-pack.md:826
- OMOCMVU-REF-SKILLS-SC-TOOLING -> _ssot/omoc-mvu-pack.md:3297
- OMOCMVU-REF-SKILLS-SC-FLOW -> _ssot/omoc-mvu-pack.md:3312
- OMOCMVU-REF-SKILLS-SC-ACCEPTANCE -> _ssot/omoc-mvu-pack.md:3326
- OMOCMVU-REF-SKILLS-SC-LAYOUT -> _ssot/omoc-mvu-pack.md:3339

（以上 anchors 來源為：_ssot/omoc-mvu-pack.md。另有 duplicate 副本位於 docs/reference/SOURCE_OMOC-MVU_Package_v0.2.0-r1_VERBATIM.md）

Step2 - Tooling & Scaffolding
- 預期產物：建立或驗證 tooling 清單、CI 檔案範本、以及用於 skills-supplychain gate 的執行腳本樣板。
- 驗收證據：
  - evidence 檔案（1:1）指向 tooling 產出
  - CI/runner 可以被 skills-supplychain 檢查呼叫（模擬/接口契約）
- 參考 anchors：OMOCMVU-REF-SKILLS-SC-TOOLING (_ssot/omoc-mvu-pack.md:3297)、OMOCMVU-RB-SKILLS-SUPPLYCHAIN (_ssot/omoc-mvu-pack.md:685)、OMOCMVU-REF-SKILLS-SC-FLOW (_ssot/omoc-mvu-pack.md:3312)、OMOCMVU-WI-SKILLS-SUPPLYCHAIN (_ssot/omoc-mvu-pack.md:826)

Step3 - Flow Implementation
- 預期產物：實作 Step Flow 的腳本/runner（至少模擬 run），並產生可供驗收的 artifact。
- 驗收證據：
  - flow run logs 放置於 evidence/_acceptance/<UTC>/phase36_skills_supplychain/logs/
  - flow run exit code 與 summary report
- 參考 anchors：OMOCMVU-REF-SKILLS-SC-FLOW (_ssot/omoc-mvu-pack.md:3312)、OMOCMVU-REF-SKILLS-SC-ACCEPTANCE (_ssot/omoc-mvu-pack.md:3326)、OMOCMVU-WI-SKILLS-SUPPLYCHAIN (_ssot/omoc-mvu-pack.md:826)

Step4 - Acceptance Criteria Mapping
- 預期產物：把 acceptance 規則與每一個 gate 的『必備證據路徑』作 1:1 mapping（JSON/YAML 形式），並產出驗收命令範例。
- 驗收證據：
  - acceptance mapping 檔案放入 evidence 目錄
  - 可執行的 acceptance 檢查樣例（本地模擬通過）
- 參考 anchors：OMOCMVU-REF-SKILLS-SC-ACCEPTANCE (_ssot/omoc-mvu-pack.md:3326)、OMOCMVU-RB-SKILLS-SUPPLYCHAIN (_ssot/omoc-mvu-pack.md:685)

Step5 - Layout 確認與檔案約定
- 預期產物：確認 repository 中必要 path 與檔案佈局（如 evidence 目錄結構），並在 docs 中建立參考指引。
- 驗收證據：
  - layout契約清單（對照 OMOCMVU-REF-SKILLS-SC-LAYOUT）
  - 所有 required paths 在 git diff 中可見於 evidence/_acceptance/<UTC>/phase36_skills_supplychain/**
- 參考 anchors：OMOCMVU-REF-SKILLS-SC-LAYOUT (_ssot/omoc-mvu-pack.md:3339)、OMOCMVU-WI-SKILLS-SUPPLYCHAIN (_ssot/omoc-mvu-pack.md:826)

Step6 - Scorecard & Gate Decisions（pinact / zizmor / scorecard）
- 預期產物：scorecard 格式定義、sample verdict report、以及至少一個 gate 的模擬裁決輸出。
- 驗收證據：
  - scorecard sample 存於 evidence 目錄
  - verdict report 放於 logs/
  - required checks 被標記為 skills-supplychain / pinact|zizmor|scorecard
- 參考 anchors：OMOCMVU-RB-SKILLS-SUPPLYCHAIN (_ssot/omoc-mvu-pack.md:685)、OMOCMVU-REF-SKILLS-SC-ACCEPTANCE (_ssot/omoc-mvu-pack.md:3326)、OMOCMVU-WI-SKILLS-SUPPLYCHAIN (_ssot/omoc-mvu-pack.md:826)

驗收（機械化檢核）清單：
1) git diff --name-only 只允許出現：
   - evidence/_acceptance/20260210T053239Z/phase36_skills_supplychain/**（含 logs）
   - evidence_index.md
2) plan.md 內必須能搜尋到並列出上述 anchors（逐條列出命中行號）——見本計畫上方的引用清單。

備註：所有步驟均遵循 RUNBOOK Phase 3.6（ANCHOR:OMOCMVU-RB-SKILLS-SUPPLYCHAIN）、參考文件 docs/reference/Skills_Supply_Chain.md（若缺則以 _ssot/omoc-mvu-pack.md 為 SSOT，見 ANCHOR:OMOCMVU-REF-SKILLS-SC-FLOW、ANCHOR:OMOCMVU-REF-SKILLS-SC-ACCEPTANCE、ANCHOR:OMOCMVU-REF-SKILLS-SC-TOOLING、ANCHOR:OMOCMVU-REF-SKILLS-SC-LAYOUT）、以及 WI：docs/wi/WI_OMOC-MVU_Acceptance_Checklist.md（ANCHOR:OMOCMVU-WI-SKILLS-SUPPLYCHAIN）。
