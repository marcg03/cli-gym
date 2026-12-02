# Answer: Find what slows down boot

```sh
systemd-analyze                     # Startup finished in 1.2s (kernel) + 5.3s (userspace)
systemd-analyze blame               # each unit's start time, slowest first
systemd-analyze critical-chain      # the chain that set the total time
systemd-analyze plot > boot.svg
```

- `blame` shows time per unit, but units start in parallel: `critical-chain`
  shows which ones the boot actually waited for.

**Remember:** `systemd-analyze blame`, `critical-chain`.
