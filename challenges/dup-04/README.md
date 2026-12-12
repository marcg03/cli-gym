# Answer: Stop a child inheriting a file

```sh
./server 7>&- &        # close fd 7 for this command only
ls -l /proc/<PID>/fd   # check what a process got
```

- Open fds survive fork and exec unless they are marked close-on-exec. That
  leaks locks, sockets and secrets into children.
- In C, open with `O_CLOEXEC` (or set `FD_CLOEXEC` with `fcntl`). Python, Go and
  Rust do it by default; C and the shell don't.
- POSIX: FD_CLOEXEC, O_CLOEXEC.

**Remember:** fds pass to children; `n>&-` or `O_CLOEXEC` stops it.
