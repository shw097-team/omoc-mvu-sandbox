Repository: Spartoi-development-team/omoc-mvu-sandbox
Default branch: main
PR: #2
Observed UI state (as of 2026-02-08T14:48:00Z UTC):
- PR shows two required checks in 'Expected' state: "omoc-mvu / quality-gates" and "quality-gates"
- PR has Auto-merge (Merge when ready) enabled (auto_merge enabled_by: shw0968098-cloud)
- PR does NOT show evidence of being enqueued into the merge queue (no merge_queue refs seen in timeline)

Queries and data sources used:
- Local evidence files produced in previous run under evidence/_controlplane/2026-02-08_14-47-43/phase3_step7_post_enqueue_probe/
- GitHub REST API raw responses saved as pr_raw.json, ruleset_required_checks_raw.json, checkruns_by_sha_raw/*.json
- Files consulted directly: .github/workflows/omoc-mvu-quality-gates.yml (copied to default_branch_workflow_raw.yml)

Notes on approach:
- I treat the set of SHAs relevant to merge decisions as: head SHA, temporary merge commits found in timeline, and predictive merge_commit_sha. These were extracted into pr_sha_matrix.json.
- All outputs are recorded under evidence/_controlplane/20260208T144800Z/phase3_step8_enqueue_forensics/ for this investigative run.

Files produced in this run (partial list, more files follow as checks are gathered):
- ruleset_required_checks_parsed.json
- pr_raw.json (copied from earlier evidence)
- pr_sha_matrix.json (copied from earlier evidence)

End of inputs_snapshot.md
