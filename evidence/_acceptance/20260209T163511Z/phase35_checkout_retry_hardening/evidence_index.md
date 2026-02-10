# Evidence Index — Phase3.5 Checkout Retry Hardening

UTC Snapshot: 2026-02-09T16:35:11Z

Files created/modified by this patch session (minimal change):

- scripts/ci/checkout_retry.sh (new executable script)
- .github/workflows/ci.yml (modified: replaced actions/checkout steps with run: scripts/ci/checkout_retry.sh)
- .github/workflows/omoc-mvu-quality-gates-ssot.yml (modified: replaced actions/checkout steps)
- evidence/_acceptance/20260209T163511Z/phase35_checkout_retry_hardening/pre_patch_checkout_usages.txt (artifact)

Key points:
- Problem: actions/checkout@v4 fetch can fail with GitHub remote 500 (external), causing git exit code 128 and job failure. Root cause: transient GitHub 500 + no retry.
- Fix implemented: add scripts/ci/checkout_retry.sh which performs git init + remote add + bounded retries (5 attempts with incremental sleeps). Workflows replaced checkout steps with a minimal run: invoking the script while preserving GITHUB_TOKEN via env.
- Fail-Closed: If retries exhausted, script exits 128 (same exit code as git) to keep fail-closed semantics.

Machine-verifiable commands (run in workspace root):

1) Lint check (yaml parse):
   python -c "import yaml,sys; yaml.safe_load(open('.github/workflows/ci.yml'))" || echo 'yaml parse failed'

2) Dry-run the checkout script (no network):
   GITHUB_REPOSITORY=owner/repo GITHUB_SHA=0000000000000000000000000000000000000000 GITHUB_TOKEN=token bash scripts/ci/checkout_retry.sh || echo 'expected failure in dry-run (no network)'

3) Evidence list (pre-patch matches):
   cat evidence/_acceptance/20260209T163511Z/phase35_checkout_retry_hardening/pre_patch_checkout_usages.txt

SSOT Anchor: /mnt/data/OMOC-MVU 藍圖 + RUNBOOK + WI 套件包_v0.2.0-r1+SC-HMD.md — follow Phase 3.5 acceptance structure and evidence triplet requirements (evidence/_acceptance/.../phase35_checkout_retry_hardening). If SSOT differs from GitHub Docs re: recommended retry behavior, treat as HYPOTHESIS and include test_track entry in evidence (see verdict.json).
