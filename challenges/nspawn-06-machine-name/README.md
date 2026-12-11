# Answer: Name a container

```sh
systemd-nspawn -q -P -D /srv/ct -M web "$@"
```

- `-M NAME` (`--machine=`) names the container for `machinectl` and sets its
  hostname, unless `--hostname=` sets another.

**Remember:** `-M NAME`.
