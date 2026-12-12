# Answer: Count a process's threads

```sh
ps -o pid,nlwp,comm -p <PID>     # NLWP: number of threads
grep Threads /proc/<PID>/status
ls /proc/<PID>/task              # one folder per thread
```

- On Linux a thread is a task like a process, made by `clone()` sharing memory,
  fds and signal handlers. The PID is the thread group ID; each thread has its
  own TID.
- POSIX: threads (pthreads). Linux only: tasks, `/proc/PID/task`.

**Remember:** `ps -o nlwp`, `/proc/PID/task`.
