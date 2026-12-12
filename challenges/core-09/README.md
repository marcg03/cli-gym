# Answer: Dump a running process

```sh
gcore -o core.ticker "$(pgrep -x ticker)"     # writes core.ticker.PID
```

- `gcore` (it comes with gdb) attaches, writes a core and detaches: the
  process pauses for a moment and goes on. Handy to look at a hung or leaking
  process later, or on another machine. Inside gdb it is `generate-core-file`.
- `-o` is a prefix: gcore always adds `.PID`. The kernel is not involved, so
  `ulimit -c` and the core pattern don't apply; ptrace permissions do.

**Remember:** `gcore -o prefix PID`.
