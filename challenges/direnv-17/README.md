# Answer: Reload when an imported file changes

```sh
sed -i '1i watch_file env.nix' site/.envrc
direnv allow site
```

- nix-direnv reuses its cache until a watched file is newer: it watches
  `flake.nix`, `flake.lock` and `devshell.toml` only. `watch_file FILE...`
  adds more; `watch_dir DIR` a whole folder.
- `nix-direnv-reload` (in `.direnv/bin`, on PATH) rebuilds by hand.

**Remember:** `watch_file` what the flake imports.
