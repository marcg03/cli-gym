# Answer: Configure ruff for a project

```toml
[tool.ruff]
line-length = 100

[tool.ruff.lint]
extend-select = ["I"]
```

- Settings go in `[tool.ruff]` (or `ruff.toml`); lint rules in
  `[tool.ruff.lint]` (`select`, `extend-select`, `ignore`,
  `per-file-ignores`), formatter options in `[tool.ruff.format]`.
  `ruff check --show-settings` prints the result.

**Remember:** `[tool.ruff]` + `[tool.ruff.lint] extend-select`.
