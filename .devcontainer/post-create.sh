#!/usr/bin/env bash
set -u

STAMP="/workspaces/omoc-mvu-sandbox/.devcontainer/_postCreate.ok"
mkdir -p "$(dirname "$STAMP")"

{
  echo "utc_ts=$(date -u +%Y%m%dT%H%M%SZ)"
  echo "whoami=$(whoami)"
  echo "pwd=$(pwd)"
  echo "kernel=$(uname -a)"
} > "$STAMP"

echo "[postCreate] wrote $STAMP"
