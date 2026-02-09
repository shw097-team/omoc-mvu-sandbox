# Phase3 回歸修補報告（自動產出）

時點: 2026-02-08T18:14:25Z (UTC)

目標
- 找出 PR #9（head SHA: 28bbb54c3...）上導致 ruleset 顯示 "Expected — Waiting for status to be reported" 的回歸原因。
- 以「最小改動」修補，讓 ruleset 的 required status checks 真正被回報。

安全與限制
- 永久禁止任何真實交易/下單/資金操作（已檢查 repo，無相關程式）。
- 只允許修改清單內的檔案：.github/workflows/**（已修改）、其他目錄未變更。

摘要
- 觀察到 ruleset (id: 12556392, name: "omoc-mvu:main") 要求的 required checks 為:
  - "Validate SSOT Structure"
  - "Check Documentation Links"
  - "omoc-mvu / quality-gates"
- 原始 workflow job.name 多處使用 `quality-gates`（不含前綴 `omoc-mvu / `），導致 ruleset 中的字串 `omoc-mvu / quality-gates` 無法在 check-runs 中精確匹配，造成 ruleset 顯示 "Expected — Waiting for status to be reported"。
- 最小修補：調整 job.name 為 ruleset 所需的精確字串 `omoc-mvu / quality-gates`（變更僅限 job.name，並只在產生該 required check 的 workflow 中修改）。

已產出之證據
- required_checks.json
- checks_by_sha_matrix.json
- workflow_inventory.md
- patch_summary.md
- 本 README.md
- ruleset_12556392.json (原始 ruleset 抓取回傳)

下一步（驗收）
1. 重新觸發 PR #9 的相關 workflow runs（可用 gh actions rerun 或在 GitHub UI 按 Re-run）。
2. 重新抓取 PR head SHA 的 check-runs，並確認 checks_by_sha_matrix.json 中 `omoc-mvu / quality-gates` 的 matches 變為 true。
3. 若仍有缺項，再進行單一最小改動（例如：加入 merge_group trigger、移除導致 skip 的 if/paths），每輪僅一項改動。

撤銷方式
- 若需回退：在本地 checkout 原始檔案或用 git restore/checkout 回復 .github/workflows/*.yml。

聯絡人
- 自動產出代理: Sisyphus（omoc-mvu Phase3 指揮）
