# Answer: Share the CPU between two slices

```sh
systemctl set-property customers.slice CPUWeight=300
systemd-cgtop
```

- Kernel: `cpu.weight` is a share, from 1 to 10000, 100 by default. It is compared with the
  groups next to it, and only when they compete: 300 against 100 is 75% and 25%.
- A quota (`CPUQuota=`, `cpu.max`) would hold it back on an idle machine too.

**Remember:** `CPUWeight=` shares, `CPUQuota=` caps.
