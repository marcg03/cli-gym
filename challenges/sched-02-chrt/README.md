# Answer: Give a process real-time priority

```sh
pid=$(systemctl show -p MainPID --value worker)   # or: pgrep -f 'sleep infinity'
chrt -f -p 10 "$pid"    # -f FIFO, -r round robin, -o back to normal
chrt -p "$pid"
chrt -m                 # the policies and their priority ranges
```

- A real-time process runs before every normal one, as long as it wants: a busy
  loop at FIFO can freeze a CPU. Audio servers and some industrial software use it.
- `kernel.sched_rt_runtime_us` keeps 5% of each second for normal processes.

**Remember:** `chrt -f -p prio PID`.
