#!/usr/bin/env bash
set -euo pipefail

# Generate acceptance evidence triplet for Phase 3.5 environment upgrade gate
# - Creates evidence/_acceptance/<UTC>/phase35_env_upgrade_gate/
# - Produces: evidence_index.md, evidence_bundle.tgz, verdict.json
# - Attempts to call GitHub REST API for omoc-advanced if GITHUB_TOKEN or gh CLI available

ROOT_DIR="$(pwd)"
ACC_BASE="evidence/_acceptance/$(date -u +%Y%m%dT%H%M%SZ)/phase35_env_upgrade_gate"
mkdir -p "$ACC_BASE"

echo "Generating Phase 3.5 acceptance evidence in: $ACC_BASE"

# Copy canonical files
if [ -f .github/workflows/omoc-mvu-quality-gates-ssot.yml ]; then
  cp .github/workflows/omoc-mvu-quality-gates-ssot.yml "$ACC_BASE/wf_omoc-mvu-quality-gates-ssot.yml"
fi
if [ -f .omoc/router_decision.json ]; then
  cp .omoc/router_decision.json "$ACC_BASE/router_decision.json"
fi

# Attempt to fetch environment via gh api or curl (if possible)
ENV_RESP_FILE="$ACC_BASE/env_omoc_advanced.json"
GITHUB_REPO="${GITHUB_REPOSITORY:-$(git config --get remote.origin.url 2>/dev/null || true)}"
if [ -n "${GITHUB_REPOSITORY:-}" ]; then
  echo "Repository: $GITHUB_REPOSITORY"
fi

echo "Attempting to fetch GitHub Environment 'omoc-advanced'..."
FETCHED=0
if command -v gh >/dev/null 2>&1; then
  if gh auth status >/dev/null 2>&1; then
    if gh api repos/${GITHUB_REPOSITORY:-$(git rev-parse --show-toplevel | xargs basename)}/environments/omoc-advanced > "$ENV_RESP_FILE" 2>/dev/null; then
      echo "Saved environment response to $ENV_RESP_FILE"
      FETCHED=1
    fi
  fi
fi

if [ $FETCHED -eq 0 ]; then
  # Try curl with GITHUB_TOKEN
  if [ -n "${GITHUB_TOKEN:-}" ]; then
    API_URL="https://api.github.com/repos/${GITHUB_REPOSITORY}/environments/omoc-advanced"
    if curl -sSL -H "Accept: application/vnd.github+json" -H "Authorization: Bearer ${GITHUB_TOKEN}" "$API_URL" -o "$ENV_RESP_FILE"; then
      echo "Saved environment response to $ENV_RESP_FILE via curl"
      FETCHED=1
    fi
  fi
fi

if [ $FETCHED -eq 0 ]; then
  echo "No environment API response available (gh or GITHUB_TOKEN not configured). Continuing with static evidence only."
fi

# Collect additional CI artifacts if present
if [ -f evidence/_local/jobs_full.json ]; then
  cp evidence/_local/jobs_full.json "$ACC_BASE/jobs_full.json" || true
fi
if [ -f evidence/_local/deployments_raw.json ]; then
  cp evidence/_local/deployments_raw.json "$ACC_BASE/deployments_raw.json" || true
fi

# Build evidence_index.md with sha256sums
INDEX_FILE="$ACC_BASE/evidence_index.md"
echo "# Phase 3.5 acceptance evidence" > "$INDEX_FILE"
echo "generated: $(date -u +%Y-%m-%dT%H:%M:%SZ)" >> "$INDEX_FILE"
echo "" >> "$INDEX_FILE"
echo "files:" >> "$INDEX_FILE"
for f in "$ACC_BASE"/*; do
  [ -e "$f" ] || continue
  base=$(basename "$f")
  sha=$(sha256sum "$f" | awk '{print $1}')
  echo "- $base  sha256: $sha" >> "$INDEX_FILE"
done

# Create bundle (tar gz) and compute sha256
pushd "$ACC_BASE" >/dev/null
tar czf evidence_bundle.tgz ./* || true
sha256sum evidence_bundle.tgz > evidence_bundle.sha256 || true
popd >/dev/null

# Produce verdict.json using available data
VERDICT_FILE="$ACC_BASE/verdict.json"
VERDICT="FAIL"
REASON="Not enough evidence collected"

if [ -f "$ENV_RESP_FILE" ] && jq -e . "$ENV_RESP_FILE" >/dev/null 2>&1; then
  # Check for required_reviewers rule
  REQ_RULE=$(jq -c '.protection_rules[]? | select(.type=="required_reviewers")' "$ENV_RESP_FILE" 2>/dev/null || true)
  if [ -n "$REQ_RULE" ]; then
    REVIEWERS_COUNT=$(echo "$REQ_RULE" | jq '.reviewers|length' || echo 0)
    PREVENT_SELF=$(echo "$REQ_RULE" | jq -r '.prevent_self_review // "false"')
    if [ "$REVIEWERS_COUNT" -ge 1 ] && [ "$PREVENT_SELF" = "true" ]; then
      VERDICT="PASS"
      REASON="omoc-advanced required_reviewers configured and prevent_self_review=true"
    else
      VERDICT="FAIL"
      REASON="required_reviewers or prevent_self_review mismatch: reviewers_count=$REVIEWERS_COUNT prevent_self=$PREVENT_SELF"
    fi
  else
    VERDICT="FAIL"
    REASON="no required_reviewers protection rule found"
  fi
else
  # fallback: check workflow contains environment API call string
  if grep -q "environments/omoc-advanced" .github/workflows/omoc-mvu-quality-gates-ssot.yml >/dev/null 2>&1; then
    VERDICT="FAIL"
    REASON="workflow contains env check but no live API response was collected"
  else
    VERDICT="FAIL"
    REASON="workflow does not contain env API check (or not detected)"
  fi
fi

cat > "$VERDICT_FILE" <<EOF
{
  "verdict": "$VERDICT",
  "reason": "$REASON",
  "evidence_dir": "$ACC_BASE",
  "timestamp_utc": "$(date -u +%Y-%m-%dT%H:%M:%SZ)",
  "test_track": "TT-ENV-GATE"
}
EOF

echo "Generated evidence bundle at: $ACC_BASE"
echo "verdict: $VERDICT - $REASON"

exit 0
