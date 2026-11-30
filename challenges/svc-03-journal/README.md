# Answer: Read a service's log

```sh
journalctl -u backup
```

- `journalctl -u name` shows a unit's log. `-n 20` only the last 20 lines, `-f`
  follows new lines, `-b` this boot only, `-p err` only errors.
- `systemctl status name` shows the last few lines too.

**Remember:** `journalctl -u name`.
