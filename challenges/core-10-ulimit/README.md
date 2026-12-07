# Answer: Allow core files

```sh
ulimit -c unlimited
```

- `ulimit -c` is RLIMIT_CORE, the largest core file the kernel will write, in
  blocks. Many systems set its soft limit to 0, so crashes leave no core;
  you may raise the soft limit up to the hard one (`ulimit -Hc`).
- Like any limit, it is inherited: it applies to this shell and what it
  starts. For a service, the unit's `LimitCORE=`; for logins,
  `/etc/security/limits.conf`.

**Remember:** `ulimit -c unlimited`.
