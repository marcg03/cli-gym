# Answer: Run a container on a read-only tree

```sh
systemd-nspawn -q -P -D /srv/ct --read-only "$@"
```

- `--read-only` mounts the root read-only; add `--tmpfs=/tmp` or `--bind=` for
  the few writable places.

**Remember:** `--read-only`.
