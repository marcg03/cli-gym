# Answer: Roll back a profile

```sh
nix profile rollback --profile ./system
```

- Write `./system`: a bare `--profile system` fails with `cannot read
  directory ""`.
- It only moves the `system` symlink to the previous generation; nothing is
  rebuilt or deleted, so it is instant.
- Legacy: `nix-env -p system --rollback`.
- On NixOS: `nixos-rebuild switch --rollback` (moves the link and activates it),
  or pick an older entry in the boot menu.

**Remember:** `nix profile rollback` = previous generation, instantly.
