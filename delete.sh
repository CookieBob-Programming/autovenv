#!/usr/bin/env bash
#
# Removes autovenv:
#   - deletes the autovenv source lines from the bash, zsh and fish configs
#   - optionally removes the universal venv (prompts unless --yes is given)
#
# Usage: bash delete.sh [--yes]
echo "starting delete!"
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
: "${AUTOVENV_DIR:=$HOME/.universalvenv}"

remove_block() {
    local rc="$1"
    if [[ ! -f "$rc" ]]; then
        echo "autovenv: no config at ${rc}"
        return 0
    fi

    awk -v dir="$SCRIPT_DIR" '
        /^# autovenv$/ { next }
        index($0, "source " dir "/autovenv.sh") { next }
        index($0, "source " dir "/autovenv.fish") { next }
        { print }
    ' "$rc" > "${rc}.tmp"

    if cmp -s "$rc" "${rc}.tmp"; then
        rm -f "${rc}.tmp"
        echo "autovenv: not found in ${rc}"
    else
        mv "${rc}.tmp" "$rc"
        echo "autovenv: removed from ${rc}"
    fi
}

remove_block "$HOME/.bashrc"
remove_block "$HOME/.zshrc"
remove_block "$HOME/.config/fish/config.fish"

if [[ -d "$AUTOVENV_DIR" ]]; then
    if [[ "${1:-}" == "--yes" || "${1:-}" == "-y" ]]; then
        answer="y"
    else
        read -r -p "autovenv: also remove ${AUTOVENV_DIR}? [y/N] " answer
    fi
    if [[ "$answer" == "y" || "$answer" == "Y" ]]; then
        rm -rf "$AUTOVENV_DIR"
        echo "autovenv: removed ${AUTOVENV_DIR}"
    else
        echo "autovenv: kept ${AUTOVENV_DIR}"
    fi
fi

echo "autovenv: done"
