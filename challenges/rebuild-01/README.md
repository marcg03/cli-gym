# Answer: Collect garbage automatically

```nix
nix.gc = {
  automatic = true;
  dates = "weekly";
  options = "--delete-older-than 14d";
};
```

- It adds a `nix-gc` systemd timer that runs `nix-collect-garbage` with the
  options. Without `options` it never deletes generations, so it frees little.
- On your own NixOS machine, after `nixos-rebuild switch`, check it with
  `systemctl list-timers nix-gc`.

**Remember:** `nix.gc.automatic` + `options = "--delete-older-than 14d"`.
