TEST_TRACK for phase36_skills_supplychain

Uncertain facts and remediation steps:

1) pinact installation reliability
- Evidence: earlier runs show pip/git install attempts sometimes fail; pinact stdout exists and may contain failure messages.
- Remediation: Prefer release binary download when available; otherwise keep pip/git fallback. Record full pip diagnostics to evidence (pip index versions pinact, pip show pinact).

2) zizmor SARIF support
- Evidence: zizmor stdout exists; confirm if zizmor can output sarif. If not, ensure stdout is preserved.
- Remediation: If zizmor supports SARIF (--format=sarif), add output file path to EVIDENCE_DIR and upload.

3) scorecard SARIF upload path
- Evidence: scorecard results.sarif path is already set to ${{ env.EVIDENCE_DIR }}/skills/scorecard/results.sarif and upload is guarded with if: always().

Verification procedure (after rerun):
1) Confirm presence of artifacts (download via gh api) and list files under evidence/_acceptance/<UTC>/phase36_skills_supplychain/skills/.
2) Verify pinact.stdout exists and contains either successful run logs or diagnostic messages and pinact.rc file exists.
3) Verify zizmor.stdout exists and zizmor.rc exists.
4) Verify scorecard/results.sarif exists and upload artifact present.

Notes for next run:
- Use the prepared gh api commands to fetch check-runs and artifacts. Store pr_checkruns.json alongside evidence.
- If any artifact is missing, treat evidence capture as failed and iterate on workflow to ensure if: always() is present and paths are correct.
