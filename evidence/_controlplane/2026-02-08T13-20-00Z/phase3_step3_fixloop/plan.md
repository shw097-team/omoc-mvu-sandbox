Phase3 Step3 計畫

目標：依據修正版 DoD，驗證 PR 線與 merge_group 線的 job (quality-gates) 是否存在且成功，並產出可機械裁決的 evidence；若 merge_group 未觸發，TEMP_CLOSED 並生成 UI 搬運卡與 TEST_TRACK。

Step 1: 鎖定目標 workflow run
- 輸入：.github/workflows/omoc-mvu-quality-gates.yml
- 方法：使用 Actions API 取得 workflow runs（以 workflow id 或 path 定位），再以 PR head_sha 過濾，並使用 workflow jobs API 取得 jobs 清單。
- 輸出：workflow_facts.md/json、pr_quality_gates_run_raw.json、pr_quality_gates_jobs_raw.json、pr_quality_gates_jobs_parsed.json、pr_checkruns_parsed_normalized.json

Step 2: merge_group 驗收
- 若 API 回傳無 merge_group runs → TEMP_CLOSED（原因：merge_group 未觸發）並生成 ui_carry_mergequeue.md 與 TEST_TRACK TT-GH-MQ-AVAIL。
- 若找到 → 須驗證該 run 是否包含 job name quality-gates 並成功。

Step 3: 修補迴圈
- 若 PR 線找不到目標 job，或 job 名稱錯位，僅允許在 .github/workflows/** 做一次最小修補（例如：移除不必要的 if/paths/branches 限制或校正 job key 名稱）。
- 每次修補後重新執行 Step 1/2 並寫 round_<n> 證據。

終結：產出 final_verdict.json 與 final_evidence_index.md
