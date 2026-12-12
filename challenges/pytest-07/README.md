# Answer: Test file output in a temporary folder

```python
from notes import save

def test_save(tmp_path):
    f = tmp_path / "a.txt"
    save(f, "hi")
    assert f.read_text() == "hi"
```

- A fixture is requested by naming it as an argument. Built-ins:
  `tmp_path` (a fresh `pathlib.Path`), `monkeypatch` (env, attributes),
  `capsys` (captured output), `caplog`. Your own go in `conftest.py`
  with `@pytest.fixture`; `pytest --fixtures` lists them.

**Remember:** `def test_x(tmp_path):`.
