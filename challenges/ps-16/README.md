# Answer: List a process's thread IDs

```sh
ps -L -C janitor -o lwp= > out.txt
```

- `-L` prints one line per thread; `lwp` (also `tid`, `spid`) is the thread
  ID. `-T` does the same with an SPID column, BSD `H` shows threads as
  processes.
- The first thread ID equals the PID: to the kernel every thread is a task,
  and the process ID is its thread group ID.

**Remember:** `ps -L -o lwp` (or `ps -T -o spid`).
