# Answer: Find what slows down boot

```sh
systemd-analyze blame --no-pager | awk 'NR == 1 { print $2 }' > out.txt
systemd-analyze blame               # each unit's start time, slowest first
systemd-analyze critical-chain      # the chain that set the total time
systemd-analyze plot > boot.svg
```

- `blame` shows time per unit, but units start in parallel: `critical-chain`
  shows which ones the boot actually waited for.

**Remember:** `systemd-analyze blame`, `critical-chain`.
