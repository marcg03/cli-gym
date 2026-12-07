# uv, the Python project manager

## what
What is uv?
---
One fast tool (in Rust) covering pip, venv, pip-tools, pipx, pyenv and
poetry: `uv pip`/`uv venv` as drop-ins, projects (`uv init/add/lock/sync/
run`), tools (`uv tool`, `uvx`), Python versions (`uv python`), building
and publishing (`uv build`, `uv publish`).

## project-files (medium)
What files make a uv project, and which go in git?
---
`pyproject.toml` (your ranges), `uv.lock` (exact versions for every
platform, commit it), `.python-version` (commit it), `.venv` (never
commit: rebuilt from the lock).

## run-vs-sync (medium)
`uv run` vs `uv sync` vs `uv lock`?
---
`uv lock` updates `uv.lock` from pyproject.toml. `uv sync` locks if
needed, then makes `.venv` exactly match the lock. `uv run` does both
before running a command, so it never runs against a stale env.

## locked-frozen (medium)
`--locked` vs `--frozen`?
---
`--locked`: fail if `uv.lock` doesn't match pyproject.toml (CI).
`--frozen`: use `uv.lock` as is, without checking it. With neither, uv
updates the lock as needed.

## tool-vs-run (medium)
`uv tool install` / `uvx` vs `uv add --dev`?
---
`uv tool`/`uvx`: a program for you, in its own env, any folder (ruff,
httpie). `uv add --dev`: part of the project, locked with it, run with
`uv run`, the same version for every contributor (pytest, mypy).

## python-versions
How does uv choose and get a Python?
---
`.python-version` or `--python`, within `requires-python`; it looks for
installed ones (`uv python list`) and downloads a managed build if missing
(`uv python install 3.12`). On NixOS set `UV_PYTHON_DOWNLOADS=never` (or
`python-downloads = "never"`) and point it at a Nix Python.

## workspaces (hard)
What is a uv workspace?
---
Several packages in one repo sharing one `uv.lock` and `.venv`: the root
pyproject has `[tool.uv.workspace] members = ["packages/*"]`, members
depend on each other with `{ workspace = true }` in `[tool.uv.sources]`.
`uv run --package NAME` picks one.

## sources (medium)
What is `[tool.uv.sources]`?
---
Where uv gets a dependency instead of the index: `{ path = "../geo",
editable = true }`, `{ git = "https://...", tag = "v1" }`, `{ index =
"pytorch" }`, `{ workspace = true }`. Other tools ignore it, so the
standard `dependencies` entry stays a plain name.

## pip-interface
Which uv commands mirror pip and pip-tools?
---
`uv venv`, `uv pip install/uninstall/list/freeze/show/tree`,
`uv pip compile requirements.in -o requirements.txt` (pip-compile),
`uv pip sync requirements.txt` (pip-sync). They act on the active venv or
`.venv`, never the system Python unless `--system`.
