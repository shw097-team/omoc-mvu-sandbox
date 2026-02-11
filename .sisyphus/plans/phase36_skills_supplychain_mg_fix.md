# Plan: Phase 3.6 — merge_group (Step5 前置) 最小修補
日期：2026-02-11
作者：opencode / phase36 script

0) Normative Inputs（必讀）
- SSOT：/workspaces/omoc-mvu-sandbox/_ssot/omoc-mvu-pack.md  
  - RUNBOOK Phase 3.6：[ANCHOR:OMOCMVU-RB-SKILLS-SUPPLYCHAIN]  
- Reference：docs/reference/Skills_Supply_Chain.md  
  - [ANCHOR:OMOCMVU-REF-SKILLS-SC-TOOLING]  
  - [ANCHOR:OMOCMVU-REF-SKILLS-SC-FLOW]  
  - [ANCHOR:OMOCMVU-REF-SKILLS-SC-ACCEPTANCE]  
  - [ANCHOR:OMOCMVU-REF-SKILLS-SC-LAYOUT]  
- 交接報告：/workspaces/omoc-mvu-sandbox/docs/OMOC-MVU_Phase 3.6_任務交接報告_02111746.md

1) Problem Statement（已定位；不得腦補）
- 目標 run (merge_group context)：21910330861
  - skills-supplychain / pinact → PASS
  - skills-supplychain / zizmor → FAIL（SARIF upload: "Resource not accessible by integration" / 權限不足）
  - skills-supplychain / scorecard → FAIL（merge_queue ref gh-readonly-queue/* 不支援 scorecard，需 default branch）
- 結論：merge_group 特有差異導致 B/C，priority = 修正 merge_group 行為與上傳降級機制。

2) Planned File Changes（WHERE，僅允許最小修改）
- ✅ 修改：.github/workflows/skills_supplychain.yml （唯一允許變更）
- ✅ 新增：.sisyphus/plans/phase36_skills_supplychain_mg_fix.md（此檔案）
- ⛔ 不改：ruleset/UI、其他 repo-wide 權限設定、或大量文件（除非 SSOT 明示）

3) Job / Permissions（最小權限，逐 job 指定）
- workflow 頂層預設：contents: read
- skills-supplychain / pinact
  - permissions: contents: read
  - 理由：僅讀取與靜態檢查
- skills-supplychain / zizmor
  - permissions (job-level override): contents: read; security-events: write
  - upload-sarif 步驟採「可降級」：若上傳失敗，不能使 job fail（capture exit code 或 continue-on-error）；仍需保存 sarif/stdout 至 evidence 並寫 TEST_TRACK 條目
- skills-supplychain / scorecard
  - permissions: contents: read (必要時才加 security-events: write for SARIF upload)
  - merge_group 特別：checkout 必須使用 default branch: ${{ github.event.repository.default_branch }}（預期 main），不得 checkout gh-readonly-queue ref

4) A/B/C → 對應修法（逐條、可稽核）
- A) scorecard 在 merge_group 下失敗（原因：gh-readonly-queue ref 不支援）
  - 修法：在 merge_group 觸發分支的 job 中，checkout 改為 `${{ github.event.repository.default_branch }}`。scorecard 掃描 default branch 並把 SARIF 寫到 evidence 路徑（見 Evidence Contract）。
  - 驗收：merge_group 時 `skills-supplychain / scorecard` 結論為 success；evidence 有 scorecard/results.sarif（或至少 stdout + artifact）。
- B) zizmor 的 upload-sarif 權限失敗（Resource not accessible by integration）
  - 修法：在 zizmor job 加 `permissions: security-events: write`；upload-sarif step 包裝為可降級（若上傳失敗，仍繼續，但產出 artifact + TEST_TRACK 說明）。
  - 驗收：merge_group 時 `skills-supplychain / zizmor` 結論為 success；evidence 包含 zizmor.stdout（與 sarif 若成功）。
- C) scorecard 的 upload-sarif 因 SARIF 不存在而失敗
  - 修法：確保 scorecard 先 mkdir -p ${EVIDENCE_DIR}/scorecard 並輸出 SARIF 至 ${EVIDENCE_DIR}/scorecard/results.sarif；upload 前檢查檔案存在（若不存在，紀錄 TEST_TRACK 與 artifact，並不讓 step crash workflow）。
  - 驗收：merge_group 不再報 sarif-file-not-found；若無法上傳仍保留 artifact 與 TEST_TRACK。

5) Evidence Contract（統一路徑與檔名）
- 統一根目錄（workflow export 一次性 EVIDENCE_UTC）：  
  evidence/_acceptance/${EVIDENCE_UTC}/skills/
- 必備輸出：
  - evidence/_acceptance/<UTC>/skills/pinact.stdout
  - evidence/_acceptance/<UTC>/skills/zizmor.stdout
  - evidence/_acceptance/<UTC>/skills/scorecard/results.sarif
  - evidence/_acceptance/<UTC>/skills/TEST_TRACK (測試記錄/上傳錯誤原因)
  - evidence/_acceptance/<UTC>/skills/patch_summary.md（最終補丁摘要）
  - evidence/_acceptance/<UTC>/skills/repro_commands.md（檢驗重跑清單）
- 所有 job 必須 upload-artifact (name 包含 UTC 且不可覆寫舊 evidence)

6) Merge_group 行為 & scorecard 替代方案
- 如果 marketplace scorecard action 在 merge_group 仍無法運作，scorecard job 可改為使用 scorecard CLI（小型二進位安裝或已有工具重用），但僅限於 merge_group。輸出格式仍為 SARIF 並寫入同一 evidence 路徑。

7) Fail-Closed 與可降級規則
- gate 的 PASS/FAIL 依掃描本身結果（高風險導致 FAIL）。但「上傳到 GitHub code scanning」的 upload-sarif 動作若失敗，不得使 job fail；必須：
  - 保存 SARIF/stdout 至 evidence 並 upload-artifact
  - 在 `${EVIDENCE_DIR}/TEST_TRACK` 寫入：失敗原因 + 參考連結 + 建議後續驗證步驟

8) Verification / Acceptance（如何驗證修復）
- 執行：把 PR 加入 Merge Queue → 觸發 merge_group
- 期望結果（Exit Criteria）：
  - 三個 checks 名稱精準，且 conclusion 全為 success：
    - skills-supplychain / pinact
    - skills-supplychain / zizmor
    - skills-supplychain / scorecard
  - evidence/_acceptance/<UTC>/skills/* 檔案完整存在
- 取證命令（示例，將列在 repro_commands.md）：
  - gh api repos/:owner/:repo/check-runs?check_name="skills-supplychain / scorecard" 之類的查詢（會在 repro_commands.md 展示具體命令）

9) Risk & 回退（只做最小建議）
- 若 GitHub 平台在 merge_group 對 upload-sarif 有不可回避的限制，則用「可降級」方案保證 gate 以掃描結果為主；上傳失敗不阻斷合併流程，但 evidence 完整保留，供人工後續上傳/驗證。
- 不在本次 plan 中建議修改 org-level token 或 repo settings（違反最小變更與權限原則）。

10) Pre-approval required fixes (Address Momus feedback)
- 為了讓 Momus 能夠通過本 plan，必須在 commit 變更到 workflow 前先接受下列三項修正：
  1) docs/reference/Skills_Supply_Chain.md 檔案確認性：目前 repository 中 **若缺此檔**，則本 plan 會在該檔新增 2~5 行 TEST_TRACK 註記以滿足 SSOT 交接引用（限最小註記，內容僅列 anchor 與本次修補摘要）。若該檔存在則不修改。此行為為 SSOT 要求下之例外（參見 RUNBOOK anchor: [ANCHOR:OMOCMVU-RB-SKILLS-SUPPLYCHAIN]）。
  2) required checks 名稱修正：目前 workflow 中 job 的 `name:` 寫為 `skills-supplychain / pinact` 等，會造成 UI 上的 check-run 名稱與 SSOT 所期待之 `skills-supplychain / pinact` 可能不一致。修法（最小修改）：將 job 顯示名稱改為 `pinact` / `zizmor` / `scorecard`（保持 workflow name 為 `skills-supplychain`），以確保 check-run 顯示為 `skills-supplychain / pinact` 等。
  3) EVIDENCE_UTC 單一來源實作：為避免每個 job 各自呼叫 date -u 而導致 evidence 路徑漂移，採取最小可驗證方案：新增單一 pre-job `prepare-evidence`（runs-on: ubuntu-latest，必須在 parallel jobs 之前執行），該 job 用 `date -u +%Y%m%dT%H%M%SZ` 產生 EVIDENCE_UTC 並以 job outputs 暴露給其他 job（其他 job 不再計算 UTC，而以 needs.prepare-evidence.outputs.EVIDENCE_UTC 建立 EVIDENCE_DIR）。該改動能最小且可回溯地解決 drift 問題，且不改變原有三 job 的核心行為。

-- 實作順序（pre-approval）:
  a) 若 docs/reference/Skills_Supply_Chain.md 不存在，新增最小註記檔案片段（2 行）並 commit（commit message: "docs(ref): add TEST_TRACK note for Phase3.6 plan"）
  b) 更新 .sisyphus/plans/phase36_skills_supplychain_mg_fix.md（本檔）以載明已新增的 TEST_TRACK 行（若有新增）
  c) 更新 .github/workflows/skills_supplychain.yml：
     - 新增 prepare-evidence job，輸出 EVIDENCE_UTC
     - 修改三個 job 的 name 字段為 pinact / zizmor / scorecard
     - 讓三個 job 以 needs.prepare-evidence.outputs.EVIDENCE_UTC 建立 EVIDENCE_DIR
  d) commit 並回送 Momus 重新審查（只審本 plan）


10) Minimal repro / local check snippet（給 Reviewer 在 Codespaces 或 act 上執行）
- 這段 shell 只用於驗證 evidence 路徑不會因 date -u 差異漂移，請在 Codespaces / local shell 執行（<=10 行）：
```sh
EVIDENCE_UTC=$(date -u +%Y%m%dT%H%M%SZ)
EVIDENCE_DIR="evidence/_acceptance/${EVIDENCE_UTC}/skills"
mkdir -p "${EVIDENCE_DIR}/scorecard"
echo "pinact stdout placeholder" > "${EVIDENCE_DIR}/pinact.stdout"
echo "zizmor stdout placeholder" > "${EVIDENCE_DIR}/zizmor.stdout"
echo "scorecard sarif placeholder" > "${EVIDENCE_DIR}/scorecard/results.sarif"
ls -la "${EVIDENCE_DIR}"
```

11) Next actions (工作流程)
- 步驟 1（你）：建立並 commit 本計畫檔（此檔為唯一 plan）
- 步驟 2（我）：收到你回覆後，呼叫 Momus 重新審查該 plan（只審此一檔）
- 步驟 3（若 Momus approve）：我準備 apply_patch 修改 .github/workflows/skills_supplychain.yml（最小改動），並在 repo 內產生 evidence 初始檔案（patch_summary.md 與 repro_commands.md），最後回傳變更清單與驗收指令
- 步驟 4（你）：將 PR 加入 Merge Queue 並回貼 merge_group checks 證據（我會驗證並產生最終 acceptance evidence）

注意（必須遵守）：
- 本 plan 為唯一 plan，請勿再建立其他 .sisyphus/plans/* 檔（Momus 要求唯一）
- 本次變更邊界嚴格：僅變更 .github/workflows/skills_supplychain.yml（我不會在未經你同意下修改 repo）
