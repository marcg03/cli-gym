# Answer: Stop a sandbox from typing into your terminal

```sh
bwrap --ro-bind / / --dev /dev --new-session "$@"
```

- With the caller's terminal as its controlling tty, a program can inject input
  with the `TIOCSTI` ioctl (CVE-2017-5226). `--new-session` calls `setsid`: no
  controlling tty, so no injection (and no job control in the sandbox).

**Remember:** `--new-session` against TIOCSTI.
