# Answer: Find what slowed the boot

```sh
systemd-analyze blame
```

- `blame` lists units by start-up time, slowest first. `systemd-analyze` alone
  prints the total boot time, `critical-chain` the chain that set it.

**Remember:** `systemd-analyze blame`.
