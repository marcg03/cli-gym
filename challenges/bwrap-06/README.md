# Answer: Hide the machine's processes from a sandbox

```sh
bwrap --ro-bind / / --dev /dev --unshare-pid --proc /proc "$@"
```

- `--unshare-pid` alone isn't enough: the `/proc` from `--ro-bind / /` still
  shows the machine's processes. `--proc /proc` mounts one for the new namespace.
- bwrap stays as PID 1 to reap children; `--as-pid-1` runs the command as PID 1.

**Remember:** `--unshare-pid --proc /proc`.
