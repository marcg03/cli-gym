# Answer: Change a limit of one running process

```sh
prlimit --pid "$(pgrep -fx 'sleep 4242')" --nofile=5000
```

- `ulimit` only changes the shell it runs in and what that shell starts later.
  `prlimit` changes a process that is already running.
- One number sets both limits, `1024:5000` the soft and the hard one. Without `=`,
  `prlimit --pid PID --nofile` shows them.
- Kernel: lowering is always allowed for your own processes, raising the hard limit
  needs root.

**Remember:** `prlimit --pid PID --nofile=N`.
