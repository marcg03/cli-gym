# Answer: Fix a CPU priority that has no effect

```sh
systemctl show -p Slice api noise         # customers.slice, batch.slice
systemctl set-property customers.slice CPUWeight=1000
systemd-cgtop
```

- Kernel: a weight only counts against the groups in the same folder. The CPU is
  shared at the top first, between `customers.slice` and `batch.slice`, 100 to 100. Then
  `api` gets all of its slice's half, alone in there.
- Putting both services in one slice would work too: then their own weights are compared.

**Remember:** weights compare siblings only: set them on the level where the paths split.
