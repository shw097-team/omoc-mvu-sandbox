#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -ne 4 ]; then
  echo "Usage: $0 OWNER REPO RUN_ID OUT_ZIP" >&2
  exit 2
fi
OWNER="$1"
REPO="$2"
RUN_ID="$3"
OUT_ZIP="$4"

if [ -z "${GH_READ_TOKEN:-}" ]; then
  echo "GH_READ_TOKEN not set" >&2
  exit 3
fi

AUTH_HEADER="Authorization: Bearer ${GH_READ_TOKEN}"
API_URL="https://api.github.com/repos/${OWNER}/${REPO}/actions/runs/${RUN_ID}/logs"

TMP_HDRS="$(mktemp)"
TMP_OUT="$(mktemp)"

# Request logs and save headers/body; follow redirect if server uses 3xx
echo "Requesting logs for run ${RUN_ID}..." >&2
curl -sS -D "$TMP_HDRS" -H "Accept: application/octet-stream" -H "$AUTH_HEADER" "$API_URL" -o "$TMP_OUT" || true

# If server returned a redirect, follow with -L; otherwise, attempt to treat the response body as zip
STATUS_LINE=$(head -n1 "$TMP_HDRS" || true)
case "$STATUS_LINE" in
  *302*|*301*)
    # Follow redirect and save zip
    curl -sS -L -H "Accept: application/octet-stream" -H "$AUTH_HEADER" "$API_URL" -o "$OUT_ZIP"
    ;;
  *)
    # Try to use the body we already fetched
    if [ -s "$TMP_OUT" ]; then
      mv "$TMP_OUT" "$OUT_ZIP"
    else
      echo "No body received; headers:" >&2
      cat "$TMP_HDRS" >&2
      echo "Failed to download logs for run $RUN_ID" >&2
      echo "Headers saved to $TMP_HDRS" >&2
      exit 4
    fi
    ;;
esac

# Validate zip
if ! unzip -tq "$OUT_ZIP" >/dev/null 2>&1; then
  echo "Downloaded file is not a valid zip: $OUT_ZIP" >&2
  echo "Headers:" >&2
  cat "$TMP_HDRS" >&2
  exit 5
fi

echo "Downloaded and validated $OUT_ZIP" >&2
rm -f "$TMP_HDRS" || true
exit 0
