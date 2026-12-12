# Answer: A library without type information

```toml
[[tool.mypy.overrides]]
module = ["geo", "geo.*"]
ignore_missing_imports = true
```

- mypy only reads types from packages marked typed (a `py.typed` file,
  PEP 561) or from stub packages (`types-requests`, `pip install
  types-...`). Per module beats a global `ignore_missing_imports`, which
  hides typos too. If you own the library, add `py.typed` to it.

**Remember:** `[[tool.mypy.overrides]] module = "lib"` + `ignore_missing_imports`.
