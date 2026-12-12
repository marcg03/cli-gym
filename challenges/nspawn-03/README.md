# Answer: Run a throwaway copy of a container

```sh
systemd-nspawn -q -P -D /srv/ct -x "$@"
```

- `-x` (`--ephemeral`) runs on a temporary snapshot (a btrfs snapshot, or a
  copy) deleted at exit. `--overlay=` and `--volatile=` are other ways to keep
  the tree clean.

**Remember:** `-x` / `--ephemeral`.
