#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ROLE_ID="philosophist"
CONFIG_ROOT="${XDG_CONFIG_HOME:-$HOME/.config}"
TARGET_DIR="${CONFIG_ROOT}/nuo/roles/${ROLE_ID}"

rm -rf "${TARGET_DIR}"
mkdir -p "${TARGET_DIR}"

cp "${SCRIPT_DIR}/role.toml" "${TARGET_DIR}/role.toml"
cp "${SCRIPT_DIR}/prompt.md" "${TARGET_DIR}/prompt.md"

if [[ -d "${SCRIPT_DIR}/tools" ]]; then
    mkdir -p "${TARGET_DIR}/tools"
    find "${SCRIPT_DIR}/tools" -maxdepth 1 -type f -name '*.wasm' -exec cp {} "${TARGET_DIR}/tools/" \;
fi

echo "Installed Nuo role plugin '${ROLE_ID}' to ${TARGET_DIR}"
