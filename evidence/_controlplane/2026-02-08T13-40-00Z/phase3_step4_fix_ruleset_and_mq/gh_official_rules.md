GitHub 官方規則（摘要）

1) Required status checks 的命名
- 官方說明：required status checks 的名稱以 check-run 的 name 為基準，通常對應到 workflow job 的 name（或檢查程式回報的名稱）。Ruleset/branch protection 在設定 required checks 時會列出可選的 check 名稱來源。請以此為裁決準則。

2) merge_group 事件與 merge queue
- 官方說明：merge_group 事件僅在 PR 被加入 merge queue（merge queue 將 PR 排隊以待合併）時由 GitHub 觸發；必須在 workflow 中同時支援 pull_request 與 merge_group，且在 Ruleset 中把對應的 check name 加為 required checks，才能讓 merge queue 的入隊動作觸發相同的 checks。

（正式引用 URL 與逐字摘錄已由 librarian 背景 agent 同步抓取，結果會存入本輪 evidence runtime 子目錄）
