目標
- 針對 PR #28 (repo: Spartoi-development-team/omoc-mvu-sandbox) 完成 Phase 3.6 Skills Supply Chain 的取證、最小修補、重跑與最終裁決流程，並將所有證據收集於 repository 的 evidence/_acceptance/20260211T090314Z/phase36_skills_supplychain 下。

取證清單
- PR metadata: diagnostics/pr_meta.json
- PR head SHA: diagnostics/pr_head_sha.txt
- Check runs list: diagnostics/pr_checkruns.json + diagnostics/pr_checkruns.jq.txt
- Workflow runs: diagnostics/workflow_runs.json
- Jobs per run: diagnostics/run_jobs.<run_id>.json
- Code scanning alerts: diagnostics/code_scanning_alerts.json (若可取得)

修補策略（Fail-Closed 原則）
- 僅在證據指向的根因上進行最小變更，改動範圍限制為 PR head branch，且不變更 main、repo 設定或 secrets。
- 常見修補措施：
  1) pinact action -> 使用 suzuki-shunsuke/pinact-action@40-hex（不可 partial）並將模式改為 check-only
  2) scorecard SARIF upload -> 只在相關 job 加最小 job-level permissions (security-events: write, contents: read)
  3) zizmor inputs mismatch -> 修正 inputs 對齊 action.yml

重跑策略
- 於 PR head branch 上 commit 最小修補，push 後等待以下三個 required checks 通過：
  - skills-supplychain / pinact
  - skills-supplychain / zizmor
  - skills-supplychain / scorecard
- 下載各 workflow run logs (遵循 GitHub API 302 redirect，並立刻跟隨下載 zip，存於 logs/run<run_id>.zip)

證據路徑規格
- evidence/_acceptance/20260211T090314Z/phase36_skills_supplychain/{diagnostics,logs,skills}/...
  - diagnostics: JSON/jq extracts
  - logs: run<run_id>.zip、解壓後的 stdout/SARIF
  - skills: individual gate stdout/SARIF (e.g., skills/pinact.stdout)

Fail-Closed 準則
- 若缺少任何必需證據或遇到權限不足（403），中止並回報「缺哪個 endpoint、需要哪個 fine-grained 權限」，結果為 TEMP_CLOSED。
- 嚴禁使用 placeholder 當證據；所有證據必須是真實從 GitHub API / workflow logs 中取得的檔案。

rerun-only 指令清單
- gh api repos/Spartoi-development-team/omoc-mvu-sandbox/actions/runs?head_sha=<HEAD_SHA>
- gh api repos/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/<run_id>/jobs
- gh api repos/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/<run_id>/logs  (取得 302 Location，立即 curl -L 下載)

