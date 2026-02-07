#!/usr/bin/env bash
set -euo pipefail

UTC="$(date -u +%Y%m%dT%H%M%SZ)"
OUT="evidence/_local/${UTC}"
mkdir -p "${OUT}"

# IMPORTANT: export for python subprocess
export UTC OUT
CFG1=".opencode/opencode.json"
CFG2="opencode.json"
export CFG1 CFG2

echo "[doctor] utc=$UTC" | tee "${OUT}/opencode_doctor.log"

python3 - <<'PY2'
import json, os
from pathlib import Path

out = Path(os.environ["OUT"])
res = {"utc": os.environ["UTC"], "checks": [], "verdict": "PASS"}

def chk(path: str):
    p = Path(path)
    if not p.exists():
        res["checks"].append({"path": path, "status": "MISSING"})
        return
    try:
        json.loads(p.read_text(encoding="utf-8"))
        res["checks"].append({"path": path, "status": "OK_JSON"})
    except Exception as e:
        res["checks"].append({"path": path, "status": "INVALID_JSON", "error": str(e)})
        res["verdict"] = "FAIL"

chk(os.environ["CFG1"])
chk(os.environ["CFG2"])

(out / "opencode_doctor.json").write_text(json.dumps(res, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
print("opencode_doctor.json written")
PY2

echo "[doctor] done" | tee -a "${OUT}/opencode_doctor.log"
