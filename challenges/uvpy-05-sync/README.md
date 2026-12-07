# Answer: Clean up a hand-modified environment

```sh
cd app
uv sync
```

- `uv sync` is exact: it installs what `uv.lock` lists and removes the
  rest (`--inexact` keeps extras). `uv sync --locked` fails if the lock
  is out of date instead of updating it (for CI); `--frozen` uses the
  lock without checking it.

**Remember:** `uv sync` makes .venv equal the lock.
