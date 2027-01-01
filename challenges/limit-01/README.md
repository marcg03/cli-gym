# Answer: Run a command with a memory limit

```sh
systemd-run --scope -p MemoryMax=200M ./build.sh
```

- systemd: makes a cgroup (the scope) and sets the limit on it. `systemd-run` then turns
  into your command, so your shell is still its parent.
- Kernel: counts the memory of the whole group. Over the limit it kills a process in the
  group, not something else on your machine.
- On your own machine add `--user`: no root needed.

**Remember:** `systemd-run --scope -p MemoryMax=200M cmd`.
