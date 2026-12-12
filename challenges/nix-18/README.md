# Answer: See a setting as Nix uses it

```sh
nix config show max-jobs > out.txt
```

- `nix config show` prints every setting after all sources are merged:
  /etc/nix/nix.conf (NIX_CONF_DIR), ~/.config/nix/nix.conf,
  `NIX_CONFIG`, then `--option`; later wins, and `include` / `!include`
  (no error if missing) read other files in place. With a name, just
  that value.
- `nix config check` looks for common problems.

**Remember:** `nix config show NAME`.
