round 0 — 最小修補判定結果

結論：本輪不需要進行最小修補（no-op）。

原因：
- S1（merge_group run 有但 quality-gates 未回報）：不成立，因為目前未偵測到任何 merge_group run（merge_group_runs_full.json 為空）。
- S2（job 被 skipped 或條件導致不跑，且影響 merge_group 線）：雖然在歷史 pull_request runs 中，部分 run 的 quality-gates 曾被 skipped（例如某些 run 因 router 失敗導致被 skip），但這些情況發生在 pull_request event 並非 merge_group event；且 merge_group 線尚未被觸發，故不應直接修改 workflow。按照 Fail-Closed 原則，需先讓 PR 入隊以觀察 merge_group 行為。 
- S3（同名 job 在多個 workflow 造成 ambiguity）：不成立，目前 repository 內並無其他 workflow 使用相同 job name 對 required checks 造成衝突（quality-gates job 為明確的 job name，Ruleset 也已指向 quality-gates — GitHub Actions）。

下一步建議：
1) 由使用者在 GitHub UI 將 PR 加入 Merge Queue（Merge when ready），並回貼 Merge Queue 畫面截圖或 merge_group run URL。此為解除 TEMP_CLOSED 並完成 merge_group 線驗收的必要步驟。
2) 如果使用者無法立刻入隊，且願意接受修改，下一步可提出最小 patch 建議：在 .github/workflows/omoc-mvu-quality-gates.yml 的 merge_group 區塊明確加入 types: [checks_requested]，但該修補需經使用者同意後由我們依流程 apply（一次僅一個改動）。

此檔作為 round_0 的 patch_diff.md 替代檔（說明為何未執行 patch）以及為日後 audit 提供決策痕跡。

文件建立時間（UTC）： 2026-02-08T14:02:00Z
