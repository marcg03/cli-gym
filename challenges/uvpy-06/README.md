# Answer: Pin the project's Python version

```sh
uv python list    # which Pythons uv can see
cd app
uv python pin 3.13
```

- Writes `.python-version`, which `uv run`/`uv sync`/`uv venv` use. uv can
  also download Pythons (`uv python install 3.12`); on NixOS set
  `UV_PYTHON_DOWNLOADS=never` and use Nix's.
- `requires-python` in pyproject.toml is the range allowed; the pin is
  the one used.

**Remember:** `uv python pin X.Y` → `.python-version`.
