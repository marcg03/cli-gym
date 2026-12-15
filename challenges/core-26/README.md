# Answer: Read a register at the crash

```sh
gdb ./parse core       # then: p $pc  (or: info registers rip)
```

- The core's `NT_PRSTATUS` note holds every register of every thread as the
  kernel saved it when it delivered the signal (kernel side). gdb (userspace)
  only reads them back: `info registers` lists all, `p $pc`, `$sp`, `$rdi` one.
- `$pc` is gdb's portable name for the program counter, `rip` on x86-64.
- `info frame` also shows the saved `rip` of the caller.

**Remember:** `p $pc` / `info registers rip` in a core.
