#!/usr/bin/env bash
# phase35_capture_pending.sh
# Usage: phase35_capture_pending.sh RUN_ID
# Polls GitHub Actions pending_deployments for a run, captures first seen & final, extracts upgrade gate env

set -euo pipefail

if [ "$#" -ne 1 ]; then
  echo "Usage: $0 RUN_ID" >&2
  exit 2
fi
RUN_ID="$1"

# derive repo as owner/repo via gh
repo=$(gh repo view --json name,owner -q '.owner.login + "/" + .name') || {
  echo "Failed to determine repo via 'gh repo view'" >&2
  exit 3
}

# create unique evidence dir
ts=$(date -u +%Y%m%dT%H%M%SZ)
base_dir="evidence/_acceptance/${ts}-run-${RUN_ID}-phase35_env_upgrade_gate"
mkdir -p "$base_dir"

# helper to poll pending_deployments and save
poll_pending() {
  gh api "/repos/${repo}/actions/runs/${RUN_ID}/pending_deployments" -q '.'
}

# wait for first seen: poll until length >= 1
first_seen_file="$base_dir/pending_deployments.first_seen.json"
count=0
echo "Polling pending_deployments for run ${RUN_ID} to detect first pending deployment..."
for i in {1..60}; do
  out=$(poll_pending) || {
    echo "gh api returned non-zero (attempt $i)" >&2
    sleep 5
    continue
  }
  echo "$out" | jq -M . > "$base_dir/pending_deployments.tmp.json"
  len=$(jq 'length' "$base_dir/pending_deployments.tmp.json" 2>/dev/null || echo 0)
  if [ "$len" -ge 1 ]; then
    mv "$base_dir/pending_deployments.tmp.json" "$first_seen_file"
    count=$len
    echo "Found pending deployments (count=$len). Saved to $first_seen_file"
    break
  fi
  rm -f "$base_dir/pending_deployments.tmp.json"
  sleep 5
done

if [ "$count" -lt 1 ]; then
  echo "No pending deployments observed within timeout window. Writing empty first_seen file." >&2
  echo '[]' > "$first_seen_file"
fi

# extract environment name from first element if present
upgrade_env=""
if [ -f "$first_seen_file" ]; then
  if [ "$(jq 'length' "$first_seen_file")" -ge 1 ]; then
    # try two shapes: .[0].environment.name or .[0].environment
    upgrade_env=$(jq -r '.[0].environment.name // .[0].environment // empty' "$first_seen_file" | sed 's/"//g') || true
  fi
fi

if [ -z "$upgrade_env" ]; then
  echo "No upgrade gate environment found in first_seen; leaving empty" >&2
fi
# write verdict.json with upgrade_gate_env
jq -n --arg e "$upgrade_env" '{upgrade_gate_env: $e}' > "$base_dir/verdict.json"

# continue polling until run completes
echo "Polling run status until completed..."
run_status_file="$base_dir/run_status.final.json"
for i in {1..360}; do
  r=$(gh api "/repos/${repo}/actions/runs/${RUN_ID}" -q '.') || {
    echo "gh api run status failed (attempt $i)" >&2
    sleep 5
    continue
  }
  echo "$r" | jq -M . > "$run_status_file"
  status=$(jq -r '.status // empty' "$run_status_file")
  echo "run status: $status"
  if [ "$status" = "completed" ]; then
    echo "Run completed"
    break
  fi
  sleep 5
done

# capture final pending_deployments
gh api "/repos/${repo}/actions/runs/${RUN_ID}/pending_deployments" -q '.' | jq -M . > "$base_dir/pending_deployments.final.json" || true

# capture logs excerpt (first 500 lines) if possible
logs_file="$base_dir/logs_excerpt.txt"
if gh run view "$RUN_ID" --log > "$base_dir/logs_full.txt" 2>/dev/null; then
  # keep an excerpt
  head -n 500 "$base_dir/logs_full.txt" > "$logs_file" || true
  rm -f "$base_dir/logs_full.txt"
  echo "Saved logs excerpt to $logs_file"
else
  echo "gh run view --log failed; skipping logs capture" >&2
fi

# echo summary
echo "EVIDENCE_DIR=$base_dir"
echo "PENDING_FIRST_SEEN_COUNT=$count"

exit 0
