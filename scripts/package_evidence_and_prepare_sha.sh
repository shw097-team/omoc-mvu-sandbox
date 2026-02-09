#!/usr/bin/env bash
set -euo pipefail

# usage: scripts/package_evidence_and_prepare_sha.sh <ACC_DIR> [--apply]
# If --apply provided, will update root sha256sums file (create if missing).

ACC_DIR="$1"
APPLY="${2:-}" # --apply to actually update root sha256sums

if [[ -z "${ACC_DIR}" || ! -d "${ACC_DIR}" ]]; then
  echo "Usage: $0 <evidence/_acceptance/<UTC_DIR>> [--apply]" >&2
  exit 2
fi

if [[ ! -f "${ACC_DIR}/evidence_bundle.tgz" ]]; then
  echo "ERROR: ${ACC_DIR}/evidence_bundle.tgz not found" >&2
  exit 2
fi

SHA=$(sha256sum "${ACC_DIR}/evidence_bundle.tgz" | awk '{print $1}')
echo "bundle sha256: ${SHA}"

echo "Writing bundle_sha256.txt"
echo "${SHA}" > "${ACC_DIR}/bundle_sha256.txt"

ROOT_SUM_FILE="sha256sums"

if [[ -f "${ROOT_SUM_FILE}" ]]; then
  echo "Found existing ${ROOT_SUM_FILE}. Will prepare update entry." 
  ENTRY="${SHA}  ${ACC_DIR#/}/evidence_bundle.tgz"
  echo "Prepared entry: ${ENTRY}"
  if [[ "${APPLY}" == "--apply" ]]; then
    # If entry exists, replace; else append
    if grep -q "${ACC_DIR#/}/evidence_bundle.tgz" "${ROOT_SUM_FILE}"; then
      sed -i.bak -E "s|^[a-f0-9]{64}  .*/evidence_bundle.tgz$|${ENTRY}|" "${ROOT_SUM_FILE}"
      echo "Updated existing entry in ${ROOT_SUM_FILE}. Backup at ${ROOT_SUM_FILE}.bak"
    else
      echo "${ENTRY}" >> "${ROOT_SUM_FILE}"
      echo "Appended entry to ${ROOT_SUM_FILE}."
    fi
  else
    echo "To apply this change, re-run with --apply which will update ${ROOT_SUM_FILE}."
  fi
else
  echo "No ${ROOT_SUM_FILE} found in repo root. Will NOT create unless --apply provided."
  if [[ "${APPLY}" == "--apply" ]]; then
    echo "${SHA}  ${ACC_DIR#/}/evidence_bundle.tgz" > "${ROOT_SUM_FILE}"
    echo "Created ${ROOT_SUM_FILE} with bundle entry."
  else
    echo "To create ${ROOT_SUM_FILE}, re-run with --apply."
  fi
fi

echo "Done."
