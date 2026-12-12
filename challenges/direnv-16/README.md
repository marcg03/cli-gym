# Answer: Load a shell.nix on cd

```sh
echo 'use nix' > legacy/.envrc
direnv allow legacy
```

- `use nix` loads `shell.nix` (or `default.nix`) as `nix-shell` would;
  `use nix -p jq` or `use nix other.nix` work too. nix-direnv caches it
  in `.direnv/nix-profile-*` and watches `shell.nix` / `default.nix`.

**Remember:** `use nix` for shell.nix, `use flake` for flakes.
