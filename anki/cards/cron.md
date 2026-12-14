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

## user-crontabs (medium)
Does every user have their own crontab? How is it edited, and where is it
stored?
---
Yes, one per user, and the cron daemon (userspace) runs its jobs as that
user. `crontab -e`, `-l`, `-r` act on your own; root uses `-u alice` for
someone else's (others get "must be privileged to use -u"). The file sits in
a spool directory that depends on the implementation (cronie
`/var/spool/cron/<user>`, Debian `/var/spool/cron/crontabs/<user>`, NixOS
`/var/cron/tabs/<user>`). Don't edit it by hand: `crontab` checks the syntax
before installing.

## system-crontab (medium)
How do `/etc/crontab` and `/etc/cron.d/*` differ from a user crontab?
---
They are system crontabs: five time fields, then a **user** field, then the
command. Root edits them directly, not with `crontab`. On NixOS,
`/etc/crontab` is generated from `services.cron.systemCronJobs`, and its cron
(ISC cron 4.1) has no `/etc/cron.d`.

## user-field (hard, react)
What happens when you copy a crontab line between a system crontab and a user
crontab?
---
It breaks without a warning when installed. In a user crontab (root's too),
the user name runs as a command (`root: not found`, only visible in the
mailed output). In a system crontab, the first word of the command is taken as
the user: cronie logs `getpwnam() failed - user unknown` at each run, or runs
it as that user if one has that name.
