# Answer: Install a crontab from a file

```
crontab jobs.cron
```

- It replaces the whole crontab, not adds to it. To add a line, edit the
  current one: `(crontab -l; echo '0 4 * * * job') | crontab -`.
- Keeping the file in git and installing it this way makes the crontab
  reviewable and easy to restore.

**Remember:** `crontab FILE` replaces; `crontab -` reads stdin.
