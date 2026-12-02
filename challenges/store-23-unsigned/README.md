# Answer: Copy from an unsigned cache

```sh
nix copy --from "file://$PWD/cache" "$(nix eval --raw -f pkgs.nix app.outPath)"
# error: cannot add path ... because it lacks a signature by a trusted key
nix copy --no-check-sigs --from "file://$PWD/cache" "$(nix eval --raw -f pkgs.nix app.outPath)"
```

- Nix refuses unsigned paths (`require-sigs = true`), because a path is code
  you will run. `--no-check-sigs` skips that for one copy.
- The lasting fix is to sign the cache and add its public key to
  `nix.settings.trusted-public-keys`. Through the daemon, only
  `trusted-users` may use `--no-check-sigs` or add substituters.

**Remember:** "lacks a signature by a trusted key" = trust the key, or `--no-check-sigs`.
