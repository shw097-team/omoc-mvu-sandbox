#!/usr/bin/env bash
# Template to collect evidence for a workflow run
set -euo pipefail
RUN_ID="$1"
OUTDIR="evidence/_acceptance/$(date -u +%Y%m%dT%H%M%SZ)-run-${RUN_ID}-phase35_env_upgrade_gate"
mkdir -p "$OUTDIR"

# Fetch run summary
gh api repos/$GITHUB_REPOSITORY/actions/runs/$RUN_ID -q '{"run_id":.databaseId, "head_sha":.headSha, "html_url":.url}' > "$OUTDIR/run_summary.json"

# Fetch jobs
gh api repos/$GITHUB_REPOSITORY/actions/runs/$RUN_ID/jobs > "$OUTDIR/jobs.json"

# Fetch pending deployments
gh api repos/$GITHUB_REPOSITORY/actions/runs/$RUN_ID/pending_deployments > "$OUTDIR/pending_deployments.json"

# Extract logs excerpt placeholder (manual insertion)
echo "--- Router outputs & force inputs excerpt ---" > "$OUTDIR/logs_excerpt.md"
echo "(See workflow logs for router step outputs: FORCE_NEEDS_INPUT, FORCE_TARGET_INPUT, ROUTER_COMPUTED_NEEDS_UPGRADE_GATE, ROUTER_COMPUTED_TARGET_ENVIRONMENT)" >> "$OUTDIR/logs_excerpt.md"

# Verdict (machine-evaluated)
python - <<'PY'
import json,sys
o='''$(cat "$OUTDIR/pending_deployments.json" | sed "s/'/\\'/'g")'''
try:
    pd=json.load(open("$OUTDIR/pending_deployments.json"))
except Exception:
    pd=[]
jobs=json.load(open("$OUTDIR/jobs.json"))
upgrade_present=False
upgrade_env=None
for j in jobs.get('jobs',[]):
    if j.get('name','')=='omoc-mvu / upgrade-gate':
        upgrade_present=True
        env=j.get('environment')
        if env:
            upgrade_env=env.get('name') if isinstance(env,dict) else env
        break
res={'pending_deployments_count':len(pd),'upgrade_gate_present':upgrade_present,'upgrade_gate_env':upgrade_env}
open("$OUTDIR/verdict.json","w").write(json.dumps(res,indent=2))
print(json.dumps(res))
PY

echo "Evidence written to $OUTDIR"
