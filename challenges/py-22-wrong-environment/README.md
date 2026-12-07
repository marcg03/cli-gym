# Answer: Installed, but ModuleNotFoundError

```sh
pip --version          # pip ... from /root/tools/lib/... : another env
.venv/bin/python -m pip install geo
```

- Each Python has its own site-packages, and the `pip` first on PATH may
  belong to another one. `python -m pip` always installs for that very
  Python; `python -c 'import sys; print(sys.executable, sys.path)'` shows
  where it looks.

**Remember:** `python -m pip`, not bare `pip`.
