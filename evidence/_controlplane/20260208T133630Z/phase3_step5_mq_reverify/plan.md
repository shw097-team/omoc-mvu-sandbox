驗收計畫（plan.md）

定義：
- PASS：PR 線（A）與 merge_group 線（B）皆達成（quality-gates job 在 PR head SHA 與 merge_group head SHA 上均為 success；並可提供對應的 run URL 與 job URL）。
- TEMP_CLOSED：無法驗證 merge_group 線（B）因為未看到 merge_group event 的 workflow run（即 workflow_runs where event=merge_group 為空）。解除條件：使用者在 GitHub UI 將 PR 加入 merge queue，並回貼 merge_group run URL 或由我們重新偵測到該 run。該狀態為 Fail-Closed 原則下的暫時封鎖。
- FAIL：若 merge_group run 存在且 quality-gates job 結果非 success 或 job 被 skipped/未回報，且經過一次最小修補（S1/S2/S3）後仍無法解決。

步驟概述：
1) PR 線驗收（自動）：定位 PR #2（或最新 open PR），抓 head SHA、對應 pull_request event runs，檢查 job.name==quality-gates 的 conclusion。產出 pr_run_summary.json、pr_jobs_parsed.json、pr_quality_gates_proof.md。
2) merge_group 線驗收（自動 + UI 搬運）：查 workflow runs event=merge_group。若為空，標記 TEMP_CLOSED，並產出 ui_carry_enqueue.md 指示使用者如何將 PR 加入 merge queue 並回貼 merge_group run URL；若非空，抓最新 run jobs 並檢查 quality-gates 結果，產出 merge_group_proof.md 與 merge_group_jobs_parsed.json。
3) 最小修補迴圈（僅在必要時，且每次僅一個改動）：
   - S1: merge_group run 有但 quality-gates job 未回報（等待/blocked）→ 檢查 workflow 的 merge_group 觸發是否包含 types:[checks_requested]，若缺少則提出最小修補建議（由我們修改 workflow 文件，紀錄 patch_diff.md，然後重新驗證）。
   - S2: job 被 skipped 或條件導致不跑 → 檢查 job.if / paths / branches；若需修改，進行最小修補以確保在 merge_group 時會跑（例如移除不必要的 paths 條件或調整 if 表達式以兼容 merge_group payload）。
   - S3: 同名 job 在多個 workflow 造成 ambiguity → 建議在控制平面實作中將 required checks 指向唯一 job，或調整 workflow 使 job name 唯一。本流程僅記錄建議，由使用者在 UI 執行。

4) 最終輸出：若 A+B PASS，產出 final_verdict.json=PASS 與 final_evidence_index.md（包含 PR URL、PR head SHA、PR run URL、merge_group run URL、job URL、UTC 時間戳）；若 TEMP_CLOSED，產出 final_verdict.json=TEMP_CLOSED 與 ui_carry_enqueue.md。

評估準則：所有檢查依照 GitHub 官方規則（已收錄於 gh_official_rules.md）進行。每次修改僅允許改動證據目錄中允許的檔案（docs/**、scripts/**、.github/workflows/**、.opencode/**、.omoc/**、evidence/**）。
