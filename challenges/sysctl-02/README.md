# Answer: Change a kernel setting now

```sh
sysctl -w vm.swappiness=10
```

- `-w` writes the value until reboot. To keep it, put `vm.swappiness = 10` in a
  file in `/etc/sysctl.d/` and load it with `sysctl --system`.

**Remember:** `sysctl -w key=value`; persist in `/etc/sysctl.d/`.
