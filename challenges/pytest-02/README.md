# Answer: Stop at the first failure

```sh
pytest -x
```

- `-x` (`--exitfirst`) stops at the first failure; `--maxfail=3` after
  three. With `--pdb` it drops into the debugger there; `-l` shows local
  variables.

**Remember:** `pytest -x`.
