# Answer: Inspect a crash in the debugger

```sh
python3 -m pdb crash.py
(Pdb) c          # run until the exception: post-mortem
(Pdb) p total
```

- `python -m pdb` stops at the uncaught exception; `w` (where), `u`/`d`
  (up/down frames), `p`/`pp` expr, `l` (list), `q`. In code,
  `breakpoint()` stops there; `PYTHONBREAKPOINT=0` disables it.
- `pytest --pdb` does the same at a failing test.

**Remember:** `python -m pdb FILE`, `c`, then `p VAR`.
