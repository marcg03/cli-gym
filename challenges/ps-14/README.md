# Answer: Get a process's exact start time

```sh
ps -o lstart= -D '%F %T' -p "$(pgrep -f 'worker 4242')" > out.txt
```

- `lstart` is the full start date (`Tue Dec 15 08:56:40 2026` by default);
  `-D` (or `--date-format`) takes a strftime format for it.
- `start` and `stime` are short (`08:56` today, `Dec14` before); `etimes` is
  seconds since start. The kernel stores start time in clock ticks since boot
  (`/proc/PID/stat` field 22); ps turns it into a date.

**Remember:** `ps -o lstart= -D '%F %T'`.
