# Answer: Name the result link

```sh
nix build ./site#docs -o docs-build
```

- `-o` / `--out-link` names the GC root link; `--no-link` makes none.
- `nix-build` has the same `-o`.

**Remember:** `nix build -o NAME`.
