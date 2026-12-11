# cron

## fields
What are the five time fields of a crontab line?
---
Minute (0-59), hour (0-23), day of month (1-31), month (1-12 or jan-dec), day
of week (0-7, 0 and 7 are Sunday, or sun-sat), then the command.

## syntax
How do you write lists, ranges and steps in a crontab field?
---
`1,15` a list, `1-5` a range, `*/15` every 15, `0-30/10` every 10 within a
range.

## special-strings
What do `@reboot`, `@daily`, `@weekly` and `@hourly` mean in a crontab?
---
They replace the five fields: once at startup, `0 0 * * *`, `0 0 * * 0`,
`0 * * * *`. Also `@monthly`, `@yearly`.

## dom-dow (medium, react)
A crontab line sets both day of month (13) and day of week (5). When does it
run?
---
On every 13th and on every Friday: when both are restricted, either one
matching is enough. Check the other in the command instead.

## percent (medium, react)
Why does a crontab command cut off at `%`?
---
cron turns an unescaped `%` into a newline (the rest is standard input).
Escape it: `date +\%F`.

## env (medium)
What environment does a cron job run with?
---
A minimal one: `SHELL=/bin/sh`, a short `PATH`, HOME of the user, no login
files. Set variables at the top of the crontab or use full paths.

## timezone (medium)
In which time zone does cron read the times?
---
The system's local time (cronie also takes `CRON_TZ=` in the crontab).
Around DST changes, jobs in the skipped or repeated hour may run zero or two
times.
