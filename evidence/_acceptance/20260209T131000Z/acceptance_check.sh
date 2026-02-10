#!/usr/bin/env bash
set -euo pipefail

# usage: scripts/acceptance_check.sh [--run RUN_ID] [--trigger-workflow WORKFLOW_FILE --inputs "key=val,..."]
# If --run provided, will query GET /actions/runs/{id}/pending_deployments and /deployments
# Produces artifacts under evidence/_acceptance/<UTC_TS>/ : verdict.json, evidence_index.md, evidence_bundle.tgz

UTC_TS=$(date -u +"%Y%m%dT%H%M%SZ")
ACC_DIR="evidence/_acceptance/${UTC_TS}"
mkdir -p "${ACC_DIR}"

OWNER_REPO=$(git config --get remote.origin.url || true)
if [[ -z "$OWNER_REPO" ]]; then
  echo "ERROR: cannot determine git remote origin. Set remote origin or run this inside the repo." >&2
fi

set +e
RUN_ID=""
TRIGGER_WORKFLOW=""
INPUTS=""
while [[ $# -gt 0 ]]; do
  case "$1" in
    --run) RUN_ID="$2"; shift 2;;
    --trigger-workflow) TRIGGER_WORKFLOW="$2"; shift 2;;
    --inputs) INPUTS="$2"; shift 2;;
    *) echo "Unknown arg: $1"; exit 2;;
  esac
done
set -e

if [[ -z "$RUN_ID" && -n "$TRIGGER_WORKFLOW" ]]; then
  echo "Triggering workflow_dispatch for $TRIGGER_WORKFLOW with inputs=$INPUTS"
  # user must have gh CLI authenticated; inputs format: key=val,key2=val2
  IFS=',' read -ra KV <<< "$INPUTS"
  ARGS=("workflow run" "$TRIGGER_WORKFLOW")
  for kv in "${KV[@]}"; do
    if [[ -n "$kv" ]]; then
      ARGS+=("-f" "$(echo "$kv" | sed 's/=/:/')")
    fi
  done
  gh "${ARGS[@]}"
  echo "Triggered. Please re-run this script with --run <RUN_ID> once the run exists (or provide RUN_ID directly)." > /dev/stderr
  exit 0
fi

if [[ -z "$RUN_ID" ]]; then
  echo "ERROR: must provide --run RUN_ID or use --trigger-workflow" >&2
  exit 2
fi

echo "Collecting evidence for run ${RUN_ID}"
OUT_PREFIX="evidence/tmp_evidence"
mkdir -p "${OUT_PREFIX}"

gh api -H "Accept: application/vnd.github+json" "/repos/${GITHUB_REPOSITORY:-$(gh repo view --json nameWithOwner -q .nameWithOwner)}/actions/runs/${RUN_ID}" > "${OUT_PREFIX}/run_${RUN_ID}_details.json" || true
gh api -H "Accept: application/vnd.github+json" "/repos/${GITHUB_REPOSITORY:-$(gh repo view --json nameWithOwner -q .nameWithOwner)}/actions/runs/${RUN_ID}/pending_deployments" > "${OUT_PREFIX}/pending_deployments_${RUN_ID}.json" || true
gh api -H "Accept: application/vnd.github+json" "/repos/${GITHUB_REPOSITORY:-$(gh repo view --json nameWithOwner -q .nameWithOwner)}/actions/runs/${RUN_ID}/jobs" > "${OUT_PREFIX}/jobs_${RUN_ID}.json" || true
gh api -H "Accept: application/vnd.github+json" "/repos/${GITHUB_REPOSITORY:-$(gh repo view --json nameWithOwner -q .nameWithOwner)}/deployments?per_page=100" > "${OUT_PREFIX}/deployments_list.json" || true

cp "${OUT_PREFIX}/run_${RUN_ID}_details.json" "${ACC_DIR}/run_${RUN_ID}_details.json" || true
cp "${OUT_PREFIX}/pending_deployments_${RUN_ID}.json" "${ACC_DIR}/pending_deployments_${RUN_ID}.json" || true
cp "${OUT_PREFIX}/jobs_${RUN_ID}.json" "${ACC_DIR}/jobs_${RUN_ID}.json" || true
cp "${OUT_PREFIX}/deployments_list.json" "${ACC_DIR}/deployments_list.json" || true

# Evaluate acceptance criteria
PENDING_LEN=$(jq 'length' "${ACC_DIR}/pending_deployments_${RUN_ID}.json" 2>/dev/null || echo 0)
HAS_OMOC_ADV_DEPLOYMENT=$(jq -r 'map(.environment // .original_environment) | index("omoc-advanced") != null' "${ACC_DIR}/deployments_list.json" 2>/dev/null || echo false)

VERDICT="FAIL"
REASON="pending_deployments empty or omoc-advanced not present in deployments"
if [[ "$PENDING_LEN" -gt 0 && "$HAS_OMOC_ADV_DEPLOYMENT" == "true" ]]; then
  VERDICT="PASS"
  REASON="pending_deployments non-empty and omoc-advanced present in deployments"
fi

cat > "${ACC_DIR}/verdict.json" <<JSON
{
  "schema_version": "1.0",
  "run_id": "${RUN_ID}",
  "verdict": "${VERDICT}",
  "reason": "${REASON}",
  "collected_at": "$(date -u +"%Y-%m-%dT%H:%M:%SZ")"
}
JSON

# Build evidence bundle
tar -czf "${ACC_DIR}/evidence_bundle.tgz" -C "${ACC_DIR}" . || true
sha256sum "${ACC_DIR}/evidence_bundle.tgz" | awk '{print $1}' > "${ACC_DIR}/bundle_sha256.txt"

cat > "${ACC_DIR}/evidence_index.md" <<MD
# evidence_index (${UTC_TS})

- run_id: ${RUN_ID}
- verdict: ${VERDICT}
- reason: ${REASON}
- artifacts:
  - verdict.json
  - evidence_bundle.tgz
  - evidence_index.md

## Notes

- pending_deployments_count: ${PENDING_LEN}
- has_omoc_advanced_deployment: ${HAS_OMOC_ADV_DEPLOYMENT}

MD

echo "Created acceptance evidence at ${ACC_DIR}"
echo "VERDICT: ${VERDICT} — ${REASON}"

exit 0
