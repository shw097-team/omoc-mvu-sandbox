TEST_TRACK for Phase 3.6 skills_supplychain run log retrieval

Timestamp: 2026-02-10T13:54:00Z (UTC)

Issue:
- Attempts to download workflow run logs for run id 21867114351 via GitHub CLI (gh api /repos/:owner/:repo/actions/runs/:run_id/logs) returned HTTP 404 or produced empty/invalid zip. The jobs list for the run also returned empty (total_count: 0) in the API response.

Likely causes:
- Insufficient GitHub API permissions for the token used by gh (missing 'actions' scope or insufficient repo access to read workflow logs).
- The repository or workflows may restrict access to logs/artifacts to repository admins.
- The run logs may have been removed or are not accessible via the token due to retention settings.

Evidence collected:
- run_info.json and run_info.jq.txt (contains run metadata)
- jobs.json (empty or minimal)
- Attempted zip download file (present but invalid)
- This TEST_TRACK.md (this file)

Remediation steps (human-in-the-loop required):
1) Ensure the token/environment used to run gh has permission to read Actions logs and runs. Recommended scopes: repo (full), workflow, and read:org if enterprise.
   - If using a GitHub App, ensure it has 'actions:read' permissions and is installed on the repository.
2) As a repository admin, download the workflow run logs via GitHub UI or run the following locally where you have permissions:
   - gh api "/repos/<owner>/<repo>/actions/runs/<run_id>/logs" -H "Accept: application/zip" > run_<run_id>_logs.zip
   - unzip run_<run_id>_logs.zip
3) If logs are intentionally restricted, ask a repo admin to attach the job logs as artifacts in the PR or to provide them through a secure channel.
4) Once logs are available, place them under evidence/_acceptance/<UTC>/skills/logs/run_<run_id>/ and re-run analysis.

Commands for maintainers to run (exact):
- gh auth status
- gh api "/repos/$REPO/actions/runs/21867114351" --jq '.' > run_info.json
- gh api "/repos/$REPO/actions/runs/21867114351/jobs" --jq '.' > jobs.json
- gh api "/repos/$REPO/actions/runs/21867114351/logs" -H "Accept: application/zip" > run_21867114351_logs.zip && unzip run_21867114351_logs.zip -d run_21867114351_logs

Notes:
- We will not proceed to further automated remediation until logs are available for diagnosis. All attempted evidence and API outputs are preserved in this evidence directory.

## Actions attempted

- Attempted to download run logs via gh api and curl; initial downloads returned JSON error/invalid zip. Recorded gh_api.stderr and no_zip markers.
- Added verbose diagnostics to pinact and zizmor run steps (set -x), ensured $HOME/.local/bin is added to $GITHUB_PATH before pip installs.
- Switched pip fallback to python3 -m pip with --no-cache-dir and prerequisites upgrade.
- Added python -m fallback for pinact execution.
- Attempted git+https pip installs for pinact and zizmor when PyPI distribution not found.
- Pushed changes and polled check-runs multiple times; recorded snapshots pr_checkruns_poll_*.json and .jq.txt
- Attempted to request rerun via API; received 403 Resource not accessible by integration (insufficient token permissions).

## Observations
- The pinact job fails with message: "pinact not installed in runner; failing (fail-closed). See TEST_TRACK for remediation." and pip reports: "ERROR: Could not find a version that satisfies the requirement pinact (from versions: none)".
- Fallback to running via python -m pinact also failed: package not found in site-packages.
- In at least one run (run 21869304647) we were able to successfully download and extract job logs; pinact stdout content shows the failure reasons above.

## Next steps (manual/admin required if we cannot get success via further conservative changes)
1. If runners are restricted from outbound internet access (private runner), install pinact/zizmor artifacts as repository artifacts or provide a wheel file via an artifact accessible in runner.
2. Provide a PAT with actions:read + repo scopes (GH_TOKEN) in this environment so I can re-run and download logs and/or trigger reruns programmatically.
3. Alternatively, repository admin may manually download run logs and upload them to evidence/_acceptance/20260210T134012Z/skills/logs_runs_downloads/ using the commands below.

Commands used and recommended (already present in this repo's TEST_TRACK):
- gh api "/repos/<owner>/<repo>/actions/runs/<run_id>/logs" -H "Accept: application/zip" > run_<run_id>_logs.zip
- curl -L -H "Authorization: Bearer ${GITHUB_TOKEN}" "<logs_url>" -o run_<run_id>_logs.zip
