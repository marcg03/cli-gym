# Answer: Run one check only

```sh
nix build ./site#checks.x86_64-linux.lint
```

- Checks are just derivations under `checks.<system>.<name>`;
  `nix flake check` evaluates every output and builds all of them, and
  building one is plain `nix build` of its attribute.
- `nix flake check --no-build` only evaluates.

**Remember:** one check = `nix build .#checks.<system>.<name>`.
