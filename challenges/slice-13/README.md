# Answer: Fix a service killed without a limit of its own

```sh
systemctl show -p MemoryMax cruncher                 # infinity
systemctl show -p Slice cruncher                     # batch.slice
systemctl show -p MemoryMax batch.slice              # 67108864: 64 MiB
systemctl set-property batch.slice MemoryMax=256M
systemctl restart cruncher
```

- Kernel: a process is held by the limit of every group above it, so the lowest one on the
  way up to the root wins.
- systemd: `systemctl show -p EffectiveMemoryMax cruncher` gives that lowest value.

**Remember:** check the limits of the slices above, not only the unit's.
