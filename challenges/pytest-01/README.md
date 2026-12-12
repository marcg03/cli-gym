# Answer: Run only some tests

```sh
pytest -k unicode
```

- `-k` takes an expression over test names: `-k "unicode and not width"`.
  A single test: `pytest test_text.py::test_split`. `-m slow` selects by
  marker, `--collect-only` lists without running.

**Remember:** `pytest -k EXPR`.
