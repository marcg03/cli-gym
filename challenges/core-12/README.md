# Answer: Read where cores go

```sh
sysctl -n kernel.core_pattern       # or cat /proc/sys/kernel/core_pattern
```

- A plain pattern is a file name, relative to the crashing process's current
  folder: `core` (the default), or `/var/crash/core.%e.%p` with `%e` the
  program, `%p` the PID, `%t` the time, `%s` the signal.
- A pattern starting with `|` is a program the kernel runs, as root, with the
  core on its stdin. On systemd systems it is `|.../systemd-coredump %P %u
  ...`: cores go to `coredumpctl`, not to the current folder.

**Remember:** `sysctl kernel.core_pattern`.
