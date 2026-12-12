# Answer: Read the details of a crash

```sh
coredumpctl info resizer
```

- `info` shows everything systemd-coredump recorded: PID, user, signal,
  time, command line, executable, unit, the core's storage and size, and a
  short stack trace of each thread (symbol names only: use gdb for more).
- The same data is in the journal entry, with fields like `COREDUMP_UNIT`,
  `COREDUMP_EXE`, `COREDUMP_SIGNAL_NAME`: `journalctl COREDUMP_UNIT=...`.

**Remember:** `coredumpctl info NAME`: unit, signal, stack trace.
