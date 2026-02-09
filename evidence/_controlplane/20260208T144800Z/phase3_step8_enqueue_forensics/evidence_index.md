Evidence index for phase3_step8_enqueue_forensics

All files are read-only snapshots or parsed outputs used for forensic analysis. Paths are relative to repository root.

Raw sources copied from prior collection (phase3_step7):
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/pr_raw.json
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/pr_sha_matrix.json
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/checkruns_by_sha_raw/f75d17b22086d56449906fe7f4e0c8564d67904a.json
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/checkruns_by_sha_raw/12ab96dd2d497e7ebe7dac6e58775eee30a5877a.json
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/checkruns_by_sha_raw/82743b1bbaf0f02aa43df15db5332e94ca1155da.json
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/checkruns_by_sha_matrix.json
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/ruleset_required_checks_raw.json
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/ruleset_required_checks_parsed.json
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/default_branch_workflow_raw.yml
- evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/default_branch_workflow_facts.json

Purpose of these files:
- pr_raw.json: Full PR REST API response (confirms auto_merge enabled, merge_commit_sha predictive value, head SHA)
- pr_sha_matrix.json: Extracted set of SHAs relevant to merge decisions (head, temporary merge commit, predictive merge_sha)
- checkruns_by_sha_raw/*.json: Raw check runs per relevant SHA
- checkruns_by_sha_matrix.json: Aggregated matrix used to see whether required checks exist on each SHA
- ruleset_required_checks_raw.json: Raw ruleset API response (contains required_status_checks contexts)
- ruleset_required_checks_parsed.json: Parsed list of required check names and integration source (used for name matching)
- default_branch_workflow_raw.yml: Default branch workflow file contents (verifies presence of merge_group on event)
- default_branch_workflow_facts.json: Parsed facts about workflow triggers and job names

Planned next outputs:
- checks_by_sha_matrix.json (normalized matrix showing presence/absence of exact check name matches)
- actions_by_sha_matrix.json (mapping of Action runs to SHAs and job names)
- mergequeue/mergequeue_state.json (evidence whether PR was enqueued)
- verdict_round_0.json (final Fail-Closed verdict with root_cause references)

End of evidence_index.md
