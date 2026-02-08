# SSOT vs 現有 Workflows 對照表

Timestamp: 2026-02-08T16:50:02Z

目的：逐項比對 SSOT（_ssot/omoc-mvu-pack.md v0.2.0-r1）中對 workflow 的要求，與本 repo 目前各 workflow（列出）之實際實作差異，並給出短期建議（HITL / patch）。

被比對檔案：
- .github/workflows/omoc-mvu-quality-gates.yml (existing full)
- .github/workflows/omoc-mvu-quality-gates-minimal.yml (minimal noop)
- .github/workflows/omoc-mvu-quality-gates-ssot.yml (new SSOT file, PR #8)
- .github/workflows/omoc-mvu-quality-gates-trigger.yml (trigger helper)
- .github/workflows/ci.yml
- .github/workflows/omoc-sentinel.yml

比對欄位說明：按照 SSOT 要求的核心欄位逐條列出（name / on / permissions / concurrency / router / quality_gates / environment / acceptance / evidence / workflow_dispatch / Fail-Closed 行為 / HITL 前置）。

1) name
- SSOT 要求：workflow name 固定為 `omoc-mvu`。
- 現況：所有主要 workflow（existing full, minimal, ssot, trigger）均以 `name: omoc-mvu` 或等效命名。差異：無。

2) on (triggers)
- SSOT 要求：同時支援 `pull_request` 與 `merge_group(types:[checks_requested])`。
- 現況：
  - omoc-mvu-quality-gates.yml：有 pull_request、merge_group、workflow_dispatch — OK
  - minimal.yml：有 pull_request 與 merge_group(types: [checks_requested]) — OK
  - omoc-mvu-quality-gates-ssot.yml (new)：有 pull_request、merge_group(types:[checks_requested]), workflow_dispatch inputs — OK
  - trigger.yml / ci.yml / omoc-sentinel.yml：視用途有不同 triggers（需避免重複產生同名 check-run）。

差異與風險：多個 workflow 監聽相同事件且使用相同 workflow.name + job.name 可能造成 duplicate check-runs 或 required checks ambiguous。SSOT 要求 deconfliction（plan 已建議 HITL: disable or narrow old workflows）。

3) permissions
- SSOT 要求：合理最小權限（contents: read, actions: read, checks: write, deployments: write 等）。
- 現況：full / minimal / ssot.yml 均設了 contents/actions/deployments 權限；新 ssot 增加 checks: write。差異：minor — OK.

4) concurrency
- SSOT 要求：避免競爭導致 pending，使用 group key 包含 workflow + PR/merge_group head sha。
- 現況：existing full 和 new ssot 實作 concurrency（group key 有小差別）。差異：acceptable; 建議統一 group key 表達式（plan 建議已含）。

5) jobs.router（必須存在且 Fail-Closed）
- SSOT 要求：router job 負責判定 needs_upgrade_gate、target_environment、dispatch_profile；在 merge_group 情境必須可讀取 `.omoc/router_decision.json`；若需要 omoc-advanced 而缺失保護設定或 router_decision.json，必須 Fail-Closed（exit non-zero）。
- 現況：
  - omoc-mvu-quality-gates.yml（existing full）：有 router job 且包含 decision file 讀取、PR label 支援、以及 Fail-Closed 檢查環境 required_reviewers+prevent_self_review（行為符合 SSOT）。
  - minimal.yml：沒有 router job（noop），僅提供 quality_gates job → 用於測試，但非 SSOT 完整實作。
  - omoc-mvu-quality-gates-ssot.yml（new）：已新增 router job，實作了 reading .omoc/router_decision.json、merge_group 缺檔直接 exit 1 (Fail-Closed)，並輸出 router outputs — 符合 SSOT 要求。

差異與風險：現有 full workflow 已接近 SSOT；風險在於多份 workflow 同時存在且 router 行為不一致（例如 fallback policy）。計畫已要求 strict Fail-Closed 且把 router_decision.json 視為 HITL precondition。

6) jobs.quality_gates
- SSOT 要求：needs: router；environment 使用 router outputs；執行 acceptance 腳本（fail-closed 若腳本缺失或失敗）；上傳 evidence（verdict.json, evidence_bundle.tgz, evidence_index.md）。
- 現況：
  - existing full workflow：有 quality_gates job，使用 environment、執行 acceptance 並上傳 artifact（evidence/_acceptance/），但 evidence triplet 需檢查格式/路徑是否完全符合 Evidence Contract（docs/reference/Evidence_Contract.md）。
  - minimal.yml：quality_gates noop，不產生完整 evidence。
  - new ssot.yml：quality_gates job 呼叫 scripts/acceptance_local.sh，pack evidence 至 evidence/_acceptance/<UTC> 並上傳 artifact — 初步符合，但需要確認 acceptance script 會產出完整 triplet 並放在預期路徑。

差異與風險：acceptance script 行為需驗證（WI 要求），現有 evidence 檔案已在 evidence/ 目錄但需檢查 triplet completeness（見待辦 t6）。

7) environment / Fail-Closed environment checks
- SSOT 要求：如果 target_environment == omoc-advanced，router 必須 REST 檢查 environment protections (required_reviewers present and prevent_self_review=true)；若檢查失敗 workflow 必須 fail。
- 現況：existing full 和 new ssot.yml 均實作了該 REST 檢查步驟（existing 使用 curl + python 检验），符合 SSOT。差異：無。

8) evidence（產出與上傳）
- SSOT 要求：每次 acceptance 必須產出 Evidence Triplet（verdict.json, evidence_bundle.tgz, evidence_index.md），並 archive 到 evidence/_acceptance/<UTC>/；同時產生 gate_report.json（_ci 位置可選）。
- 現況：existing full workflow 品質較高，upload-artifact targets evidence/_acceptance/. New ssot pack evidence and upload as artifact. 但需確認 evidence_index.md 與 verdict.json 的 schema 是否完全符合 docs/reference/Evidence_Contract.md（這是 t6 的工作）。

9) workflow_dispatch inputs
- SSOT 要求：支持 force_needs_upgrade_gate, force_target_environment 等 overrides。
- 現況：all three (existing full, new ssot) include workflow_dispatch inputs — OK.

10) Required checks / naming (omoc-mvu / quality-gates)
- SSOT 要求：UI 上應顯示 required check 名稱 precisely `omoc-mvu / quality-gates`（由 workflow.name + job.name 組成）。
- 現況：PR runs for PR #8 show `omoc-mvu / quality-gates` — PASS. Risk: duplicate check-run from multiple workflows may confuse branch protection; plan requires deconfliction (HITL: disable older workflows or narrow triggers).

11) Merge Queue (merge_group) behavior
- SSOT 要求：merge_group runs must trigger workflow and router must derive environment for merge_group (cannot rely on PR labels) — often requires `.omoc/router_decision.json` or other repo-contained source.
- 現況：workflows declare merge_group triggers. However during PR verification no merge_group run observed — likely due to repo lacking Merge Queue or not added to queue. This is recorded as TEMP_CLOSED in verifier_result. SSOT mandates Merge Queue precondition (RUNBOOK Phase0) — admin action required.

短期建議（為了完成 single-file rollout 並符合 SSOT）
1. HITL: admin should disable or narrow older workflows that might emit the same check name (recommended: disable older workflows in Actions UI before merging SSOT file). Document screenshot in evidence.
2. HITL: confirm Merge Queue availability (repo must be in an organization) and add PR to Merge Queue to generate merge_group runs for verification; or provide an org admin to simulate merge_group runs.
3. Create / commit `.omoc/router_decision.json` as a separate PR (if the repository owner prefers automated merge_group advanced gating). Plan currently treats this as HITL precondition; create PR only with explicit authorization.
4. Validate acceptance script output against Evidence Contract (scripts/acceptance_local.sh must produce verdict.json, evidence_bundle.tgz, evidence_index.md). This is next work item (t6).

結論
- 功能覆蓋度：現有 full workflow 與新 SSOT workflow 均已包含大部分 SSOT 要求（router、fail-closed environment checks、workflow_dispatch inputs、quality_gates acceptance與artifact upload）。
- 主要缺口：Merge Queue activation / merge_group run observation 與 deconfliction（多 workflow 可能產生 duplicate check-run）。兩者均為 HITL / admin 操作或為額外 repo content change（.omoc/router_decision.json）。

下一步：
- 完成 t1（本文件），並在 evidence 中記錄（已新增）。
- 接著根據 TODO 清單執行：t3（產生差異 patch 與回退說明）、t5（完成 merge_group 驗證或記錄 TEMP_CLOSED 並生成 remediation steps）、t6（產出最終對齊報告）。
