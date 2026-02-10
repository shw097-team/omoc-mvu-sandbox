#!/usr/bin/env bash
# Simple verdict generator (template)
set -euo pipefail

EVIDENCE_DIR="$1"
OUT="$EVIDENCE_DIR/verdict.json"

pass=true
jq -n '{pass:true, gates:{}}' > "$OUT.tmp"

check_file(){
  local gate=$1
  local file=$2
  if [ -f "$file" ]; then
    jq --arg g "$gate" --arg f "$file" '.gates[$g] = {found:true, path:$f}' "$OUT.tmp" > "$OUT.tmp2" && mv "$OUT.tmp2" "$OUT.tmp"
  else
    jq --arg g "$gate" --arg f "$file" '.gates[$g] = {found:false, path:$f}' "$OUT.tmp" > "$OUT.tmp2" && mv "$OUT.tmp2" "$OUT.tmp"
    pass=false
  fi
}

check_file pinact "$EVIDENCE_DIR/skills/pinact.stdout"
check_file zizmor "$EVIDENCE_DIR/skills/zizmor.stdout"
check_file scorecard "$EVIDENCE_DIR/skills/scorecard/results.sarif"

jq --arg pass "$pass" '.pass = ($pass == "true")' "$OUT.tmp" > "$OUT" && rm "$OUT.tmp"

echo "Wrote $OUT"
