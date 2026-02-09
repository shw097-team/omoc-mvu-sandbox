PR 標題建議:
fix(ci): align job.name with ruleset 'omoc-mvu / quality-gates' (minimal)

PR 描述範本:
- 變更摘要: 只修改三個 workflow 的 job.name，使其精確對齊 ruleset 要求的 `omoc-mvu / quality-gates`。此為最小可逆動作，僅影響 check-run 名稱。
- 為何必要: Ruleset 以 job name 做精確比對，原先 job.name 為 `quality-gates`，與 ruleset 中 `omoc-mvu / quality-gates` 不一致，導致 PR 顯示 "Expected — Waiting for status to be reported"。
- 證據: evidence/_controlplane/20260208T182511Z/phase3_step3_test_acceptance/evidence_bundle.tgz (包含 verdict.json、checks_by_sha_matrix_after.json 等)，verdict 為 PASS。
- 撤銷: revert commit 或在 PR 合併前關閉本 PR，patch 已附於 evidence/patch_gitdiff.patch。
- 風險: job.name 變更僅會改變 check-run 顯示字串，可能影響依 job.name 做篩選的外部工具；如需 rollback，可 revert。
