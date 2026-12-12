# Answer: Fix a container folder nspawn refuses

```sh
systemd-nspawn -q -P -D /srv/bare "$@"
```

- nspawn wants `/usr/lib/os-release` or `/etc/os-release` in the folder, as a
  sign it holds an OS. A two-line file (`ID=...`, `NAME=...`) is enough.

**Remember:** nspawn needs an `os-release` in the tree.
