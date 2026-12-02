# Answer: Check a file's syntax without running it

```sh
python3 -m py_compile deploy.py
```

- `py_compile` compiles without running: syntax errors show with their line.
  `compileall` does a whole tree.

**Remember:** `python3 -m py_compile file`.
