# Answer: Run a program without setuid powers

```sh
runuser -u alice -- /opt/bin/id -u                          # 0
runuser -u alice -- setpriv --no-new-privs /opt/bin/id -u   # 1000
```

- `no_new_privs` is a process flag that children inherit and can't clear: exec
  ignores setuid bits and file capabilities from then on. Sandboxes and seccomp
  set it; systemd has `NoNewPrivileges=yes`.
- Linux only.

**Remember:** `setpriv --no-new-privs cmd`.
