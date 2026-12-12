# Answer: Use a hardware report

```nix
hardware.facter.reportPath = ./facter.json;
```

- `nixos-facter > facter.json` (run as root on the machine) records its hardware.
  NixOS reads it and sets the platform, kernel modules, firmware, CPU microcode,
  graphics and guest support (here: qemu) from it.
- It replaces most of `hardware-configuration.nix`; file systems still come from
  your config or disko. It is built into NixOS, no extra flake input needed.

**Remember:** `hardware.facter.reportPath = ./facter.json;`
