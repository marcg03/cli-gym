# Answer: See where a process writes

```sh
ls -l /proc/<PID>/fd       # 0 -> /dev/pts/0, 1 -> /tmp/srv-1234.log, ...
readlink /proc/<PID>/fd/1
```

- Each entry is an open file descriptor: 0 stdin, 1 stdout, 2 stderr, then the
  rest. Sockets and pipes show as `socket:[ino]`, `pipe:[ino]`.
- `lsof -p PID` lists the same.
- Linux only: `/proc`.

**Remember:** `ls -l /proc/PID/fd`.
