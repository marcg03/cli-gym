# Answer: Drop a capability in a container

```sh
systemd-nspawn -q -P -D /srv/ct --drop-capability=CAP_CHOWN "$@"
```

- nspawn gives the container's root a reduced capability set (no module
  loading, no raw I/O...). `--drop-capability=` removes more, `--capability=`
  adds some back.

**Remember:** `--drop-capability=CAP_X`.
