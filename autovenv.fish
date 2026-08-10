# autovenv - fish version
#
# Runs python files always inside a virtual environment.
#
#   - already inside an active venv  -> nothing happens, it runs as usual
#   - otherwise                     -> uses the universal venv at
#                                      ~/.universalvenv (created on first use)

if not set -q AUTOVENV_DIR
    set -g AUTOVENV_DIR "$HOME/.universalvenv"
end

function _autovenv_base_python
    if command -q python
        command python $argv
    else if command -q python3
        command python3 $argv
    else
        echo "autovenv: no python interpreter found" >&2
        return 127
    end
end

function _autovenv_ensure_venv
    if not test -x "$AUTOVENV_DIR/bin/python"
        echo "autovenv: creating universal venv at $AUTOVENV_DIR" >&2
        _autovenv_base_python -m venv "$AUTOVENV_DIR"
        or return $status
    end
end

function _autovenv_python
    if set -q VIRTUAL_ENV
        _autovenv_base_python $argv
        return $status
    end

    _autovenv_ensure_venv
    or return $status

    "$AUTOVENV_DIR/bin/python" $argv
end

function _autovenv_pip
    if set -q VIRTUAL_ENV
        command pip $argv
        return $status
    end

    _autovenv_ensure_venv
    or return $status

    "$AUTOVENV_DIR/bin/python" -m pip $argv
end

function python
    _autovenv_python $argv
end

function python3
    _autovenv_python $argv
end

function pip
    _autovenv_pip $argv
end

function pip3
    _autovenv_pip $argv
end
