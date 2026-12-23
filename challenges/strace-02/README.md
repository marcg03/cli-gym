# Answer: Trace child processes too

```sh
strace -f -e trace=execve -o out.txt ./start.sh
```

- Without `-f` strace follows only the first process. `-f` follows forks and
  prefixes each line with the process ID. `-o file` writes the trace there.
- `sh start.sh` traces the same programs; the first line then shows
  `execve(".../sh", ["sh", "start.sh"], ...)`.
- Reading it: `19 execve("/.../sleep", ["sleep", "0"], ...) = 0` means process
  19 became `sleep 0`. `+++ exited with 0 +++` is its end, and
  `--- SIGCHLD {... si_pid=19 ...} ---` on the next line is its parent being
  told. A process that exits without an execve line is a subshell, `( ... )`.

**Remember:** `strace -f -o file`.
