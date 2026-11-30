# Answer: Find what a stuck process waits for

```sh
strace -p $(systemctl show -p MainPID --value worker)
# openat(AT_FDCWD, "/run/gym.fifo", O_RDONLY     <- waits: a FIFO with no writer
cat /proc/<PID>/wchan; echo       # the kernel function it sleeps in
```

- `strace -p PID` attaches to a running process: the last line, without a result,
  is the call it waits in. `read` on a socket, `futex` on a lock, `wait4` on a child...
- Opening a FIFO blocks until the other side opens it too.

**Remember:** `strace -p PID` shows what a running process does.
