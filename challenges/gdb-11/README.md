# Answer: Change a running program's variable

```sh
gdb -q -p "$(pgrep -x waiter)"
(gdb) set var ready = 1
(gdb) detach
```

- `gdb -p PID` attaches and pauses the process; `detach` (or quitting) lets it
  run again. `set var` changes memory; `call f()` runs a function inside it.

**Remember:** `gdb -p PID`, `set var`, `detach`.
