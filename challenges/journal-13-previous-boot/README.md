# Answer: Read the previous boot's log of a service

```sh
journalctl --list-boots           # the offsets
journalctl -b -1 -u backup        # one unit in the previous boot
journalctl -b -1 -u backup -o cat
```

- `-b` alone is this boot, `-b -1` the one before, `-b -2` the one before that.
  Positive numbers count from the first boot: `-b 1` is the oldest.
- Earlier boots exist only with a persistent journal (`/var/log/journal`).

**Remember:** `journalctl -b -1 -u unit`.
