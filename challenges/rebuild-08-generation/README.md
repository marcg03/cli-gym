# Answer: Switch to an older generation

```sh
nixos-rebuild list-generations
nix-env -p /nix/var/nix/profiles/system --switch-generation 1
/nix/var/nix/profiles/system/bin/switch-to-configuration switch
```

- A generation is a link `/nix/var/nix/profiles/system-N-link` to a built
  system; `/nix/var/nix/profiles/system` points to the default one. Moving
  that link (`nix-env --switch-generation`, or `--rollback` for the one
  before) chooses what boots; the system's own `switch-to-configuration
  switch` activates it and updates the boot loader.
- `nixos-rebuild switch --rollback` does both, but only one step back.

**Remember:** move the profile link, then `bin/switch-to-configuration switch`.
