# Patch summary: add SSOT-aligned workflow (single-file)

Timestamp: 2026-02-08T17:50:00Z

Branch: sisyphus/phase3-ssot-workflow
PR: https://github.com/Spartoi-development-team/omoc-mvu-sandbox/pull/8
Commit: 924b99ffaaeea27a515204403976bbb4e17c4f01

Files added:
- .github/workflows/omoc-mvu-quality-gates-ssot.yml

Key changes (snippets):

--- .github/workflows/omoc-mvu-quality-gates-ssot.yml (added)
name: omoc-mvu

on:
  pull_request: ...
  merge_group:
    types: [checks_requested]
  workflow_dispatch: ...

jobs:
  router: ...  # reads .omoc/router_decision.json, Fail-Closed on merge_group when missing
  quality_gates: ...  # needs: router; runs acceptance_local.sh; packages and uploads evidence/_acceptance/<UTC>/

Notes:
- This is intentionally a single-file commit adding the SSOT workflow. It implements Fail-Closed semantics for merge_group and environment checks per SSOT plan.
