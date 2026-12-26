# Codex development environment

This repository does not use `AGENTS.md` for local environment setup. That
file is managed by `central-agent`.

Use the repository-local Python virtual environment for validation. Do not
install these tools globally on macOS.

If `.venv` is absent, run:

```bash
bash .codex/bootstrap_dev_env.sh
```

Then activate it:

```bash
source .venv/bin/activate
```

The environment provides `pytest`, `ruff`, `bandit`, `pip-audit` and `PyYAML`.
Run the repository's documented validation command after activation. If the
repository has no Python test suite, the bootstrap remains available for
shared Codex tooling and must not be treated as evidence that the project is
Python-based.

Do not version `.venv`. Do not change `AGENTS.md` to install or document these
dependencies.
