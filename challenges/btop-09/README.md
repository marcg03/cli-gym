# Answer: Make btop refresh faster

```sh
btop -u 500
```

- `-u` / `--update` is in milliseconds (default 2000). Inside btop, `+` and
  `-` change it by 100 ms, or by 1000 when pressed quickly in a row.
- The rate is saved to `btop.conf` (`update_ms = 500`) on quit, so later
  runs keep it: same trap as htop's flags.
- Units: top `-d` seconds, htop `-d` tenths, btop `-u` milliseconds.

**Remember:** `btop -u 500` (ms).
