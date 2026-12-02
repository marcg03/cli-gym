# Answer: Lower a running process's priority

```sh
renice -n 15 -p 412       # a running process
nice -n 15 make           # start a command with it
ps -o pid,ni,cmd -p 412
```

- Nice goes from -20 (first served) to 19 (last). Anyone can raise their own
  processes' niceness; only root can lower it.
- For a service: `Nice=` in the unit. `taskset -cp 0,1 PID` pins a process to CPUs.

**Remember:** `renice -n N -p PID`, `nice -n N cmd`.
