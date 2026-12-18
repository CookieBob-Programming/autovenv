# autovenv

Run Python files inside a virtual environment, always.

`autovenv` wraps the `python` / `python3` / `pip` / `pip3` commands in your shell so that:

- **You are already inside an active virtual environment** — nothing happens. The command runs exactly as before.
- **You are not inside any virtual environment** — the universal venv at `~/.universalvenv` is used. If it does not exist yet, it is created automatically on first use.

This means you never accidentally run Python against your global site-packages: every script runs and every package is installed inside the universal venv unless you explicitly activated a project venv.

## Requirements

- Python 3 (`python` or `python3` must be on your `PATH`)

## Installation

Run the installer from this directory:

```sh
bash install.sh
```

The installer detects your shell and adds a `source` line to the matching config file:

| Shell | File                           | Sources              |
|-------|--------------------------------|----------------------|
| bash  | `~/.bashrc`                    | `autovenv.sh`        |
| zsh   | `~/.zshrc`                     | `autovenv.sh`        |
| fish  | `~/.config/fish/config.fish`   | `autovenv.fish`      |

Then reload your config or open a new terminal:

```sh
source ~/.bashrc   # bash
source ~/.zshrc    # zsh
source ~/.config/fish/config.fish   # fish
```

## Usage

Nothing to learn — just run Python as usual:

```sh
python my_script.py
python3 my_script.py
pip install requests
pip3 install requests
```

The first invocation outside a venv will create `~/.universalvenv` (if missing) and print a short notice. After that it is silent.

## Configuration

The location of the universal venv can be changed with the `AUTOVENV_DIR` environment variable:

```sh
export AUTOVENV_DIR="$HOME/.my-venv"   # before sourcing autovenv
```

## How it works

- `autovenv.sh` (bash/zsh) and `autovenv.fish` (fish) define shell functions that shadow the `python`, `python3`, `pip` and `pip3` commands.
- If the `VIRTUAL_ENV` variable is set (i.e. a venv is active), the functions delegate to the real command unchanged.
- Otherwise they run `$AUTOVENV_DIR/bin/python` (and `$AUTOVENV_DIR/bin/python -m pip` for pip), creating the venv via `python -m venv` when needed.

## Manual setup

Instead of the installer you can source the file directly:

```sh
# bash / zsh
source /path/to/autovenv/autovenv.sh

# fish
source /path/to/autovenv/autovenv.fish
```

## Uninstall

Remove the `# autovenv` block from your rc file, then optionally delete the universal venv:

```sh
rm -rf ~/.universalvenv
```


license: MIT
