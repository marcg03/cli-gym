# Answer: Schedule a job on weekdays

```
echo '30 6 * * 1-5 /usr/local/bin/backup' > jobs.cron
```

- Fields: minute, hour, day of month, month, day of week (0 or 7 = Sunday),
  then the command.
- On a server with cron, `crontab jobs.cron` installs the file as your
  crontab, `crontab -l` lists it and `crontab -e` edits it.

**Remember:** min hour dom mon dow cmd.
