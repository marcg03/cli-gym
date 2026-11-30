# Answer: Load a module at boot

```sh
echo dummy > /etc/modules-load.d/dummy.conf
```

- At boot, `systemd-modules-load.service` loads every module named in
  `/etc/modules-load.d/*.conf`, one per line.
- Its parameters still come from `/etc/modprobe.d/`.
- On NixOS the same thing is `boot.kernelModules`.

**Remember:** one module name per line in `/etc/modules-load.d/*.conf`.
