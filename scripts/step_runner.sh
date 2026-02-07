#!/usr/bin/env bash
set -euo pipefail

STEP_NAME="${1:-}"
TIMEOUT_SEC="${2:-}"
shift 2 || true

if [[ "${1:-}" != "--" ]]; then
  echo "Usage: step_runner.sh <step_name> <timeout_sec> -- <command...>" >&2
  exit 2
fi
shift

UTC_TS="$(date -u +"%Y%m%dT%H%M%SZ")"
EVD_DIR="evidence/_local/${UTC_TS}"
LOG_DIR="${EVD_DIR}/logs"
mkdir -p "${LOG_DIR}"

LOG_FILE="${LOG_DIR}/${STEP_NAME}.log"

trap 'echo "ERROR in step: '"${STEP_NAME}"'"; echo "---- tail -n 200 '"${LOG_FILE}"' ----"; tail -n 200 "${LOG_FILE}" || true' ERR

echo "==> [${STEP_NAME}] timeout=${TIMEOUT_SEC}s cmd=$*" | tee -a "${LOG_FILE}"

# Prevent output flood: user can post-filter in called commands.
timeout "${TIMEOUT_SEC}" bash -lc "$*" 2>&1 | tee -a "${LOG_FILE}" >/dev/null

echo "==> [${STEP_NAME}] OK" | tee -a "${LOG_FILE}"
