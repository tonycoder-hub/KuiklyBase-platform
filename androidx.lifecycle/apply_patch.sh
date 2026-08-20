#!/bin/bash
# Apply the androidx.lifecycle 2.8.0 OpenHarmony patch.
# The patch filename is ov-androidx.lifecycle-2.8.0.patch (not 1.8.0).

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PATCH_FILE="${SCRIPT_DIR}/ov-androidx.lifecycle-2.8.0.patch"

if [ ! -f "${PATCH_FILE}" ]; then
    echo "Error: patch file not found: ${PATCH_FILE}" >&2
    exit 1
fi

git apply "${PATCH_FILE}"
echo "Applied ov-androidx.lifecycle-2.8.0.patch"
