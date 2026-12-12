# Answer: Type-check strictly

```sh
mypy --strict app.py > out.txt
```

- `--strict` turns on `--disallow-untyped-defs`, `--warn-return-any`,
  `--no-implicit-reexport` and more; for a project, `strict = true` in
  `[tool.mypy]`. `--check-untyped-defs` checks the bodies of unannotated
  functions without demanding annotations.

**Remember:** `mypy --strict`.
