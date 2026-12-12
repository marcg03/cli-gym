# Answer: Watch memory and CPU over time

```sh
vmstat 1 5
```

- `vmstat DELAY COUNT`. The first line is an average since boot; read the
  others. `r` runnable processes, `b` blocked on I/O, `si`/`so` swapping,
  `us`/`sy`/`id`/`wa` CPU time split.

**Remember:** `vmstat 1 5`; skip the first line.
