# Answer: Run a sandboxed command as PID 1

```sh
bwrap --ro-bind / / --dev /dev --unshare-pid --proc /proc --as-pid-1 "$@"
```

- By default bwrap stays PID 1 to reap zombies and forward the exit status.
  `--as-pid-1` hands that job to the command (an init like `tini` or a shell
  that waits).

**Remember:** `--as-pid-1`.
