# Answer: Send a reload signal by process name

```sh
pkill -HUP -x logger
```

- pkill sends SIGTERM unless told otherwise: `-HUP`, `-SIGHUP`, `-1` or
  `--signal HUP`. Many daemons reload or reopen logs on HUP; one without a
  handler dies from it.
- `kill -HUP "$(pgrep -x logger)"` is the two-step way.

**Remember:** `pkill -SIGNAL name` (default is SIGTERM).
