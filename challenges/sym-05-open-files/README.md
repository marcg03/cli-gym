# Answer: Fix too many open files

```sh
systemctl status indexer           # ... /dev/null: Too many open files
systemctl show -p LimitNOFILE indexer
systemctl edit --runtime indexer   # [Service] LimitNOFILE=4096
systemctl restart indexer
```

- Each process may hold a limited number of open files. For a service, systemd
  sets it from `LimitNOFILE=`. For a shell, `ulimit -n` shows and sets it.
- `cat /proc/PID/limits` shows the limits of any running process.
- On other distros `systemctl edit indexer` keeps the change. NixOS' `/etc` is
  read-only, so here it goes to `/run` with `--runtime`.

**Remember:** "Too many open files": `/proc/PID/limits`, then `LimitNOFILE=` or
`ulimit -n`.
