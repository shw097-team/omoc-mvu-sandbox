MQ 測試軌跡 (mq_test_track.md)

目標：在可控環境下機械驗證 Merge Queue 入隊 (merge_group) 對 required checks 的回報行為

步驟 (工程師/HITL 操作)：
1) 建立一次新的測試 PR（例如：branch test/mq-check）包含 minimal job.name 對齊修補（或指向已修的 branch）。
2) 在 GitHub UI -> PR -> 選單 -> Add to merge queue（或使用 gh CLI 若有權限）將該 PR 加入 Merge Queue。
3) 觀察 Actions runs 或使用 gh api 抓取 merge_group runs（event == "merge_group"），取得 run id 與 head_sha。
4) 抓取該 merge_group run 的 check-runs（gh api repos/.../actions/runs/<id>/checks 或 gh api repos/.../commits/<head_sha>/check-runs），並驗證 required_checks 字串是否出現在 check-run.name 中。
5) 若缺項，記錄狀態並回傳給 surgeon-agent（僅允許單一最小改動後重試）。

必須取得的證據（貼回或由我抓取）：
- merge_group run id
- merge_group payload head_sha
- check-runs raw JSON for that head_sha
- screenshots of PR being added to Merge Queue（若 UI 操作）
