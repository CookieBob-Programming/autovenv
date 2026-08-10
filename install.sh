#!/usr/bin/env bash
#
# Installs autovenv for bash, zsh and fish by adding a source line to
# the appropriate rc file.
#
# Usage: bash install.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

install() {
    local rc line
    case "${SHELL:-}" in
        *fish)
            rc="$HOME/.config/fish/config.fish"
            line="source ${SCRIPT_DIR}/autovenv.fish"
            ;;
        *zsh)
            rc="$HOME/.zshrc"
            line="source ${SCRIPT_DIR}/autovenv.sh"
            ;;
        *)
            rc="$HOME/.bashrc"
            line="source ${SCRIPT_DIR}/autovenv.sh"
            ;;
    esac

    mkdir -p "$(dirname "$rc")"

    if [[ -f "$rc" ]] && grep -qF "${line}" "$rc"; then
        echo "autovenv: already installed in ${rc}"
    else
        printf '\n# autovenv\n%s\n' "${line}" >>"$rc"
        echo "autovenv: added to ${rc}"
    fi

    echo "autovenv: run 'source ${rc}' or start a new terminal"
}

install
