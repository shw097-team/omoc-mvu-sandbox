# Final alignment report — Phase3 workflow rebuild

Timestamp: 2026-02-08T18:20:00Z (UTC)

Summary
- Goal: Ensure repository workflows comply with SSOT v0.2.0-r1: a single authoritative workflow that reports required check `omoc-mvu / quality-gates` for both PR and Merge Queue (merge_group) runs.
- Outcome: SSOT plan approved by Momus (PR #7). SSOT single-file workflow added in PR #8 and evidence collected. PR runs show `omoc-mvu / quality-gates` (PASS). Merge Queue (merge_group) verification is TEMP_CLOSED pending admin HITL (repo org/merge queue availability or `.omoc/router_decision.json` commit).

Artifacts
- Plan PR (Momus approved): https://github.com/Spartoi-development-team/omoc-mvu-sandbox/pull/7
- SSOT workflow PR (single-file): https://github.com/Spartoi-development-team/omoc-mvu-sandbox/pull/8
- Evidence index: evidence/_controlplane/2026-02-08T17-50-00Z/phase3_workflow_rebuild/evidence_index.md
- Verifier result: evidence/_controlplane/2026-02-08T17:37:30Z/phase3_workflow_rebuild/verifier_result.md
- Comparison: evidence/_controlplane/2026-02-08T16-50-02Z/phase3_workflow_rebuild/ssot_vs_workflows.md
- Patch summary & rollback: evidence/_controlplane/2026-02-08T17-50-00Z/phase3_workflow_rebuild/patch_diff.md, rollback_plan.md

YAML diff summary (key points)
- Existing full workflow: .github/workflows/omoc-mvu-quality-gates.yml — already implemented router + quality_gates, supports pull_request + merge_group, with Fail-Closed env checks.
- New SSOT file: .github/workflows/omoc-mvu-quality-gates-ssot.yml (PR #8) — single-file authoritative implementation with:
  - on: pull_request + merge_group(types:[checks_requested]) + workflow_dispatch
  - router job: reads .omoc/router_decision.json when present; enforces Fail-Closed for merge_group when decision file missing
  - quality-gates job: needs router; runs scripts/acceptance_local.sh; packages and uploads evidence/_acceptance/<UTC>/ (verdict.json, evidence_bundle.tgz, evidence_index.md)
  - permissions: minimal (contents: read, actions: read, checks: write, deployments: write)

Acceptance & verification
- Acceptance script inspected: scripts/acceptance_local.sh produces the Evidence Triplet (verdict.json, evidence_bundle.tgz, evidence_index.md) under evidence/_acceptance/<UTC> — meets Evidence Contract requirements.
- PR run verification: PR #8 produced workflow runs and check-run displayed as `omoc-mvu / quality-gates` (PASS). See verifier result artifact.
- Merge Queue verification: No merge_group run observed within polling window. Status: TEMP_CLOSED for merge_group verification due to one of:
  - Merge Queue not enabled for this repo (org prerequisite), or
  - PR not added to Merge Queue, or
  - router_decision.json absent for merge_group to resolve advanced gating.

Remediation & HITL steps (to complete full SSOT)
1) Repo admin must verify Merge Queue availability and add PR #8 to the Merge Queue to generate a merge_group event. Evidence: UI screenshot + gh api outputs. (RUNBOOK Phase0)
2) If advanced gating is required for merge_group, create `.omoc/router_decision.json` (example provided in plan). This can be done by admin or via a separate PR. If creation is needed and you authorize me, I will open PR to add the file.
3) Deconfliction: admin should disable or narrow older workflows that might emit identical `omoc-mvu / quality-gates` check-runs to avoid ambiguity in branch protection (recommended: disable older workflows in Actions UI before merging PR #8). Alternatively, create follow-up PRs to remove merge_group triggers from legacy files.

Rollback
- See rollback_plan.md in this evidence directory. Minimal steps are provided to remove the SSOT workflow file if necessary.

Final verdict (per SSOT Fail-Closed rules)
- PR-level required check name: PASS (machine-verified)
- Merge Queue (merge_group) required check: TEMP_CLOSED — external admin action required to complete verification
- Overall: Phase3 workflow file created and evidence collected; full SSOT parity requires HITL completion. Marking remaining verification items TEMP_CLOSED and recorded in TEST_TRACK.

Next actions assigned
- If you want me to proceed immediately to unblock merge_group verification by adding `.omoc/router_decision.json` in a single-file PR, I will create that PR and evidence (requires explicit authorization). Otherwise please perform the admin HITL steps and I will re-run the merge_group verifier and finalize evidence.

End of report
