#!/usr/bin/env bash
set -euo pipefail
# Step 2: Extract run IDs and check-run IDs from JSON produced by step1
# Usage: ./diag_checkrun_to_logs_step2_extract_ids.sh <check_runs_json> <output_ids_txt>
if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <check_runs_json> <output_ids_txt>" >&2
  exit 2
fi
IN="$1"
OUT="$2"

jq -r '.check_runs[] | "run_id:\(.check_suite_id) check_run_id:\(.id) name:\(.name) status:\(.status) conclusion:\(.conclusion)"' "$IN" > "$OUT"

echo "Wrote extracted ids to $OUT"
