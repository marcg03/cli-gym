# Answer: Run a program as its owner

```sh
chmod u+s /opt/bin/id
ls -l /opt/bin/id                       # -rwsr-xr-x: the s
runuser -u alice -- /opt/bin/id         # uid=1000(alice) euid=0(root)
```

- At execve the kernel sets the effective uid to the file's owner; the real uid
  stays the caller's. `passwd` and `sudo` work this way.
- Ignored for scripts (Linux), on `nosuid` mounts, and with `no_new_privs`. NixOS
  keeps setuid programs in `/run/wrappers/bin`.
- POSIX: setuid bit, real and effective uid.

**Remember:** `chmod u+s file`: runs as the owner.
