# Answer: Try a change without keeping it

In `/etc/nixos/configuration.nix`: `time.timeZone = "Europe/Zurich";`, then

```sh
nixos-rebuild test
```

- `test` builds and activates the system now, but adds no generation and
  leaves the boot default alone: a reboot returns to the old one. Handy for
  risky changes (network, firewall) on a remote machine.
- `switch` = activate + boot default; `boot` = boot default only;
  `build` = neither (just `./result`); `dry-activate` shows what would change.

**Remember:** `nixos-rebuild test`: active now, gone after reboot.
