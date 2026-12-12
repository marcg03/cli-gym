# Answer: Build a wheel

```sh
python3 -m build --wheel --no-isolation
```

- `python -m build` builds an sdist and a wheel with the backend named in
  `[build-system]`; `--wheel`/`--sdist` pick one. Normally it installs the
  backend in a temporary env (isolation); `--no-isolation` uses yours.
  uv: `uv build`.
- `pip wheel .` works too.

**Remember:** `python -m build` → `dist/*.whl`.
