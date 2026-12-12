# Answer: The lockfile needs to be updated

```sh
cd app
uv lock
```

- `--locked` asserts the lock matches `pyproject.toml` (good for CI);
  `uv lock --check` tests just that. `uv lock` re-resolves only what the
  edit requires. Use `uv add`/`uv remove` to edit and lock in one step.

**Remember:** stale lock → `uv lock` (CI: `--locked`).
