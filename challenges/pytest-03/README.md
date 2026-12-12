# Answer: Rerun only what failed

```sh
pytest --lf
```

- pytest remembers failures in `.pytest_cache`; `--lf` (`--last-failed`)
  reruns them, `--ff` runs them first and then the rest. `--sw`
  (stepwise) stops at a failure and resumes from it next time.

**Remember:** `pytest --lf`.
