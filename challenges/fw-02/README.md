# Answer: Find where the kernel looks for firmware

```sh
cat /sys/module/firmware_class/parameters/path > out.txt    # NixOS: /nix/store/...-firmware/lib/firmware
```

- It is set with the kernel parameter `firmware_class.path=`, or written to that
  file at runtime (NixOS does it at boot).

- Drivers ask for firmware files (WiFi, GPUs, Bluetooth) by name. The kernel looks
  in this path first, then `/lib/firmware/updates/<kver>/`, `/lib/firmware/updates/`,
  `/lib/firmware/<kver>/` and `/lib/firmware/`. The file holds one path, not a list.
- Most come from the `linux-firmware` package (NixOS: `hardware.firmware`,
  `hardware.enableRedistributableFirmware`).

**Remember:** `firmware_class.path`, then `/lib/firmware/`.
