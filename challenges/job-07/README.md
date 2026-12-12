# Answer: End processes by name

```sh
sleep 904 & sleep 904 & sleep 904 &
pkill sleep
```

- `pkill name` sends SIGTERM to every process with that name. `pkill -f text`
  matches the whole command line instead, here `pkill -f 'sleep 904'`.
- `killall name` from psmisc does the same with exact names.
- It ends all matching processes: check first with `pgrep -a`.

**Remember:** `pkill name` ends processes by name.
