# Answer: Sort imports with ruff

```sh
ruff check --select I --fix
```

- `--select` replaces the enabled rules for this run, `--extend-select`
  adds to them; rule codes are prefixes (`I` isort, `E`/`W` pycodestyle,
  `F` pyflakes, `B` bugbear, `UP` pyupgrade, `ALL`). `--ignore E501`.

**Remember:** `ruff check --select I --fix`.
