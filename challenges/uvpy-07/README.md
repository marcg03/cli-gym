# Answer: Install a Python CLI tool

```sh
uv tool install ./mdcount
```

- Like pipx: each tool gets its own venv, its commands are linked into
  `~/.local/bin`. Normally from PyPI: `uv tool install ruff`.
  `uv tool list`, `uv tool upgrade --all`, `uv tool uninstall`.

**Remember:** `uv tool install PKG` (pipx).
