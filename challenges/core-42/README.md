# Answer: Turn a crash address into a line without a debugger

```sh
eu-addr2line --core=core -e walk.debug -f 0xRIP     # or:
addr2line -f -e walk.debug 0xOFFSET                  # OFFSET = rip - base of walk
```

- `addr2line` (binutils) and `eu-addr2line` read the DWARF line table
  (`.debug_line`) and the function DIEs (`.debug_info`); `-f` adds the
  function, `-i` inlined callers, `-C` demangles.
- They want the address the way the file numbers it: for a PIE, subtract the
  load base. `eu-addr2line --core=core` takes the raw crash address and does
  the subtraction from the core's module list.
- `eu-stack --core core -e walk --debuginfo-path=. -s` prints the whole
  backtrace with source lines.

**Remember:** `eu-addr2line -f -e DEBUG ADDR` / `addr2line -f -e DEBUG OFFSET`: function, file:line.
