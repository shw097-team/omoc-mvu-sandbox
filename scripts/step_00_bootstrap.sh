#!/usr/bin/env bash
set -euo pipefail
need_cmd() { command -v "$1" >/dev/null 2>&1 || { echo "Missing required command: $1" >&2; exit 1; }; }
need_cmd git
need_cmd bash
need_cmd timeout
need_cmd tee
command -v jq >/dev/null 2>&1 || echo "WARN: jq not found (recommended)"
command -v gh >/dev/null 2>&1 || echo "WARN: gh not found (recommended)"
mkdir -p docs scripts evidence/_templates .github/workflows
echo "bootstrap ok"
