# HITL Trigger Card — 需要人工介入以重新觸發/調查 workflows

要點摘要：

- **PR**: #2
- **Branch**: feat/mq-smoke-20260208T035421Z
- **Blocked run**: run_id=21801650613 (workflow: omoc-mvu-quality-gates.yml)
- **Observed**: PR-level checks PASS (omoc-mvu / quality-gates), but later branch run failed and automated rerun/dispatch attempts returned HTTP 403 (Resource not accessible by integration).

建議人工步驟（請由具有 repo admin 權限的人執行）：

1) 前往 GitHub → Pull requests → #2 → 在 Checks 面板中尋找 failed run (ID 21801650613)。點選 run 並查看 run logs（確認失敗原因）。
2) 若 logs 顯示瞬間失敗或缺少權限，請在 Actions 頁面找到該 run，點選 "Re-run jobs"（或 "Re-run failed jobs"）。
3) 若 "Re-run" 操作不可用或仍發生 403，請確認下列事項：
   - 使用者是否有足夠權限（寫入或維護者）？
   - GITHUB_TOKEN 與其他 token 是否有需要的 scope？
   - 是否存在 organization-level policy 阻擋（如 required_workflows, third-party restrictions）？
4) 若需 Merge Queue 驗證：確保 Repository 在 Organization 下且 Merge Queue 已啟用；在 UI 中把 PR #2 加入 Merge Queue，等待 merge_group run 產生狀態檢查。
5) 若需要讓 merge_group 能決定 omoc-advanced：請建立 `.omoc/router_decision.json` 或協助我建立該檔案（我可以開單檔 PR，但需要你授權）。

直接連結（方便複製到瀏覽器）：
- PR #2: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/pull/2
- Failed run（示例）: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/21801650613

若你要我直接代為建立 `.omoc/router_decision.json` PR（單檔），回覆：「授權：新增 router_decision.json」。
