# Answer: Trace a running process

```sh
strace -p "$(pgrep -x agent)" -e trace=openat      # Ctrl-C to detach
```

- `-p PID` attaches to a running process (`-f` to include its children);
  detaching leaves it running. Wrap in `timeout` for a sample.

**Remember:** `strace -p PID`.
