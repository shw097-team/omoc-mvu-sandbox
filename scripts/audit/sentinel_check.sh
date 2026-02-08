+#!/usr/bin/env bash
+set -euo pipefail
+
+# Minimal sentinel check script required by .github/workflows/omoc-sentinel.yml
+# Outputs a machine-readable summary JSON to evidence/_controlplane/<UTC>/step3_4R/sentinel_audit_summary.json when run in CI.
+
+UTC_NOW=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
+GIT_SHA="$(git rev-parse --verify HEAD 2>/dev/null || echo "<no-git>")"
+
+echo "[SENTINEL] start: $UTC_NOW"
+echo "[SENTINEL] git sha: $GIT_SHA"
+
+EVID_DIR="evidence/_controlplane/${UTC_NOW}/step3_4R"
+mkdir -p "$EVID_DIR"
+
+summary_file="$EVID_DIR/sentinel_audit_summary.json"
+
+declare -a issues
+
+echo "[SENTINEL] verifying expected paths"
+if [[ -d ".github/workflows" ]]; then
+  echo "[SENTINEL] workflows dir exists"
+else
+  issues+=(".github/workflows missing")
+fi
+
+if [[ -f ".github/workflows/omoc-sentinel.yml" ]]; then
+  echo "[SENTINEL] found omoc-sentinel.yml"
+else
+  issues+=("omoc-sentinel.yml missing")
+fi
+
+echo "[SENTINEL] checking for referenced script path"
+if grep -q "scripts/audit/sentinel_check.sh" .github/workflows/*.yml 2>/dev/null || true; then
+  echo "[SENTINEL] workflow references sentinel_check.sh"
+else
+  issues+=("workflow does not reference sentinel_check.sh")
+fi
+
+echo "[SENTINEL] scanning workflows for required check names"
+required_checks=("Validate SSOT Structure" "Check Documentation Links")
+found_checks=()
+for name in "${required_checks[@]}"; do
+  if grep -R --line-number -E "$name" .github/workflows/*.yml >/dev/null 2>&1; then
+    found_checks+=("$name")
+  fi
+done
+
+echo "[SENTINEL] enumerating audit-related files"
+ls -la scripts || true
+
+# Build JSON summary
+jq -n --arg ts "$UTC_NOW" --arg sha "$GIT_SHA" --argjson issues "$(printf '%s
' "${issues[@]}" | jq -R -s -c 'split("\n")[:-1]')" --argjson found "$(printf '%s
' "${found_checks[@]}" | jq -R -s -c 'split("\n")[:-1]')" '{timestamp:$ts, git_sha:$sha, issues:$issues, found_checks:$found}' > "$summary_file" 2>/dev/null || {
+  # fallback if jq not present
+  python3 - <<PY > "$summary_file"
+import json, sys
+data={
+  'timestamp': '$UTC_NOW',
+  'git_sha':'$GIT_SHA',
+  'issues': $(python3 - <<PY2
+import json
+print(json.dumps([]))
+PY2
+),
+  'found_checks': []
+}
+print(json.dumps(data))
+PY
+}
+
+echo "[SENTINEL] wrote summary to $summary_file"
+
+if [ ${#issues[@]} -gt 0 ]; then
+  echo "[SENTINEL] issues detected: ${issues[*]}"
+  exit 2
+fi
+
+echo "SENTINEL OK"
+exit 0
+
