# Answer: Set the formatter for nix fmt

```nix
formatter.${system} = self.packages.${system}.tidy;
```
then `cd site && nix fmt`.

- `nix fmt` runs the main program of `formatter.<system>` (passing any
  files you give). Nixpkgs uses `nixfmt` (RFC 166); `treefmt` runs one
  formatter per language.

**Remember:** `formatter.<system>` → `nix fmt`.
