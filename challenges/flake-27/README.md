# Answer: A package broken only on another platform

```sh
nix flake check --no-build --all-systems ./site
echo scan > out.txt
```

- `nix flake check` only looks at the outputs for the machine it runs on. The
  others get one warning, "omitted these incompatible systems", and it still
  exits 0.
- `--all-systems` evaluates them all. Evaluating needs no ARM machine, only
  building does, so add `--no-build` when the flake has checks.
- `nix flake show` takes `--all-systems` too.

**Remember:** a passing `nix flake check` covers your system only.
