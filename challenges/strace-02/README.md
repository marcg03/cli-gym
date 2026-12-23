# Answer: Trace child processes too

```sh
strace -f -e trace=execve -o out.txt ./start.sh
less out.txt
echo 'grep -q COMMIT /tmp/dumps/invoices.sql' > culprit.txt
```

- Without `-f` strace follows only the first process. `-f` follows forks and
  prefixes each line with the process ID. `-o file` writes the trace there.
- One process ends with `+++ exited with 1 +++`, the others with 0. The
  `execve` line that starts with the same process ID is the command it ran:
  `["grep", "-q", "COMMIT", ...]`.
- The `SIGCHLD` line with `si_status=1` starts with the parent's ID; the
  process that failed is its `si_pid`.
- `sh start.sh` traces the same programs.

**Remember:** `strace -f -o file`; match lines by process ID.
