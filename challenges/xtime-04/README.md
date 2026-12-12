# Answer: Translate OnCalendar to a cron schedule

```sh
echo '15 4 1 * *' > cron.txt
```

- Day 1 of every month at 04:15. cron reads `minute hour day-of-month month
  day-of-week`: `15 4 1 * *`.
- A cron gotcha with no systemd twin: when both day-of-month and day-of-week are
  set, cron runs when *either* matches.

**Remember:** cron fields go from smallest to largest: `minute hour dom month dow`.
