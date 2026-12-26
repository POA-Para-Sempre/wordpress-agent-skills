#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
venv_dir="$repo_root/.venv"
exclude_file="$repo_root/.git/info/exclude"

if [[ ! -x "$venv_dir/bin/python" ]]; then
  python3 -m venv "$venv_dir"
fi

if [[ -f "$exclude_file" ]] && ! grep -qxF '.venv/' "$exclude_file"; then
  printf '\n# Codex local development environment\n.venv/\n' >> "$exclude_file"
fi

"$venv_dir/bin/python" -m pip install --upgrade pip
"$venv_dir/bin/python" -m pip install -r "$repo_root/.codex/requirements-dev.txt"

printf 'Codex development environment ready at %s\n' "$venv_dir"
printf 'Activate it with: source %s/bin/activate\n' "$venv_dir"
