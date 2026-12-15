# Answer: Show every thread of a process

```sh
top -b -n 1 -H -p "$(pgrep pool)" > out.txt
```

- `-H` shows one row per thread (its PID column is then the thread id, TID);
  without it a process is one row, summing its threads. Interactive: `H`.
- With `-p`, threads mode lists every thread of that process.
- To the kernel a thread is a task like a process, sharing memory with its
  group; `/proc/PID/task/` has one folder per thread.

**Remember:** `top -H -p PID`.
