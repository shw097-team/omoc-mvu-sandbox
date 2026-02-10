# GUI Approval Guide (omoc-advanced)

1) 打開 GitHub repo: https://github.com/Spartoi-development-team/omoc-mvu-sandbox
2) 點選 Actions → 選最近的 Run（可參考 run list 檔案：evidence/_local/20260209T071028Z/phase35_finalize/runs/run_list.json）
3) 在該 Run 頁面，尋找「Review deployments」或類似按鈕（若 workflow job reference environment 並進入 Pending，頁面會顯示 Waiting for approval）
4) 點『Review deployments』→ 選擇 environment=omoc-advanced → 點『Approve and deploy』或『Approve』（依 UI 顯示）
5) 取證（務必回傳）：
   a) 截圖：整個 Review deployments 對話（含 reviewer name 與 Approve 按鈕）
   b) 截圖：Approve 完成後的 Run 狀態（job 繼續執行或結論變更）
   c) 在 repo Settings → Environments → omoc-advanced 頁面複製並貼上「Required reviewers」與「Prevent self-review」設定原文（或直接截圖）

機械命令（Approve 完成後，請在此會話中貼回）：
- gh api -H "Accept: application/vnd.github+json" "/repos/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/<RUN_ID>/jobs" > "evidence/_local/<UTC>/phase35_finalize/runs/run_jobs.json"
- gh run view <RUN_ID> --json status,conclusion,runNumber,startedAt,updatedAt --jq '.' > "evidence/_local/<UTC>/phase35_finalize/runs/run_view.json"

注意：我無法在控制平面操作 approve。請在 GUI 完成後回傳訊息，我會自動抓取最新 run/jobs 並繼續機械驗收。
