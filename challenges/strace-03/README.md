# Answer: Count system calls

```sh
strace -c ls /
```

- `-c` counts calls, errors and time per system call, printed at the end: a
  quick profile of what a program spends its time on.

**Remember:** `strace -c cmd`.
