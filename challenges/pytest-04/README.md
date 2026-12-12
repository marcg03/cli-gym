# Answer: Run a single test

```sh
pytest test_text.py::test_split
```

- A node id: `file::test`, `file::Class::test`, `file::test[param]`.
  `-v` prints each node id, `--collect-only -q` lists them.

**Remember:** `pytest FILE::TEST`.
