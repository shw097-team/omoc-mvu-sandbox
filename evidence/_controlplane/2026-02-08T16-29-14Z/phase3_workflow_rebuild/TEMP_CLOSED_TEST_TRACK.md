# TEMP_CLOSED + TEST_TRACK

Status: TEMP_CLOSED — Merge Queue (merge_group) run not observed during automated verifier polling.

Summary:
- Conditions A and B (PR/pull_request checks) are satisfied: the check-run labeled `omoc-mvu / quality-gates` has been produced and completed successfully for the test PR (see post_trigger_proof.md).
- Condition C (merge_group run presence and check-run reporting) could not be observed. I polled the Actions API for `event == "merge_group"` for 5 minutes and found no runs.

Why TEMP_CLOSED
- Without a visible `merge_group` workflow run we cannot conclusively assert that Merge Queue will receive and consume the required checks for this repository in production. Rather than making unsafe guesses or changing repo settings, we declare TEMP_CLOSED and provide a clear test track to close this item.

Test track to re-open and verify:
1) Confirm Merge Queue acceptance: In GitHub UI, ensure the PR is queued and that the Merge Queue control panel shows an active merge_group entry for the PR. Capture a screenshot of the Merge Queue entry.
2) Wait for the merge_group run to appear in Actions (should be an Actions run with event == "merge_group"). If it appears, paste its run URL here and the verifier will re-run and complete.
3) If merge_group run does not appear:
   a) Verify organization/repo has Merge Queue feature enabled and that branch protection rules require checks that include `omoc-mvu / quality-gates`.
   b) If Merge Queue is not available, consider using Merge Queue settings or ask a repository admin to reconfigure.

Automated re-check policy:
- This verifier will re-attempt a short poll (5 minutes) when explicitly re-invoked by the user or when a merge_group run URL is provided. It will not poll indefinitely.

Reversion/rollback conditions:
- No code changes performed that require rollback. All repo edits were additive (new minimal workflow and evidence files). To undo: remove branch `sisyphus/pr-test-1` and the PR; revert or delete the commits added on sisyphus/pr-test-1 (if desired) via normal git workflow.

Evidence files to review:
- post_trigger_proof.md (contains run URLs and API excerpts)
- workflow_rebuild_snippet.md
- checkname_contract_eval.json

Next action recommendations (pick one):
1) Provide merge_group run URL or screenshot → I will re-run verifier and complete.
2) Ask a repo admin to confirm Merge Queue configuration and required checks inclusion for branch protection, then re-run.
3) If you want, I can propose and apply one more minimal patch to authoritative workflows to reduce ambiguity (e.g., comment or disable secondary workflows that may interfere). This requires explicit authorization.
