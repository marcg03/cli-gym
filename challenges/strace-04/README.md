# Answer: Trace a running process

```sh
timeout 3 strace -p "$(pgrep -x agent)" -e trace=openat 2>&1 | sed -n 's/.*openat([^"]*"\([^"]*\)".*/\1/p' | head -n 1 > out.txt
strace -p "$(pgrep -x agent)" -e trace=openat      # Ctrl-C to detach
```

- `-p PID` attaches to a running process (`-f` to include its children);
  detaching leaves it running. Wrap in `timeout` for a sample.

**Remember:** `strace -p PID`.
