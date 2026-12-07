# Answer: Tests can't import the project

```toml
[tool.pytest.ini_options]
pythonpath = ["src"]
```

- The src layout keeps the code off `sys.path` on purpose, so tests run
  against an installed copy. Either install it (`pip install -e .`,
  `uv sync` / `uv run pytest` do it for you) or add `pythonpath`.

**Remember:** src layout → install it, or `pythonpath = ["src"]`.
