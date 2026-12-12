# Answer: Find what slowed the boot

```sh
systemd-analyze blame | awk 'NR == 1 {print $2}' > out.txt
```

- `blame` lists units by start-up time, slowest first. `systemd-analyze` alone
  prints the total boot time, `critical-chain` the chain that set it.

**Remember:** `systemd-analyze blame`.
