# Phase 3.5 — Upgrade Gate (計畫檔)

目的
- 讓 Phase 3.5（Hybrid Model Dispatch 升級閘門）達到「可機械驗收」狀態。

驗收準則（機械可驗證）
- 當 needs_upgrade_gate=true 或 force_target_environment=omoc-advanced 時，對該 workflow run：
  1) workflow 執行的 job 必須 reference environment: omoc-advanced（硬綁或明確 job 指定）
  2) GET /repos/{owner}/{repo}/actions/runs/{run_id}/pending_deployments 回傳非空陣列（[] 以外）
  3) GitHub Environment 的 protection rules 必須包含 required_reviewers 並啟用 prevent_self_review，使觸發者無法自行批准
  4) 產出 evidence/_acceptance/<UTC>/ 三件：verdict.json、evidence_index.md、evidence_bundle.tgz，並計算 bundle sha256 並記錄

範疇（允許變更目錄）
- 只允許變更以下目錄：docs/**、scripts/**、.github/workflows/**、.opencode/**、.omoc/**、evidence/**。
  本計畫將把計畫檔放在 .omoc/plans/，以符合專案限制。

目前狀態（摘要）
- 已採證 run: 21822130771（event: workflow_dispatch），pending_deployments 為 []，deployments 指向 omoc-default。
- 已產出：.omoc/patches/upgrade_gate_snippet.yml（upgrade gate 片段）與 scripts/acceptance_check.sh（驗收腳本）。

風險與注意事項
- Repository 的 GITHUB_TOKEN 在本 workspace 中權限不足以執行 programmatic dispatch（gh workflow run 時出現 403），若需要自動觸發需使用具有 workflow_dispatch 權限的 PAT 或由有權限的人在 UI 觸發。
- 不在允許目錄下的檔案變更（如 src/**）不會被執行或建議。

實作步驟（受控修補迴圈）
1) 建立計畫檔（已完成，見此檔案）
2) 請 Momus 檢視本計畫檔（審核點：是否允許在 .omoc/ 檔案中放計畫，審核修補優先序與 rollback 計畫）
3) 最小變更選項（建議順序）：
   - Minimal: 修改 .github/workflows/omoc-mvu-quality-gates.yml 的 SSOT guard，使 workflow_dispatch 在沒有 FORCE inputs 時會讀取 .omoc/router_decision.json。
   - Medium: 將 .omoc/patches/upgrade_gate_snippet.yml 插入到 .github/workflows/omoc-mvu-quality-gates.yml（在 quality_gates 之前），以建立 upgrade_gate job 並指向 environment: omoc-advanced。
   - Conservative: 新增 workflow_dispatch input use_ssot 並同時插入 upgrade_gate（最保守、最明確）。
4) 每次只做一個最小變更 → 觸發 run → 執行 scripts/acceptance_check.sh --run <RUN_ID> → 若 PASS，裝袋 evidence；若 FAIL，收集 logs 並回到 step 3。

驗收收據（evidence）需求
- scripts/acceptance_check.sh 必須產出 evidence/_acceptance/<UTC>/ 下的：verdict.json（PASS/FAIL）、evidence_index.md（包含 run id、sha、event、pending_deployments 摘要、deployments 中 omoc-advanced 證據、workflow 變更檔案/行號）、evidence_bundle.tgz（包含上述檔案與 API 回應），並計算 bundle sha256，若 repo 規範有 sha256sums，將 bundle sha256 記入。

聯絡點
- 若需要我代為產出 apply_patch（但不自動 commit），或代為 commit，請在會話中授權（只需一句）。

建立者: Sisyphus automation
建立時間(UTC): 2026-02-09T13:20:00Z
