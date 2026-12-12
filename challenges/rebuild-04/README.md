# Answer: Turn on automatic garbage collection

In `/etc/nixos/configuration.nix`:

```nix
nix.gc = {
  automatic = true;
  dates = "weekly";
  options = "--delete-older-than 14d";
};
```

```sh
nixos-rebuild switch
systemctl list-timers nix-gc
```

- `switch` builds the system, makes it the boot default (a new generation of
  /nix/var/nix/profiles/system) and activates it now: the `nix-gc` timer
  starts. `systemctl cat nix-gc.service` shows the command it runs.
- Without `options`, the timer never deletes generations, so it frees little.

**Remember:** edit, `nixos-rebuild switch`, then `systemctl list-timers`.
