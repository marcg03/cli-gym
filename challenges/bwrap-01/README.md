# Answer: Run a command with a read-only file system

```sh
echo 'bwrap --ro-bind / / "$@"' > box.sh
bash box.sh touch /root/x      # Read-only file system
```

- bwrap builds a new mount namespace from an empty root: each `--ro-bind SRC
  DEST` (or `--bind`) adds one path. Binds are recursive.
- Nothing is shared unless you add it, and nothing is isolated but the mounts
  unless you ask (`--unshare-*`).

**Remember:** `bwrap --ro-bind / / cmd`.
