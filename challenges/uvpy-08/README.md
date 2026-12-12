# Answer: Run a tool without installing it

```sh
uvx --from ./mdcount mdcount notes.md > out.txt
```

- `uvx` (= `uv tool run`) runs a tool in a cached throwaway environment.
  From PyPI the package usually has the command's name: `uvx ruff check`,
  `uvx black@24.1 .`; `--from` when they differ.

**Remember:** `uvx CMD` / `uvx --from PKG CMD`.
