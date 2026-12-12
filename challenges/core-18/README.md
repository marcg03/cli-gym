# Answer: Make a process dump core

```sh
systemctl kill --signal=SIGQUIT sleeper      # or kill -QUIT "$(pidof sleeper)"
```

- Signals whose default action is "core" end the process and dump it: QUIT
  (Ctrl-\), ABRT, SEGV, BUS, FPE, ILL, TRAP, SYS, XCPU, XFSZ. Send one the
  program doesn't handle. The process dies: to dump it and keep it running,
  use `gcore`.
- `systemctl kill` signals the unit's processes without knowing the PID; the
  unit's `LimitCORE=` is its core size limit.

**Remember:** `kill -QUIT PID`; `systemctl kill --signal=SIGQUIT unit`.
