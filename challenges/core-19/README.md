# Answer: Send cores to a folder

```sh
systemctl show -p User,WorkingDirectory ledger     # ledger, /
sysctl -w kernel.core_pattern=/var/crash/core.%e.%p
```

- With a plain pattern like `core`, the kernel writes the core into the
  crashing process's current folder, as that process's user. `ledger` runs as
  user ledger in `/`, which it can't write to, so the dump fails silently.
- An absolute pattern sends every core to one folder that anyone can write
  (`/var/crash` is mode 1777, like /tmp). `%e` is the program name, `%p` the
  PID. Make it permanent in `/etc/sysctl.d/` (NixOS: `boot.kernel.sysctl`).
- Other silent causes: a full disk, an existing `core` file owned by someone
  else, a setuid program (`fs.suid_dumpable`), `prctl(PR_SET_DUMPABLE, 0)`.

**Remember:** no core in cwd: `kernel.core_pattern=/var/crash/core.%e.%p`.
