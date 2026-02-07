#!/usr/bin/env bash
set -euo pipefail
set +H 2>/dev/null || true

UTC="$(date -u +%Y%m%dT%H%M%SZ)"
EVD="evidence/_local/$UTC"
mkdir -p "$EVD" evidence/_templates evidence/_acceptance
exec > >(tee "$EVD/acceptance_wrapper.log") 2>&1

echo "[ctx] utc=$UTC"
echo "[ctx] sha=$(git rev-parse HEAD 2>/dev/null || echo TEMP_CLOSED_NO_GIT)"

# Run SSOT acceptance; capture exit but continue to emit evidence
set +e
timeout 900s bash -lc 'bash scripts/acceptance_local.sh'
RC=$?
set -e
echo "[ctx] acceptance_exit=$RC"

# Locate latest acceptance dir (must exist; else create)
ACC="$(ls -1dt evidence/_acceptance/* 2>/dev/null | head -n 1 || true)"
if [[ -z "${ACC}" ]]; then
  ACC="evidence/_acceptance/${UTC}"
  mkdir -p "$ACC"
fi
echo "[ctx] ACC=$ACC"

# Fail-Closed: templates must exist
for f in verdict.json evidence_index.md gate_report.json; do
  test -f "evidence/_templates/$f" || { echo "FAIL: missing evidence/_templates/$f"; exit 20; }
done

# Ensure artifacts exist (template-backed)
test -f "$ACC/verdict.json" || cp -f evidence/_templates/verdict.json "$ACC/verdict.json"
test -f "$ACC/evidence_index.md" || cp -f evidence/_templates/evidence_index.md "$ACC/evidence_index.md"
test -f "$ACC/gate_report.json" || cp -f evidence/_templates/gate_report.json "$ACC/gate_report.json"

# Ensure bundle exists
if [[ ! -f "$ACC/evidence_bundle.tgz" ]]; then
  tar -czf "$ACC/evidence_bundle.tgz" --exclude='**/.git/**' --exclude='**/node_modules/**' evidence/_local 2>/dev/null || true
fi

SHA="$(sha256sum "$ACC/evidence_bundle.tgz" 2>/dev/null | awk '{print $1}' || true)"
[[ -n "$SHA" ]] || SHA="TEMP_CLOSED_NO_BUNDLE_SHA"
echo "bundle_sha256=$SHA" | tee "$ACC/bundle_sha256.txt"

# Update verdict conservatively (no env required inside python)
python3 - <<PY2
import json
from pathlib import Path
acc = Path(r"""${ACC}""")
p = acc/"verdict.json"
d = json.loads(p.read_text(encoding="utf-8"))
d["run_id"] = "utc:" + r"""${UTC}"""
d["bundle_sha256"] = r"""${SHA}"""
if int(r"""${RC}""") != 0:
    d["verdict"] = "FAIL"
    d["reason"] = (d.get("reason","") + " | acceptance_local.sh failed").strip()
p.write_text(json.dumps(d,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
PY2

echo "[done] $ACC"
ls -la "$ACC" | sed -n '1,200p'
