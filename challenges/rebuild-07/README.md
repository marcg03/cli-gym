# Answer: Go back to the previous generation

```sh
nixos-rebuild switch --rollback
systemctl status gym-app
```

- `--rollback` moves the system profile back one generation and activates
  it: the same as picking the older entry in the boot menu, but without a
  reboot, and it stays the default. `nixos-rebuild list-generations` shows
  them.
- Running `/nix/var/nix/profiles/system-1-link/bin/switch-to-configuration
  switch` alone would activate it, but the next boot would bring back the
  broken one.
- /etc/nixos/configuration.nix still has the bad change: fix it before the
  next rebuild.

**Remember:** `nixos-rebuild switch --rollback`.
