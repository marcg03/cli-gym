# Answer: Fix fork failures in a fresh shell

```sh
su - alice -c 'ulimit -u'           # 20
ps -u alice | wc -l                 # 26 and more
ps -o pid,ppid,unit,comm -u alice   # all from crawler.service
systemctl stop crawler
```

- Kernel: at `fork()` it compares the number of processes of the caller's
  real uid, counted over the whole system (every session, every service), with
  the caller's `RLIMIT_NPROC`. Root and `CAP_SYS_RESOURCE` are exempt.
- Userspace: the limit itself comes from `pam_limits` (`/etc/security/limits.conf`,
  NixOS `security.pam.loginLimits`) when `su` opens the session. The
  service never went through PAM, so it had no limit while it spawned.
- So a fresh shell can be out of processes because of something else running
  as the same user.

**Remember:** `ulimit -u` counts all processes of your uid, not your session.
