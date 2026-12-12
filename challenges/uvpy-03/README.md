# Answer: Add a dependency with uv

```sh
cd app
uv add ../geo
```

- `uv add` edits `[project] dependencies`, updates `uv.lock` and syncs
  `.venv`, all at once. `uv add 'requests>=2.31'` from PyPI,
  `uv add git+https://...` from git; a local path also lands in
  `[tool.uv.sources]` (`--editable` to link it). `uv remove` undoes it.

**Remember:** `uv add PKG` (pyproject + lock + venv).
