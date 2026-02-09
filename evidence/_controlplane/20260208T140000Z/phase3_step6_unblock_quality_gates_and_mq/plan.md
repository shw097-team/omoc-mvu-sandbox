驗收計畫（phase3_step6_unblock_quality_gates_and_mq）

目標：在不隨意修改控制平面 UI 的情況下，自動化找到並觸發缺失的 quality-gates check-run，並驗證 PR 線與 merge_group 線（若 PR 已加入 merge queue）是否達成 PASS；若 merge_group 尚未發生則 TEMP_CLOSED 並要求使用者入隊。

Step0: 建 evidence 空間並記錄使用者截圖（已完成）

Step1: 鎖定正在被 GitHub 評估的 SHA
- 擷取 PR.head.sha 與 PR 相關的 workflow runs head_shas（可能含 test merge commit）。輸出 pr_sha_matrix.json。

Step2: 檢查每個候選 SHA 的 check-runs，判定品質門檻（quality-gates）是否存在於該 SHA 的 check-runs 上。若不存在，列為缺失並記錄 missing_quality_gates_report.md。

Step3: 在不改碼前提下自動觸發回報：
- 若 workflow 支援 workflow_dispatch，使用 dispatch 針對 PR head branch 呼叫一次。
- 若已有 run 但 quality-gates skipped 或未成功，使用 Actions rerun endpoint 對該 run 發起 rerun。
- 記錄 pr_quality_gates_rerun_or_dispatch.json 與 pr_quality_gates_proof.md。

Step4: merge_group 線驗收
- 查 workflow runs event=merge_group；若為 0，產出 ui_carry_enqueue_strict.md（要求使用者入隊並回貼截圖/merge_group run URL），並將 final_verdict 設為 TEMP_CLOSED；若 >0，解析最近的 run 並確認 quality-gates 結論。

Step5: 必要時最小修補（一次僅一改）
- 情境：merge_group run 存在但 quality-gates 在 merge_group 情境被 skipped 或沒回報。修補策略（依序）：
  - 若 merge_group 觸發未包含 types:[checks_requested]，提出 patch_diff.md 加上 types: [checks_requested]（小幅修改 workflow），apply 後重跑 Step4。
  - 若 job.if 有限制 event 導致在 merge_group 時不跑，提出最小修補以允許 merge_group（例如擴展條件或使用 always() where safe）。

Step6: 最終輸出
- final_verdict.json（PASS / FAIL / TEMP_CLOSED）
- final_evidence_index.md（列出所有 URL、SHA、run/job URL、UTC 時間戳、以及所有 evidence 路徑）

限制：控制平面 UI 的入隊只能由使用者執行；任何 workflow 檔的修改僅在獲得必要條件並且每輪只改一項時才會執行。
