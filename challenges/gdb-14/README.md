# Answer: Force a function's return value in a running program

```sh
gdb -p $(pgrep -x doorman)
(gdb) break badge_valid
(gdb) continue
(gdb) return 1
(gdb) detach
```

- `return 1` leaves the current function at once with that value (into
  `rax`), without running the rest of it; gdb asks for confirmation (batch
  mode answers yes). `finish` instead runs it to the end and shows the value.
- Attaching uses `ptrace(PTRACE_ATTACH)` (kernel): the process stops, gdb
  reads and writes its registers and memory, and `detach` lets it run on. If
  gdb quits while attached, it detaches too.
- Breakpoints are written into the running code as `int3` bytes, through
  the same ptrace access.

**Remember:** `break f`, `continue`, then `return VALUE` pops the frame with that value; `detach`.
