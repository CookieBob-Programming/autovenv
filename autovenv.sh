#!/usr/bin/env bash
#
# autovenv - runs python files always inside a virtual environment.
#
# Every time you call `python`, `python3`, `pip` or `pip3`:
#   - already inside an active venv  -> nothing happens, it runs as usual
#   - otherwise                     -> uses the universal venv at
#                                      ~/.universalvenv (created on first use)
#
# Usage:
#   source /path/to/autovenv.sh   # or install via install.sh
#   python myfile.py
#   pip install requests

: "${AUTOVENV_DIR:=$HOME/.universalvenv}"

_autovenv_base_python() {
    if command -v python >/dev/null 2>&1; then
        command python "$@"
    elif command -v python3 >/dev/null 2>&1; then
        command python3 "$@"
    else
        echo "autovenv: no python interpreter found" >&2
        return 127
    fi
}

_autovenv_ensure_venv() {
    local uv="${AUTOVENV_DIR}"
    if [[ ! -x "${uv}/bin/python" ]]; then
        echo "autovenv: creating universal venv at ${uv}" >&2
        _autovenv_base_python -m venv "${uv}" || return $?
    fi
}

_autovenv_python() {
    if [[ -n "${VIRTUAL_ENV:-}" ]]; then
        _autovenv_base_python "$@"
        return $?
    fi

    _autovenv_ensure_venv || return $?
    "${AUTOVENV_DIR}/bin/python" "$@"
}

_autovenv_pip() {
    if [[ -n "${VIRTUAL_ENV:-}" ]]; then
        command pip "$@"
        return $?
    fi

    _autovenv_ensure_venv || return $?
    "${AUTOVENV_DIR}/bin/python" -m pip "$@"
}

python() { _autovenv_python "$@"; }
python3() { _autovenv_python "$@"; }
pip() { _autovenv_pip "$@"; }
pip3() { _autovenv_pip "$@"; }
