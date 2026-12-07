# Answer: Let the linter fix what it can

```sh
ruff check --fix
```

- `ruff check` lints (pyflakes, pycodestyle, isort, pyupgrade... rules);
  `--fix` applies safe fixes, `--unsafe-fixes` also the rest (like
  removing an unused variable), `--diff` shows them, `--watch` reruns.
- `ruff rule F401` explains a rule.

**Remember:** `ruff check --fix`.
