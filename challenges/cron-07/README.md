# Answer: Fix a backup job that never runs

```
crontab -e
30 6 * * 1-5 /usr/local/bin/backup
```

- The line came from a system crontab (`/etc/crontab`, `/etc/cron.d/`), which
  has a user field after the five time fields. A user crontab (root's too)
  has none, so cron ran `root /usr/local/bin/backup` and the shell failed with
  `root: not found`.
- Surprise: `crontab` accepts the line without a warning, and cron logs it as
  a normal run. The error only shows in the job's output, which cron sends
  by mail, so it is easy to miss.
- The reverse mistake: a system crontab line without the user field makes
  cron take the first word of the command as the user name. cronie then logs
  `getpwnam() failed - user unknown` at each run.
- cron is a userspace daemon; the kernel has no part in scheduling.

**Remember:** user crontab = 5 fields + command; system crontab = 5 fields +
user + command.
