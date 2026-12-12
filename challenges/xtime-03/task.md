A crontab line runs a backup:

```
30 2 * * 1-5  /usr/local/bin/backup
```

Save the systemd `OnCalendar=` value for the same schedule (only the value) to
`calendar.txt`.
