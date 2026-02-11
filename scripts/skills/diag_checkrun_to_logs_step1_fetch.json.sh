#!/usr/bin/env bash
set -euo pipefail
# Step 1: Fetch check-runs JSON for a given PR or run
# Usage: ./diag_checkrun_to_logs_step1_fetch.json.sh <owner/repo> <check_suite_id|pr_number|run_id> <output_json>
if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <owner/repo> <check_suite_id|pr_number|run_id> <output_json>" >&2
  exit 2
fi
REPO="$1"
ID="$2"
OUT="$3"

echo "{" > "$OUT" # create file early
echo "  \"repo\": \"$REPO\"," > "$OUT.tmp"
mv "$OUT.tmp" "$OUT"

# Prefer gh CLI if available; fall back to curl anonymous API (may be rate limited)
if command -v gh >/dev/null 2>&1; then
  gh api -H "Accept: application/vnd.github+json" 
    "/repos/$REPO/actions/runs/$ID/checks" --paginate > "$OUT" || (
      echo "gh api failed; ensure authenticated gh is available" >&2; exit 3)
else
  # Anonymous curl; caller must ensure rate-limits
  curl -sSf "https://api.github.com/repos/$REPO/actions/runs/$ID/checks" -o "$OUT" || (
    echo "curl failed; API may be rate-limited or the resource does not exist" >&2; exit 4)
fi

echo "Wrote check-runs JSON to $OUT"
