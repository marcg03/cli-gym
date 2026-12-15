# Answer: Find the stopped processes

```sh
ps -eo pid=,stat= | awk '$2 ~ /^T/ {print $1}' > out.txt
```

- `stat` (or `state`, `s` for the letter only): R running, S sleeping, D
  uninterruptible, T stopped (SIGSTOP, Ctrl-Z), t traced, Z zombie, I idle
  kernel thread. The zombie here is `Z`, not stopped.
- The state is the kernel's; ps reads it from `/proc/PID/stat`. `kill -CONT`
  resumes a stopped process.

**Remember:** STAT `T` = stopped.
