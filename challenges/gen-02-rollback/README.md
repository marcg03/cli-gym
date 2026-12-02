# Answer: Roll back a profile

```sh
nix-env -p system --rollback
```

- It only moves the `system` symlink to the previous generation; nothing is
  rebuilt or deleted, so it is instant.
- On NixOS: `nixos-rebuild switch --rollback` (moves the link and activates it),
  or pick an older entry in the boot menu.

**Remember:** `--rollback` = previous generation, instantly.
