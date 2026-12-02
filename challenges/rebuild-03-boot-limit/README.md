# Answer: Limit boot menu entries

```nix
boot.loader.systemd-boot.configurationLimit = 10;
```

- It keeps /boot from filling up with old kernels and initrds, the classic
  "No space left on device" during `nixos-rebuild`.
- It only trims the boot menu: older generations still exist and keep their
  packages until you delete them (`nix.gc`). For GRUB:
  `boot.loader.grub.configurationLimit`.

**Remember:** `configurationLimit` = boot entries, not generations.
