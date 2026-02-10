#!/usr/bin/env bash
set -euo pipefail

# checkout_retry.sh
# Minimal, auditable retry wrapper around git fetch for GitHub Actions
# Usage (in workflow):
#   env:
#     GITHUB_TOKEN: ${{ secrets.GITHUB_TOKEN }}
#   run: bash scripts/ci/checkout_retry.sh

MAX_RETRIES=5
SLEEPS=(5 15 30 60 90)

TS=$(date -u +%Y%m%dT%H%M%SZ)
ACC_DIR="evidence/_acceptance/${TS}/phase35_checkout_retry_hardening"
mkdir -p "$ACC_DIR"

LOGFILE="$ACC_DIR/checkout_retry.log"
exec 3>&1 4>&2
exec 1>>"$LOGFILE" 2>&1

echo "[$(date -u +%Y-%m-%dT%H:%M:%SZ)Z] checkout_retry.sh start"
echo "Writing logs to $LOGFILE"

# Determine repository URL to fetch
if [ -n "${GITHUB_REPOSITORY:-}" ] && [ -n "${GITHUB_TOKEN:-}" ]; then
  REPO_URL="https://x-access-token:${GITHUB_TOKEN}@github.com/${GITHUB_REPOSITORY}.git"
else
  # Fallback: try to infer from existing git remote or GITHUB_SERVER_URL
  REPO_URL=""
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    REPO_URL=$(git remote get-url origin 2>/dev/null || true)
  fi
  if [ -z "$REPO_URL" ] && [ -n "${GITHUB_SERVER_URL:-}" ] && [ -n "${GITHUB_REPOSITORY:-}" ]; then
    REPO_URL="${GITHUB_SERVER_URL%/}/${GITHUB_REPOSITORY}.git"
  fi
fi

if [ -z "${REPO_URL:-}" ]; then
  echo "ERROR: Could not determine REPO_URL. Aborting (fail-closed)." >&3
  echo "[$(date -u +%Y-%m-%dT%H:%M:%SZ)Z] ERROR: Could not determine REPO_URL" >&1
  exit 128
fi

echo "Repo URL: ${REPO_URL}" >&3

attempt=0
while [ $attempt -lt $MAX_RETRIES ]; do
  attempt=$((attempt+1))
  echo "-------------------------------" >&3
  echo "Attempt $attempt/$MAX_RETRIES - $(date -u +%Y-%m-%dT%H:%M:%SZ)Z" >&3

  # Start from a clean state for deterministic behavior
  rm -rf .git || true
  git init -q

  # Add or update origin remote
  if git remote | grep -q '^origin$'; then
    git remote set-url origin "$REPO_URL"
  else
    git remote add origin "$REPO_URL"
  fi

  # Prefer fetching specific SHA (if provided) to avoid ambiguous refs
  if [ -n "${GITHUB_SHA:-}" ]; then
    echo "Fetching specific SHA: $GITHUB_SHA" >&3
    if git fetch --no-tags --depth=1 origin "$GITHUB_SHA":refs/remotes/origin/ci-temp >/dev/null 2>&1; then
      git checkout -qf refs/remotes/origin/ci-temp || true
      echo "Fetch succeeded (SHA)" >&3
      exec 1>&3 2>&4
      echo "[$(date -u +%Y-%m-%dT%H:%M:%SZ)Z] checkout_retry.sh success"
      exit 0
    else
      rc=$?
      echo "Fetch failed (SHA) rc=$rc" >&3
    fi
  fi

  # Fallback: fetch default refs (shallow)
  echo "Fetching default refs (shallow)" >&3
  if git fetch --no-tags --depth=1 origin >/dev/null 2>&1; then
    # Try to checkout FETCH_HEAD
    if git checkout -qf FETCH_HEAD >/dev/null 2>&1; then
      echo "Fetch succeeded (default)" >&3
      exec 1>&3 2>&4
      echo "[$(date -u +%Y-%m-%dT%H:%M:%SZ)Z] checkout_retry.sh success"
      exit 0
    else
      echo "Checkout FETCH_HEAD failed" >&3
    fi
  else
    rc=$?
    echo "Fetch failed (default) rc=${rc}" >&3
  fi

  # If we reach here, attempt failed
  if [ $attempt -lt $MAX_RETRIES ]; then
    sleep_time=${SLEEPS[$((attempt-1))]:-30}
    echo "Attempt $attempt failed; sleeping ${sleep_time}s before retry" >&3
    sleep $sleep_time
  else
    echo "All $MAX_RETRIES attempts failed. Exiting fail-closed with code 128" >&3
    exec 1>&3 2>&4
    echo "[$(date -u +%Y-%m-%dT%H:%M:%SZ)Z] checkout_retry.sh failed after $MAX_RETRIES attempts" >&1
    exit 128
  fi
done
