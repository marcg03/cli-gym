# Answer: error: externally-managed-environment

```sh
python3 -m venv .venv
.venv/bin/pip install geo
.venv/bin/python app.py
```

- PEP 668: a Python managed by the OS (Debian, Fedora, Nix) has an
  `EXTERNALLY-MANAGED` file, and pip refuses to install into it. Use a
  venv, `pipx`/`uv tool` for programs, or the distribution's packages
  (on NixOS, `python3.withPackages` or a dev shell).
- `--break-system-packages` overrides it; on NixOS it can't work anyway
  (the store is read-only).

**Remember:** externally-managed → make a venv.
