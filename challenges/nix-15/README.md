# Answer: Update one input

```sh
nix flake update helpers       # older: nix flake lock --update-input helpers
```

- `flake.lock` pins each input to the exact content it saw, so changes upstream
  are ignored until you update. With no name, `nix flake update` bumps every
  input.

**Remember:** `flake.lock` pins; `nix flake update NAME`.
