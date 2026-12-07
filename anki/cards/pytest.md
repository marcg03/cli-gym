# pytest

## discovery
How does pytest find tests?
---
Files `test_*.py` or `*_test.py` (under `testpaths` or the current
folder), functions named `test*` and methods of classes named `Test*`
(without `__init__`). `--collect-only` shows what it found.

## assert
Why plain `assert` in pytest, not `self.assertEqual`?
---
pytest rewrites assert statements in test modules so a failure shows the
values on both sides and a diff. `pytest.raises(ValueError)` checks
exceptions, `pytest.approx` floats.

## fixtures (medium)
What is a fixture?
---
A function marked `@pytest.fixture` that a test requests by naming it as
an argument; it can `yield` to clean up after. Scope: `function`
(default), `class`, `module`, `session`. Shared fixtures go in
`conftest.py`, found automatically for its folder and below.

## config
Where does pytest read its configuration?
---
`pytest.ini`, `[tool.pytest.ini_options]` in pyproject.toml, `tox.ini` or
`setup.cfg`: `testpaths`, `addopts` (default flags), `markers`,
`pythonpath`, `filterwarnings`. The folder of that file is the rootdir.

## exit-codes (medium)
pytest's exit codes?
---
0 all passed, 1 some failed, 2 interrupted, 3 internal error, 4 usage
error, 5 no tests collected (a CI trap when a filter matches nothing).
