# Answer: Lower a process's disk priority

```sh
pid=$(systemctl show -p MainPID --value worker)   # or: pgrep -f 'sleep infinity'
ionice -c 3 -p "$pid"       # 1 realtime, 2 best-effort (default), 3 idle
```

- `ionice -p PID` shows the class. `ionice -c 3 nice -n 19 rsync ...` runs a
  backup that bothers nobody.
- I/O classes are honored by the `bfq` scheduler (and partly `mq-deadline`).
- For a service: `IOSchedulingClass=idle`, or cgroup `IOWeight=`.

**Remember:** `ionice -c 3 -p PID`.
