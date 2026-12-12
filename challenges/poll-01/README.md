# Answer: See which system call a process waits in

```sh
strace -p <PID>             # read(0,   ... and it waits
cat /proc/<PID>/wchan; echo # pipe_read: the kernel function it sleeps in
cat /proc/<PID>/syscall     # 0 ...: the syscall number (0 is read on x86-64)
ps -o pid,stat,wchan:20,comm -p <PID>
```

- `cat` waits in `read` (or `splice`, when its output is a pipe or file) on the
  pipe until `sleep` writes or exits. State `S`:
  interruptible sleep; a signal can wake it.
- Linux only: `/proc`, strace.

**Remember:** `strace -p PID` shows where it waits.
