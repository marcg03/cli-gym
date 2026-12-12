# Answer: Make a named pipe

```sh
mkfifo jobs.fifo
ls -l jobs.fifo              # prw-r--r--: p for pipe
cat jobs.fifo &              # a reader waits...
echo hello > jobs.fifo       # ...until a writer opens it
```

- A named pipe is a pipe with a name in the filesystem, so unrelated processes
  can use it. Data passes through the kernel, never the disk.
- Opening one end blocks until the other end is opened too.
- POSIX.

**Remember:** `mkfifo name`.
