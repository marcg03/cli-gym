# Answer: Lower a process's disk priority

```sh
ionice -c 3 -p 412          # 1 realtime, 2 best-effort (default), 3 idle
ionice -p 412               # idle
ionice -c 3 nice -n 19 rsync ...   # a backup that bothers nobody
```

- I/O classes are honored by the `bfq` scheduler (and partly `mq-deadline`).
- For a service: `IOSchedulingClass=idle`, or cgroup `IOWeight=`.

**Remember:** `ionice -c 3 -p PID`.
