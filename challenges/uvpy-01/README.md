# Answer: Start a Python project with uv

```sh
uv init greet
```

- Writes `pyproject.toml`, `.python-version`, a README and a starter
  module (plus `git init`). `--app` (default: script-style app),
  `--package` (src layout, `[project.scripts]` command, build backend),
  `--lib` (importable library), `--script x.py` (a single file).
- `uv init` with no name uses the current folder.

**Remember:** `uv init NAME`.
