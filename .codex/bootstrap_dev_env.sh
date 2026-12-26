#!/usr/bin/env bash
# Create the repository-local Codex validation environment and update only
# Git's local exclude file; no tracked files or global Python packages change.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
venv_dir="$repo_root/.venv"
exclude_file="$(git -C "$repo_root" rev-parse --git-path info/exclude 2>/dev/null || true)"
if [[ "$exclude_file" != /* ]]; then
  exclude_file="$repo_root/$exclude_file"
fi

if [[ ! -x "$venv_dir/bin/python" ]]; then
  python3 -m venv "$venv_dir"
fi

if [[ -n "$exclude_file" ]]; then
  mkdir -p "$(dirname "$exclude_file")"
  touch "$exclude_file"
fi
if [[ -n "$exclude_file" ]] && ! grep -qxF '.venv/' "$exclude_file"; then
  printf '\n# Codex local development environment\n.venv/\n' >> "$exclude_file"
fi

"$venv_dir/bin/python" -m pip install --upgrade pip
"$venv_dir/bin/python" -m pip install -r "$repo_root/.codex/requirements-dev.txt"

printf 'Codex development environment ready at %s\n' "$venv_dir"
printf 'Activate it with: source %s/bin/activate\n' "$venv_dir"
