# Answer: Find a thread by its name

```sh
ps -T -p <PID>                    # SPID: the thread IDs, CMD: their names
ps -L -o pid,lwp,comm -p <PID>    # the same, as LWP
top -H -p <PID>                   # live, per thread
cat /proc/<PID>/task/*/comm
```

- Programs name threads with `pthread_setname_np` (15 characters at most), so
  you can tell which one burns the CPU.
- `kill`, `strace -p`, `gdb -p` and `taskset -p` accept a TID.
- Linux only: TIDs, thread names.

**Remember:** `ps -T -p PID`, `top -H`.
