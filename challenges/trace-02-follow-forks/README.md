# Answer: Trace a program's child processes

```sh
strace ./launcher 2>&1 | grep gym        # nothing: the child isn't traced
strace -f ./launcher 2>&1 | grep gym     # [pid 413] openat(..., "/etc/gym/worker-714.conf", ...)
```

- `-f` follows children (fork, clone, threads), and prefixes each line with its PID.
  Without it you only see the parent wait.
- `-ff -o trace` writes one file per process.

**Remember:** `strace -f` to follow children.
