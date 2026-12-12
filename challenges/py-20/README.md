# Answer: Run a package as a program

```sh
python3 -m tool > out.txt
```

- `-m` finds the module on `sys.path` and runs it as `__main__`; for a
  package, its `__main__.py`. Unlike `python tool/__main__.py`, relative
  imports inside the package work, and the current folder is on the path.
- Same for tools: `python -m pip`, `python -m venv`, `python -m http.server`.

**Remember:** `python -m PKG` runs `PKG/__main__.py`.
