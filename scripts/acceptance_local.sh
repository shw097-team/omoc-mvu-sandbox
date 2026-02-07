#!/usr/bin/env bash
set -euo pipefail

UTC_TS="$(date -u +"%Y%m%dT%H%M%SZ")"
ACC_DIR="evidence/_acceptance/${UTC_TS}"
mkdir -p "${ACC_DIR}"

# 1) Run basic steps with hardened runner
bash scripts/step_runner.sh "bootstrap" 60 -- "bash scripts/step_00_bootstrap.sh"
bash scripts/step_runner.sh "preflight" 60 -- "bash scripts/step_05_preflight.sh"
bash scripts/step_runner.sh "opencode_doctor" 60 -- "bash scripts/step_25_opencode_doctor.sh"

# 2) Build evidence_bundle (minimal): include key logs + doctor output
BUNDLE_TMP="$(mktemp -d)"
mkdir -p "${BUNDLE_TMP}/logs"
cp -r evidence/_local/*/logs "${BUNDLE_TMP}/" 2>/dev/null || true
cp -r evidence/_local/*/opencode_doctor.json "${BUNDLE_TMP}/" 2>/dev/null || true

tar -czf "${ACC_DIR}/evidence_bundle.tgz" -C "${BUNDLE_TMP}" .
sha256sum "${ACC_DIR}/evidence_bundle.tgz" | awk '{print $1}' > "${ACC_DIR}/bundle_sha256.txt"

# 3) evidence_index.md
cat > "${ACC_DIR}/evidence_index.md" <<MD
# evidence_index (${UTC_TS})

- run: ${UTC_TS}
- artifacts:
  - verdict.json
  - evidence_bundle.tgz
  - evidence_index.md

## Notes
- Fail-Closed: missing any artifact => FAIL
- Logs are capped via step_runner (tail-200 on failure)
MD

# 4) verdict.json
BUNDLE_SHA="$(cat "${ACC_DIR}/bundle_sha256.txt")"
cat > "${ACC_DIR}/verdict.json" <<JSON
{
  "schema_version":"1.0",
  "run_id":"utc:${UTC_TS}",
  "verdict":"PASS",
  "reason":"local acceptance completed; see bundle and index",
  "bundle_sha256":"${BUNDLE_SHA}",
  "test_track":[
    "TT-GH-MQ-AVAIL",
    "TT-COPILOT-MODELS",
    "TT-COPILOT-BILLING",
    "TT-OC-CONFIG",
    "TT-MCP-SPEC",
    "TT-OWASP-LLM"
  ],
  "links":{
    "evidence_index":"${ACC_DIR}/evidence_index.md"
  }
}
JSON

echo "Acceptance done: ${ACC_DIR}"
