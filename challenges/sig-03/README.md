# Answer: Signal a whole process group

```sh
ps -o pid,pgid,comm      # find the PGID
kill -- -812             # a negative PID means the process group 812
kill -TERM -812
```

- `kill PID` reaches one process: the workers of a killed parent go on as
  orphans. A negative number signals the whole group. `--` stops `-812` being
  read as an option.
- `kill 0` signals your own process group.
- POSIX.

**Remember:** `kill -- -PGID`.
