# Answer: Find a broken flake output

```sh
nix flake check --no-build 2>&1 | grep -o 'checking derivation packages\.x86_64-linux\.[a-z-]*' | tail -n 1 | sed 's/.*\.//' > out.txt
```

- `flake check` evaluates every output and checks its type: a package must be
  a derivation, an app needs `type` and `program`. `--no-build` skips building
  checks.

**Remember:** `nix flake check`.
