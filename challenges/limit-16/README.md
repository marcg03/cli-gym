# Answer: Run a command that only gets spare CPU

```sh
systemd-run --scope -p CPUWeight=idle ./build.sh
```

- `CPUQuota=` is a ceiling, even on an idle machine. `CPUWeight=` only matters when several
  groups want the CPU: 1 to 10000, 100 by default, `idle` below all.
- Weights compare neighbours: groups in the same slice. Here that is the services
  in `system.slice`.
- `nice` sets the priority of processes, but the kernel first shares the CPU
  between groups, so it can't help across them.

**Remember:** `CPUQuota=` caps, `CPUWeight=idle` takes what is left.
