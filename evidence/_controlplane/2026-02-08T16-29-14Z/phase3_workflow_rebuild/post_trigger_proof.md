## Post-trigger proof

Timestamp: 2026-02-08T16:40:55Z (UTC)

1) Test PR
- PR URL: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/pull/6
- PR head SHA: 86eda6a601661193d3bb1aa313089399b74f192c

2) Observed workflow runs (pull_request event)
- omoc-mvu workflow run (event: pull_request) — conclusion: success
  - Run URL: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/21801637815
  - Job (check-run) details URL: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/21801637815/job/62898055384

3) API-level check-runs excerpt for head SHA (selected entries)
```
{"completed_at":"2026-02-08T16:40:47Z","conclusion":"success","details_url":"https://github.com/Spartoi-development-team/omoc-mvu-sandbox/actions/runs/21801637815/job/62898055384","external_id":"a5c5c312-9a8d-5257-8c7a-fa8b8dbf3df1","name":"quality-gates","started_at":"2026-02-08T16:40:43Z","status":"completed"}
```

Notes:
- The GitHub UI presents check-run titles as `workflow.name + " / " + job.name`, i.e. `omoc-mvu / quality-gates` in the Checks UI. API `check_run.name` contains the job name (e.g. "quality-gates"). Combining the run.workflowName ("omoc-mvu") and check_run.name yields the expected string.

4) Merge Queue (merge_group) verification
- User action: PR was placed into Merge Queue and requested Merge Queue run verification.
- Observed: No workflow run with event == "merge_group" was found at the time of checking. I polled the Actions runs API and gh run list for merge_group events and by head SHA; none returned a merge_group run.

Implication:
- Condition A (check-run name == "omoc-mvu / quality-gates") and Condition B (PR/pull_request check reported) are satisfied based on the observed pull_request run and check-run.
- Condition C (merge_group check-run present) is NOT observed. To complete Fail-Closed acceptance, a merge_group run must be visible. Possible causes: Merge Queue didn't produce the merge_group yet; merge_queue processing is delayed; or Merge Queue is not configured/allowed for this repo.

5) Next steps for completing verification
- If you can provide the merge_group run URL (Actions run with event == "merge_group") I will immediately validate the check-run(s) and update evidence.
- Alternatively, re-queue the PR into Merge Queue (or wait until GitHub schedules the merge_group); then provide the merge_group run link or allow me to continue polling.

Commands used for automated checks (for audit):
- gh pr view 6 --json headRefName,headRefOid,baseRefName
- gh run list --repo Spartoi-development-team/omoc-mvu-sandbox --json databaseId,workflowName,name,event,headSha,status,conclusion,url -L 200
- gh api repos/Spartoi-development-team/omoc-mvu-sandbox/commits/86eda6a601661193d3bb1aa313089399b74f192c/check-runs

If you want me to append screenshots or copy exact UI links into this file, paste them below or grant permission and I will commit them into this evidence file.
