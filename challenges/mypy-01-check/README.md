# Answer: Type-check a file

```sh
mypy app.py > out.txt
```

- mypy checks annotated code (PEP 484) without running it; unannotated
  functions are skipped by default. `mypy .` or a `[tool.mypy]` `files`
  setting for a project; results are cached in `.mypy_cache`.
  `reveal_type(x)` prints what mypy infers.

**Remember:** `mypy FILE`.
