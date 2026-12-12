# Answer: Read the environment from nix eval

```sh
nix eval --impure --raw --expr 'builtins.getEnv "GREETING"' > out.txt
```

- The new CLI evaluates in pure mode by default: `builtins.getEnv` returns `""`,
  and `<nixpkgs>`, `builtins.currentSystem` and absolute paths are refused.
  `--impure` lifts that. `nix-instantiate`, `nix-build` and `nix-shell` are
  impure by default.
- `nix eval -f file` and `--expr` both need `--impure` for these; flakes never
  get them.

**Remember:** `nix eval` is pure by default: `--impure` for getEnv, `<nixpkgs>`, currentSystem.
