# Answer: Find the default boot target

```sh
systemctl get-default              # multi-user.target
systemctl set-default graphical.target
systemctl isolate rescue.target    # switch now: stops everything not needed
```

- The boot chain: firmware, bootloader, kernel + initrd, then systemd (PID 1)
  starts `default.target` and everything it wants.
- `multi-user.target` is a text console with services, `graphical.target` adds the
  display manager, `rescue.target` a root shell, `emergency.target` even less.
- At the bootloader: `systemd.unit=rescue.target` on the kernel command line.

**Remember:** `systemctl get-default`, `set-default`, `isolate`.
