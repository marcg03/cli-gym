# Answer: Trace child processes too

```sh
strace -f -e trace=execve -o out.txt sh start.sh
```

- Without `-f` strace follows only the first process. `-f` follows forks and
  prefixes each line with the process ID. `-o file` writes the trace there.

**Remember:** `strace -f -o file`.
