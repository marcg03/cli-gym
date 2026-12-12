# Answer: Fix ps in a new PID namespace

```sh
unshare -pf --mount-proc ps -e -o pid=,comm=      # 1 ps
```

- `ps` reads `/proc`, and the `/proc` mounted on the machine shows the
  machine's PID namespace. `--mount-proc` adds a mount namespace and mounts a
  new procfs for the new PID namespace.

**Remember:** `ps` follows `/proc`: `unshare -pf --mount-proc`.
