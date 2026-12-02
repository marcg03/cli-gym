# Answer: Turn off one thing facter detects

```nix
hardware.facter.detected.dhcp.enable = false;
```

- Everything facter turns on lives under `hardware.facter.detected.*`, one
  switch per part (`dhcp`, `graphics`, `bluetooth`, `virtualisation.*`, ...).
  The rest of the report still applies.
- Find them with `nix eval .#nixosConfigurations.<host>.options.hardware.facter.detected --apply builtins.attrNames`
  or on search.nixos.org/options.

**Remember:** `hardware.facter.detected.<part>.enable = false;`
