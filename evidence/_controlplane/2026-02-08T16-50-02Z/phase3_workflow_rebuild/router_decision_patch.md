# Router decision patch

目的：新增 minimal .omoc/router_decision.json 以提供 merge_group 時的 deterministic routing，解鎖 Fail-Closed 的 router 決策，方便在 Merge Queue 下產生 merge_group event 並觸發 omoc-mvu / quality-gates check-run。

檔案：.omoc/router_decision.json

分支：sisyphus/add-router-decision

提交說明：chore(ssot): add minimal .omoc/router_decision.json for merge_group routing

相關 PR：（PR 建立後填入 URL）

風險：此檔案為非破壞性配置，不會觸發任何執行或外部交互；僅為 workflow router 參考文件。

回滾：刪除該檔案或 revert PR 可回滾。
