# Answer: Run a container in a user namespace

```sh
systemd-nspawn -q -P -D /srv/ct -U "$@"
```

- `-U` is `--private-users=pick --private-users-ownership=auto`: nspawn picks
  a free range of 65536 uids and maps the container's 0 onto it, shifting file
  ownership with an idmapped mount (or chown).

**Remember:** `-U` / `--private-users=pick`.
