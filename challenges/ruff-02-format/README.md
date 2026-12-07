# Answer: Format the code

```sh
ruff format
```

- A Black-compatible formatter: one style, few options (`line-length`,
  `quote-style`). `ruff format --check` (CI) fails if anything would
  change, `--diff` shows it. Formatting and linting are separate commands.

**Remember:** `ruff format`.
