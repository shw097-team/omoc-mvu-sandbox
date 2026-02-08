# Work Plan: Phase3 — SSOT-aligned omoc-mvu workflow upgrade

Path: .sisyphus/plans/phase3-workflow-ssot.md
Author: Sisyphus
Date: 2026-02-08

Goal
- Upgrade the repository's minimal workflow to a 1:1 SSOT-aligned Phase3 workflow that fully implements requirements in `_ssot/omoc-mvu-pack.md` (v0.2.0-r1). The final artifact will be a single workflow file: `.github/workflows/omoc-mvu-quality-gates-ssot.yml`.

Scope (single-file change)
- Target file to create/replace: `.github/workflows/omoc-mvu-quality-gates-ssot.yml`.
- All required control-plane behavior must be implemented inside this file where feasible: name, on (pull_request + merge_group(types:[checks_requested])), permissions, concurrency, router job (Fail-Closed checks), quality-gates job (acceptance + evidence upload), workflow_dispatch inputs, environment mapping.
- Items OUTSIDE single-file and requiring HITL/Org config: enabling Merge Queue at organization level (if repo not in org), creating protected Environment `omoc-advanced` with required reviewers and prevent_self_review, GH branch protection settings. These are preconditions and will be referenced as HITL steps in acceptance.

Single-file feasibility assessment
- Feasible in single file to implement: workflow metadata, on triggers, permissions, concurrency, jobs (router, quality_gates), steps including REST API checks, acceptance script invocation, artifact upload, workflow_dispatch inputs, environment usage.
- NOT feasible in-file: creating Organization-level features, enabling Merge Queue if not available, and changing branch protection or environment protection rules—these require manual admin actions.

YAML change plan (what the file must include)
1. Top-level
   - name: omoc-mvu
   - on: pull_request (types...), merge_group: types: [checks_requested], workflow_dispatch inputs for overrides
   - permissions: contents: read, actions: read, deployments: write
   - concurrency: group: omoc-mvu-${{ github.workflow }}-${{ github.event.pull_request.number || github.event.merge_group.head_sha || github.ref }}; cancel-in-progress: true

2. jobs.router
   - name: router
   - runs-on: ubuntu-latest
   - responsibilities:
     * Evaluate EVENT_NAME and inputs
     * Read .omoc/router_decision.json if present
     * For pull_request: parse PR labels
     * Fail-Closed checks: if target environment is omoc-advanced, perform REST call to GitHub Environments API to assert required_reviewers exists and prevent_self_review=true; if check fails -> exit 1
     * Emit outputs: needs_upgrade_gate, target_environment, dispatch_profile

3. jobs.quality_gates
   - name: quality-gates
   - needs: router
   - runs-on: ubuntu-latest
   - environment: name: ${{ needs.router.outputs.target_environment }}
   - steps:
     * actions/checkout
     * Echo chosen dispatch/environment
     * Run acceptance: `bash scripts/acceptance_local.sh` (Fail-Closed: if script missing/returns nonzero -> fail)
     * Upload evidence artifact to evidence/_acceptance/<utc>/

4. Fail-Closed behaviors
   - Any missing evidence or failed environment protection checks cause immediate job failure
   - Explicit checks for environment required_reviewers via REST API in router

5. Evidence outputs
   - Ensure artifacts uploaded: evidence/_acceptance/<UTC>/verdict.json, evidence_bundle.tgz, evidence_index.md
   - Write gate_report.json to evidence/_ci/<UTC>/gate_report.json (optional step)

6. Workflow Dispatch
   - Add inputs: force_needs_upgrade_gate, force_target_environment (same semantics as existing full workflow)

Acceptance criteria (machine + HITL)
- Machine-verifiable:
  1) On PR, workflow run produces check-run name visible as `omoc-mvu / quality-gates` and completes (success or failure as expected). Evidence artifacts produced.
  2) REST API commands confirm check-runs exist for head_sha and that check_run.name + workflowName combine to expected string.
  3) For merge_queue: when PR is queued and merge_group created, a run with event == "merge_group" for the merge group head_sha is produced and check-run is reported.
- HITL steps: Ensure Organization/Repo has Merge Queue available; create `omoc-advanced` environment with required reviewers and prevent_self_review=true; ensure branch protection required checks include `omoc-mvu / quality-gates`.

Rollback plan
- If change causes regressions, revert commit on branch or delete the new file and restore previous state:
  - git checkout main
  - git fetch origin
  - git revert <commit-hash> OR git rm .github/workflows/omoc-mvu-quality-gates-ssot.yml && git commit -m "revert: remove ssot workflow"
  - push and create PR for revert if needed

Branch & commit naming conventions
- Branch: sisyphus/phase3-ssot-workflow
- Commit message: "feat(workflow): add SSOT-aligned omoc-mvu quality-gates workflow (v0.2.0-r1)"
- PR title: "chore(ci): add SSOT-aligned omoc-mvu-quality-gates workflow — Phase3"

Momus review required before apply
- After adding this plan file, Momus must review and return Approve/Request changes. Upon Approve, we will generate the YAML and create a single-file commit/PR per rules.

Evidence files to produce after change
- evidence/_controlplane/<UTC>/phase3_workflow_rebuild/{workflow_rebuild_snippet.md,checkname_contract_eval.json,post_trigger_proof.md,verifier_result.md}

References
- SSOT: _ssot/omoc-mvu-pack.md (v0.2.0-r1)
- Existing full workflow: .github/workflows/omoc-mvu-quality-gates.yml
- Minimal workflow: .github/workflows/omoc-mvu-quality-gates-minimal.yml

Required plan amendments (addressing Momus review requests)

1) Existing-workflow deconfliction strategy (must be HITL or follow-up PR)
   - Rationale: If multiple workflows produce the same check-run name (`omoc-mvu / quality-gates`), branch-protection and merge logic may require all instances to pass or otherwise cause ambiguity. To avoid production risk we require one of the following preconditions before enabling the SSOT workflow as authoritative:
     A) HITL: A repo admin disables the older workflows in GitHub Actions UI (recommended for fastest low-risk rollout). Document the UI steps in evidence and capture a screenshot. This keeps the change to a single-file commit (our SSOT workflow) while avoiding duplicates.
     B) Follow-up PR(s): Plan one or two additional single-file commits to rename/disable or narrow triggers on existing workflows (e.g., remove merge_group trigger from older files). This makes the rollout multi-file and will be tracked in TEST_TRACK.
   - Plan decision (recommended): choose A for minimal risk and single-file change. The plan will include explicit HITL checklist for admins to disable existing workflows and confirm via API that no other workflow emits the same check name.

2) merge_group advanced-gate behavior and `.omoc/router_decision.json`
   - Observation: `merge_group` runs do NOT include PR labels; therefore any logic that relies on PR labels to determine `omoc-advanced` will not work for merge_group runs. The SSOT plan must declare how `omoc-advanced` is determined for merge_group:
      * Option 1 (recommended for correctness): use `.omoc/router_decision.json` (repo file) as the single source of truth that merge_group runs can read to determine `needs_upgrade_gate` and `target_environment`. If this is required, creation/population of `.omoc/router_decision.json` is an additional artifact and NOT achievable purely by a single workflow-file change (it becomes a content change). Thus we mark this as a HITL step or a follow-up file commit.
      * Option 2: default merge_group to `omoc-default` (no advanced gate) and rely on workflow_dispatch or PR-time runs to exercise advanced gating. This keeps single-file feasibility but reduces parity with SSOT if SSOT mandates advanced gating on merge_group.
    - Plan choice (recommended): document Option 1 as the SSOT-compliant path, but treat creation of `.omoc/router_decision.json` as an admin/HITL step (or optional additional commit).
    - Fail-Closed enforcement (strict): by default the SSOT workflow will operate in Fail-Closed mode for merge_group runs that require `omoc-advanced`. That means:
      - If `.omoc/router_decision.json` is required to determine `target_environment` for a merge_group run and the file is missing or malformed, the `router` job MUST exit with non-zero status and the workflow MUST fail immediately. This prevents silent fallback behavior that would bypass advanced gating. This is the strict SSOT posture.
      - If the operator prefers a temporary permissive rollout, they MUST explicitly document that choice in the HITL checklist and create a controlled follow-up which relaxes Fail-Closed to a documented fallback (this is NOT the default).

    - Recommended operational decision: require `.omoc/router_decision.json` to exist for any repo that intends to rely on merge_group advanced gating. Treat creation of this file as a precondition (HITL) before enabling the SSOT workflow as authoritative. The workflow will NOT silently fallback to `omoc-default` when SSOT semantics demand `omoc-advanced`.

    - Minimal `.omoc/router_decision.json` example (copy/paste):

```json
{
  "rules": [
    {
      "match": { "branch": "main" },
      "target_environment": "omoc-advanced",
      "needs_upgrade_gate": true
    }
  ],
  "default": {
    "target_environment": "omoc-default",
    "needs_upgrade_gate": false
  }
}
```

    - Where to put it: root of repository `.omoc/router_decision.json`. The router job will attempt to `cat .omoc/router_decision.json` and parse it with `jq` (or a lightweight parser). If the file is absent and the merge_group semantics require `omoc-advanced`, the router will fail (Fail-Closed).

3) Acceptance: include exact commands for machine verification (examples)
   - Check PR run produced check-runs for head SHA:
     gh api repos/$OWNER/$REPO/commits/$SHA/check-runs --jq '.check_runs[] | {name:.name,conclusion:.conclusion,details_url:.details_url}'
   - List workflow runs for a head sha (and check event types):
     gh api repos/$OWNER/$REPO/actions/runs?per_page=100 --jq '.workflow_runs | map(select(.head_sha=="'$SHA'"))'
   - Check for merge_group runs:
     gh api repos/$OWNER/$REPO/actions/runs?per_page=100 --jq '.workflow_runs | map(select(.event=="merge_group"))'
   - Verify environment protection (required reviewers + prevent_self_review):
     gh api repos/$OWNER/$REPO/environments/omoc-advanced --jq '{name:.name, protection_rules:.protection_rules}'
     # REST check for required_reviewers exists
   - Verify artifacts exist (example):
     gh run download <run-id> --name omoc-mvu-evidence --pattern "*"

   - These commands will be captured in evidence/post_trigger_proof.md and used as the machine-verifiable acceptance steps.

Note on single-file claim
- After these additions, the plan explicitly documents the HITL steps that must be completed prior to or immediately after the single-file workflow commit. Therefore we maintain the constraint "single-file commit" for the workflow itself, while acknowledging and documenting required external steps (HITL or optional follow-up commits) that are necessary for full SSOT parity.

End of plan
