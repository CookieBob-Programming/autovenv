#!/usr/bin/env bash
#
# Updates autovenv:
#   - refreshes the source lines for bash, zsh and fish
#   - upgrades pip inside the universal venv (if it exists)
#
# Usage: bash update.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
: "${AUTOVENV_DIR:=$HOME/.universalvenv}"

add_if_missing() {
    local rc="$1" line="$2"
    mkdir -p "$(dirname "$rc")"
    if [[ -f "$rc" ]] && grep -qF "$line" "$rc"; then
        echo "autovenv: already present in ${rc}"
    else
        printf '\n# autovenv\n%s\n' "$line" >>"$rc"
        echo "autovenv: added to ${rc}"
    fi
}

add_if_missing "$HOME/.bashrc" "source ${SCRIPT_DIR}/autovenv.sh"
add_if_missing "$HOME/.zshrc" "source ${SCRIPT_DIR}/autovenv.sh"
add_if_missing "$HOME/.config/fish/config.fish" "source ${SCRIPT_DIR}/autovenv.fish"

if [[ -x "${AUTOVENV_DIR}/bin/python" ]]; then
    echo "autovenv: upgrading pip in ${AUTOVENV_DIR}"
    "${AUTOVENV_DIR}/bin/python" -m pip install --upgrade pip
fi

echo "autovenv: update complete"
