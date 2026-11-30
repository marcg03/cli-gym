# Answer: Schedule a job on weekdays

```
30 6 * * 1-5 /usr/local/bin/backup
```

- Fields: minute, hour, day of month, month, day of week (0 or 7 = Sunday),
  then the command. `crontab -e` edits yours, `crontab -l` lists it.

**Remember:** min hour dom mon dow cmd.
