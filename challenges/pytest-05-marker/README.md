# Answer: Skip the slow tests

```sh
pytest -m "not slow"
```

- Mark with `@pytest.mark.slow`, declare markers in `pytest.ini` or
  `[tool.pytest.ini_options] markers = [...]` (`--strict-markers` makes
  typos an error). `-m` takes `and`/`or`/`not`. Built-in: `skip`,
  `skipif`, `xfail`, `parametrize`.

**Remember:** `pytest -m "not slow"`.
