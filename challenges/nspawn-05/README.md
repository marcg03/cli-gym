# Answer: Show a host folder in a container

```sh
systemd-nspawn -q -P -D /srv/ct --bind-ro=/srv/data:/data "$@"
```

- `--bind=SRC[:DEST]` binds read-write, `--bind-ro=` read-only. `--tmpfs=DIR`
  and `--overlay=` add other mounts.

**Remember:** `--bind-ro=SRC:DEST`.
