MQ & Phase3.5 Gate Evidence

This directory contains artifacts captured during automated attempt to add mq-smoke PR to Merge Queue and verify merge_group runs.

Summary:
- PR created: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/pull/11 (head_sha: 3167c8a47dcf6bbc4c59ce065cae80f0a5749379)
- Attempted to add PR to Merge Queue via GraphQL mutation 'addPullRequestToMergeQueue' but mutation not available in this GraphQL schema or token lacks permission.

Next steps (HITL):
1) If you have repository admin rights, add PR #11 to Merge Queue via GitHub UI: Repository -> Pull requests -> PR #11 -> 'Add to merge queue' button. After adding, note the merge_group run id or URL.
2) Provide the merge_group run id or URL, or grant a GH token with appropriate permission so automation can add PR to queue and poll runs.

Files in this directory:
- pr_context.json
- mq_report.json
- docs/mq_smoke_20260208T184913Z.md
- mq_checkruns_by_sha.json (empty until merge_group run observed)
- mq_matrix.json (empty until merge_group run observed)
- verdict.json (TEMP_CLOSED until merge_group run observed)

