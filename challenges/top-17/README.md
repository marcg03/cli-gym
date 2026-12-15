# Answer: Get a frozen process going again

```sh
top -b -n 1 | awk '$8 == "T"'     # find it: S column T
kill -CONT PID
```

- `T` means stopped by a signal (SIGSTOP, or Ctrl-Z's SIGTSTP); the kernel
  won't schedule it until SIGCONT. `t` is stopped by a debugger (ptrace).
- In top, `k` asks for a PID and then a signal: give `CONT` (or 18).
- Killing it with TERM would not even run its handler until it continues;
  only KILL works on a stopped process at once.

**Remember:** `T` = stopped: `kill -CONT`.
