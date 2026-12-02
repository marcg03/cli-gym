# Answer: Schedule a job on weekdays

```
crontab -e
30 6 * * 1-5 /usr/local/bin/backup
```

- `crontab -e` opens your crontab in `$EDITOR` (vi if unset) and installs it
  when you save and quit. `crontab -l` lists it.
- Fields: minute, hour, day of month, month, day of week (0 or 7 = Sunday),
  then the command.

**Remember:** `crontab -e`; min hour dom mon dow cmd.
