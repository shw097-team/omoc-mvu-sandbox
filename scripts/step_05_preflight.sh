#!/usr/bin/env bash
set -euo pipefail

UTC_TS="$(date -u +"%Y%m%dT%H%M%SZ")"
EVD_DIR="evidence/_preflight/${UTC_TS}"
mkdir -p "${EVD_DIR}"

{
  echo "utc=${UTC_TS}"
  echo "pwd=$(pwd)"
  echo "git_head=$(git rev-parse --short HEAD 2>/dev/null || echo NA)"
  echo "has_gh=$(command -v gh >/dev/null 2>&1 && echo yes || echo no)"
  echo "has_jq=$(command -v jq >/dev/null 2>&1 && echo yes || echo no)"
} > "${EVD_DIR}/env.txt"

echo "preflight ok: ${EVD_DIR}"
