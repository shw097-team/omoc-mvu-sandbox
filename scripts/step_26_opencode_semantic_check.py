#!/usr/bin/env python3
"""
Semantic checker for opencode.json per OMOC-MVU Phase3.5 SSOT.
Produces evidence/_local/<UTC>/opencode_doctor.json with checks, issues and verdict.

Rules implemented (minimal, SSOT-aligned):
- prefer .opencode/opencode.json if present and valid, else opencode.json
- permission must be an object
- permission.webfetch == "deny"
- any permission key starting with "mcp_" must not be "allow"
- write whitelist must be subset of allowed list [evidence/**, .github/workflows/**, docs/**, scripts/**]
- agent.current.mode must exist
- non-Chef agent entries (if present) must have call_omo_agent == "deny"

Exit codes: 0 => PASS (no critical issues), 2 => FAIL (critical semantic issues)
"""
import json
import os
from pathlib import Path
from datetime import datetime

UTC = datetime.utcnow().strftime('%Y%m%dT%H%M%SZ')
OUT = Path('evidence') / '_local' / UTC
OUT.mkdir(parents=True, exist_ok=True)

CFG1 = Path('.opencode/opencode.json')
CFG2 = Path('opencode.json')

def load_json(p: Path):
    try:
        text = p.read_text(encoding='utf-8')
        return json.loads(text), None
    except Exception as e:
        return None, str(e)

primary_path = None
primary_cfg = None
err = None
if CFG1.exists():
    cfg, err = load_json(CFG1)
    if cfg is not None:
        primary_path = str(CFG1)
        primary_cfg = cfg

if primary_cfg is None and CFG2.exists():
    cfg, err2 = load_json(CFG2)
    if cfg is not None:
        primary_path = str(CFG2)
        primary_cfg = cfg
    else:
        if err is None:
            err = err2

res = {"utc": UTC, "checks": [], "issues": [], "verdict": "PASS"}

if primary_cfg is None:
    res['checks'].append({"path": str(CFG1), "status": "MISSING_OR_INVALID"})
    res['checks'].append({"path": str(CFG2), "status": "MISSING_OR_INVALID"})
    res['issues'].append({"level": "critical", "msg": "No valid opencode config found"})
    res['verdict'] = 'FAIL'
    (OUT / 'opencode_doctor.json').write_text(json.dumps(res, indent=2, ensure_ascii=False), encoding='utf-8')
    print('No valid opencode config found; wrote opencode_doctor.json')
    raise SystemExit(2)

# Check permission exists and is object
perm = primary_cfg.get('permission')
if perm is None or not isinstance(perm, dict):
    res['issues'].append({"level": "critical", "msg": "permission key missing or not object"})
    res['verdict'] = 'FAIL'
else:
    res['checks'].append({"path": primary_path, "status": "permission_object_present"})
    # webfetch
    webfetch = perm.get('webfetch')
    if webfetch != 'deny':
        res['issues'].append({"level": "critical", "msg": f"permission.webfetch != 'deny' (found: {webfetch})"})
        res['verdict'] = 'FAIL'
    # mcp_* keys
    for k,v in perm.items():
        if k.startswith('mcp_'):
            if v == 'allow':
                res['issues'].append({"level": "critical", "msg": f"permission.{k} is 'allow' (must not be)"})
                res['verdict'] = 'FAIL'
    # write whitelist check
    write_allowed = ['evidence/**', '.github/workflows/**', 'docs/**', 'scripts/**']
    write_map = perm.get('write') or {}
    if isinstance(write_map, dict):
        for wk in write_map.keys():
            if wk not in write_allowed and write_map.get(wk) == 'allow':
                res['issues'].append({"level": "warning", "msg": f"write allow on unexpected path: {wk}"})
    else:
        # if write is not dict, warn
        res['issues'].append({"level": "warning", "msg": "permission.write is not an object"})

# agent checks
agent = primary_cfg.get('agent')
if not agent or not isinstance(agent, dict):
    res['issues'].append({"level": "warning", "msg": "agent block missing or not object"})
else:
    current = agent.get('current')
    if not current or not isinstance(current, dict) or 'mode' not in current:
        res['issues'].append({"level": "critical", "msg": "agent.current.mode missing"})
        res['verdict'] = 'FAIL'
    # Check per-agent call_omo_agent deny if agent entries present
    for name, entry in agent.items():
        if name == 'current':
            continue
        if isinstance(entry, dict):
            # Assume 'Chef' agent name contains 'chef' (best-effort); if not chef, require call_omo_agent deny
            if 'chef' not in name.lower():
                val = entry.get('call_omo_agent')
                if val != 'deny':
                    res['issues'].append({"level": "critical", "msg": f"agent {name} missing call_omo_agent == 'deny' (found: {val})"})
                    res['verdict'] = 'FAIL'

(OUT / 'opencode_doctor.json').write_text(json.dumps(res, indent=2, ensure_ascii=False), encoding='utf-8')
print('Semantic check complete; wrote', str(OUT / 'opencode_doctor.json'))
if res['verdict'] == 'FAIL':
    raise SystemExit(2)
else:
    raise SystemExit(0)
