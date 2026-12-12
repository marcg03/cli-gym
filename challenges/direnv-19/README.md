# Answer: Rebuild a dev shell only by hand

```sh
printf 'nix_direnv_manual_reload\nuse flake\n' > site/.envrc
direnv allow site
nix-direnv-reload     # in site/, when you want the new shell
```

- With `nix_direnv_manual_reload` (before `use flake`), a stale or missing
  cache is only reported ("cache is out of date"). `nix-direnv-reload`
  (`site/.direnv/bin`, on PATH inside) rebuilds it.

**Remember:** `nix_direnv_manual_reload`, then `nix-direnv-reload`.
