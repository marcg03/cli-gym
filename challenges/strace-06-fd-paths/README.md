# Answer: See which file a write goes to

```sh
strace -y -e trace=write ./notify 2>&1 | sed -n 's/^write([0-9]*<\([^>]*\)>, "ALERT.*/\1/p' > out.txt
```

- `-y` prints the path behind each file descriptor: `write(3</tmp/q/c.log>, ...)`.
  Without it you match fd numbers to earlier `openat` results by hand, and fds
  get reused after `close`. `-yy` adds socket addresses.

**Remember:** `strace -y` shows fd paths.
