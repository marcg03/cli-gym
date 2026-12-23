# Answer: Find what put the site in maintenance

```sh
grep maintenance.flag trace.txt    # 982 execve("/usr/bin/touch", ...
grep si_pid=982 trace.txt          # 971 --- SIGCHLD {... si_pid=982 ...
grep '^971 .*execve(' trace.txt    # ["./hooks/schema.sh", "42"]
echo './hooks/schema.sh 42' > out.txt
```

- When a process ends, the kernel sends `SIGCHLD` to its parent. The line
  starts with the parent's process ID, and `si_pid` is the child that ended.
- The lines just above the `touch` don't tell: three hooks ran at once, and
  strace logs their lines as they come.

**Remember:** `P --- SIGCHLD {... si_pid=C ...}`: P is C's parent.
