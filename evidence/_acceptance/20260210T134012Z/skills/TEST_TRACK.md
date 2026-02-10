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
