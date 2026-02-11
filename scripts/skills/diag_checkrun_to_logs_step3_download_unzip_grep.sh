#!/usr/bin/env bash
set -euo pipefail
# Step 3: Download logs and extract relevant files from check-run ids list
# Usage: ./diag_checkrun_to_logs_step3_download_unzip_grep.sh <owner/repo> <ids_txt> <out_dir>
if [ "$#" -ne 3 ]; then
  echo "Usage: $0 <owner/repo> <ids_txt> <out_dir>" >&2
  exit 2
fi
REPO="$1"
IDS="$2"
OUTDIR="$3"

mkdir -p "$OUTDIR"

while IFS= read -r line; do
  # line format: run_id:<id> check_run_id:<id> name:... status:... conclusion:...
  run_id=$(echo "$line" | sed -n 's/.*run_id:\([0-9]*\).*/\1/p')
  if [ -z "$run_id" ]; then
    echo "no run_id in line: $line" >&2
    continue
  fi
  echo "Fetching run $run_id"
  if command -v gh >/dev/null 2>&1; then
    gh api -H "Accept: application/vnd.github+json" "/repos/$REPO/actions/runs/$run_id/logs" -o "$OUTDIR/run_${run_id}.zip" || true
  else
    curl -sSfL "https://api.github.com/repos/$REPO/actions/runs/$run_id/logs" -o "$OUTDIR/run_${run_id}.zip" || true
  fi
  if [ -f "$OUTDIR/run_${run_id}.zip" ]; then
    unzip -o "$OUTDIR/run_${run_id}.zip" -d "$OUTDIR/run_${run_id}_unzipped" || true
    # Grep for pinact, zizmor, checkout, persist-credentials, fetch-depth
    rg "pinact-action|zizmor-action|persist-credentials|fetch-depth|actions/checkout" "$OUTDIR/run_${run_id}_unzipped" -n --hidden --glob '!**/.git/**' || true
  else
    echo "run_${run_id}.zip not found or download failed" >&2
  fi
done < "$IDS"

echo "Done. Logs and greps are under $OUTDIR"
