# Answer: Keep a kernel setting after reboot

```sh
echo 'vm.swappiness = 10' > /etc/sysctl.d/90-swappiness.conf
sysctl --system            # apply all the files now
```

- At boot, `systemd-sysctl.service` applies every `/etc/sysctl.d/*.conf` (and
  `/etc/sysctl.conf` on many distros), in name order: later files win.
- `sysctl -p file` applies one file.
- On NixOS the same thing is `boot.kernel.sysctl`.

**Remember:** `key = value` in `/etc/sysctl.d/*.conf`, `sysctl --system` to apply.
