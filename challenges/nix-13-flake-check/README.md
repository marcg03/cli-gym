# Answer: Find a broken flake output

```sh
nix flake check --no-build
```

- `flake check` evaluates every output and checks its type: a package must be
  a derivation, an app needs `type` and `program`. `--no-build` skips building
  checks.

**Remember:** `nix flake check`.
