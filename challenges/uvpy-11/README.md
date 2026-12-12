# Answer: Upgrade one locked dependency

```sh
cd app
uv lock --upgrade-package geo
```

- `uv lock` keeps the locked versions while they still fit
  `pyproject.toml`; `-P/--upgrade-package` frees one, `-U/--upgrade` all
  of them. `uv sync` (or `uv run`) then installs it. `uv tree` shows the
  locked graph, `uv tree --outdated` what is behind.

**Remember:** `uv lock -P PKG`.
