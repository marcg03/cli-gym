# Answer: Set a container's environment and folder

```sh
systemd-nspawn -q -P -D /srv/ct --setenv=MODE=test --chdir=/tmp "$@"
```

- `--setenv=` (`-E`) sets a variable, `--chdir=` the starting folder, `--user=`
  the user inside.

**Remember:** `--setenv=VAR=VALUE`, `--chdir=DIR`.
