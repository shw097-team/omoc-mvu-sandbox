# Router decision patch

目的：新增 minimal .omoc/router_decision.json 以提供 merge_group 時的 deterministic routing，解鎖 Fail-Closed 的 router 決策，方便在 Merge Queue 下產生 merge_group event 並觸發 omoc-mvu / quality-gates check-run。

檔案：.omoc/router_decision.json

分支：sisyphus/add-router-decision

提交說明：chore(ssot): add minimal .omoc/router_decision.json for merge_group routing

相關 PR：https://github.com/Spartoi-development-team/omoc-mvu-sandbox/pull/9

驗證小記：
- 已建立 PR #9 並開放（非破壞性設定檔）。
- 於本 repo 執行 verifier（輪詢 PR #2 與相關 runs）結果：gate_report.json 判定為 TEMP_CLOSED（原因：未觀測到 merge_group event；參考 workflow_runs.json 與 checks_by_sha_matrix.json）。

輸出檔案（已儲存）：
- workflow_runs.json
- checks_by_sha_matrix.json
- gate_report.json

回下一步：請維護者在 GitHub UI 對 PR #2 執行「Add to merge queue」或「Re-run jobs」，或合併/核准 PR #9 以提供 router 決策，之後我會自動再次輪詢以驗證 merge_group run 與檢查名稱是否符合 "omoc-mvu / quality-gates"。

風險：此檔案為非破壞性配置，不會觸發任何執行或外部交互；僅為 workflow router 參考文件。

回滾：刪除該檔案或 revert PR 可回滾。
