# Answer: Accept a flake's binary cache

```sh
nix build ./site#app --accept-flake-config
```

- A flake can ask for settings (`nixConfig`), usually a cache and its key.
  Nix applies them only if you accept: interactively, with
  `--accept-flake-config`, or with `accept-flake-config = true` in nix.conf.
- Accepting lets the flake pick caches you'll download code from; through the
  daemon only `trusted-users` can do it.

**Remember:** flake `nixConfig` needs `--accept-flake-config`.
