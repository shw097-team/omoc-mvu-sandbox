#!/usr/bin/env bash
set -euo pipefail

# scripts/audit/sentinel_check.sh
# Minimal but fail-closed sentinel audit for OMOC-MVU Control Plane.
# - Detects missing/renamed workflow/script references
# - Detects accidental "diff/patch" pollution inside this script (prevents fake-green)
# - Emits machine-readable JSON summary under evidence/_controlplane/<UTC>/step3_4R/

UTC_NOW="$(date -u +%Y%m%dT%H%M%SZ)"
GIT_SHA="$(git rev-parse --verify HEAD 2>/dev/null || true)"

ROOT="${GITHUB_WORKSPACE:-$(pwd)}"
cd "$ROOT" || exit 1

WF_SENTINEL=".github/workflows/omoc-sentinel.yml"
SCRIPT_PATH="scripts/audit/sentinel_check.sh"
EXPECTED_CALL="./${SCRIPT_PATH}"
EVID_DIR="evidence/_controlplane/${UTC_NOW}/step3_4R"
SUMMARY_JSON="${EVID_DIR}/sentinel_audit_summary.json"

mkdir -p "$EVID_DIR"

issues=()

log() { printf '%s\n' "$*"; }

add_issue() { issues+=("$1"); }

# 0) Anti-patch-pollution guard (your current failure mode)
# Fail if file contains diff headers or if any line starts with '+' (common when pasting unified diff).
# NOTE: We only flag leading '+' at column 1 to avoid breaking legitimate math/strings.
if grep -nE '^(--- |\+\+\+ |@@ )' "$SCRIPT_PATH" >/dev/null 2>&1; then
  add_issue "SCRIPT_PATCH_POLLUTION:diff_headers_detected_in_${SCRIPT_PATH}"
fi
if grep -nE '^\+' "$SCRIPT_PATH" >/dev/null 2>&1; then
  add_issue "SCRIPT_PATCH_POLLUTION:leading_plus_detected_in_${SCRIPT_PATH}"
fi

# 1) Basic structure checks
if [[ ! -d ".github/workflows" ]]; then
  add_issue "MISSING_DIR:.github/workflows"
fi

if [[ ! -f "$WF_SENTINEL" ]]; then
  add_issue "MISSING_WORKFLOW:${WF_SENTINEL}"
else
  # 2) Ensure workflow references this script path (prevent drift)
  # We look for the exact expected call OR chmod+execute lines.
  if ! grep -nF "$EXPECTED_CALL" "$WF_SENTINEL" >/dev/null 2>&1; then
    add_issue "WORKFLOW_DRIFT:${WF_SENTINEL}:expected_ref_not_found:${EXPECTED_CALL}"
  fi
  if ! grep -nE 'chmod\s+\+x\s+\./scripts/audit/sentinel_check\.sh' "$WF_SENTINEL" >/dev/null 2>&1; then
    add_issue "WORKFLOW_DRIFT:${WF_SENTINEL}:expected_chmod_line_not_found"
  fi
fi

# 3) Ensure script file exists and is readable
if [[ ! -f "$SCRIPT_PATH" ]]; then
  add_issue "MISSING_FILE:${SCRIPT_PATH}"
fi

# 4) Emit JSON summary (no jq dependency)
# Escape JSON string (minimal)
json_escape() {
  local s="$1"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/\\r}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

status="PASS"
if (( ${#issues[@]} > 0 )); then
  status="FAIL"
fi

# Build JSON array
issues_json="[]"
if (( ${#issues[@]} > 0 )); then
  issues_json="["
  for i in "${!issues[@]}"; do
    item="$(json_escape "${issues[$i]}")"
    if (( i > 0 )); then
      issues_json+=","
    fi
    issues_json+="\"${item}\""
  done
  issues_json+="]"
fi

cat > "$SUMMARY_JSON" <<EOF
{
  "timestamp_utc": "$(json_escape "$UTC_NOW")",
  "git_sha": "$(json_escape "${GIT_SHA:-}")",
  "repo_root": "$(json_escape "$ROOT")",
  "workflow_sentinel": "$(json_escape "$WF_SENTINEL")",
  "script_path": "$(json_escape "$SCRIPT_PATH")",
  "expected_call": "$(json_escape "$EXPECTED_CALL")",
  "status": "$(json_escape "$status")",
  "issues": $issues_json
}
EOF

log "[SENTINEL] timestamp_utc=$UTC_NOW sha=${GIT_SHA:-}"
log "[SENTINEL] summary_json=$SUMMARY_JSON"
log "[SENTINEL] status=$status"

if [[ "$status" != "PASS" ]]; then
  log "[SENTINEL] issues:"
  for it in "${issues[@]}"; do
    log "  - $it"
  done
  exit 1
fi

exit 0
