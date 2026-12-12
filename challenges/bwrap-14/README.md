# Answer: Unshare every namespace at once

```sh
bwrap --ro-bind / / --dev /dev --proc /proc --unshare-all "$@"
```

- `--unshare-all` is `--unshare-user-try --unshare-ipc --unshare-pid
  --unshare-net --unshare-uts --unshare-cgroup-try`. `--share-net` keeps the
  network after it.
- The new PID namespace needs `--proc /proc` to show its own processes.

**Remember:** `--unshare-all` (then `--share-net` if needed).
