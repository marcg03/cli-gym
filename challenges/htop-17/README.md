# Answer: Lower a process's priority in htop

Type `/`, `cruncher`, Enter, then `[` five times, `q`: 16 keys.

- `[` or F8 lowers the priority (nice +1), `]` or F7 raises it (nice -1).
  Raising needs root (CAP_SYS_NICE): the kernel refuses a lower nice value
  to others.
- The NI column shows nice, PRI the kernel priority (20 + nice).

**Remember:** `[` nicer (F8), `]` greedier (F7).
