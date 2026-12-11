# Time specs across tools

## durations
How do `sleep`, `timeout`, systemd and `nix-collect-garbage` write "90 seconds"
or "30 days"?
---
| Tool | Example | Units |
|---|---|---|
| `sleep`, `timeout` | `sleep 1.5m`, `timeout 90s cmd` | `s m h d`, one letter, no spaces |
| systemd (`TimeoutSec=`, `OnUnitActiveSec=`, `RuntimeMaxSec=`) | `1min 30s`, `1h30min` | `us ms s min h d w M y` |
| `nix-collect-garbage --delete-older-than` | `30d` | days only |
| tmpfiles.d age | `10d` | systemd spans |

`m` is minutes in both sleep and systemd; capital `M` is a month in systemd.

## bare-number (medium)
What does a bare number mean as a duration?
---
`sleep 5` and `timeout 5`: seconds. Most systemd `...Sec=` settings: seconds too,
but `RuntimeMaxSec=` and friends also take `infinity`. `-mtime 5` in find: days.
`-mmin 5`: minutes. `ssh -o ConnectTimeout=5`: seconds. Always check the unit.

## calendar
cron line vs systemd `OnCalendar=`: field order?
---
cron: `minute hour day-of-month month day-of-week`, smallest first:
`30 2 * * 1-5`.
OnCalendar: `[weekday] year-month-day hour:minute[:second]`, largest first:
`Mon..Fri *-*-* 02:30:00`. Test it with `systemd-analyze calendar '...'`.

## cron-dom-dow (hard, react)
`0 0 13 * 5` in cron: Friday the 13th?
---
No. When both day-of-month and day-of-week are restricted, cron runs when
*either* matches: every 13th and every Friday. systemd's `Fri *-*-13` means both.

## find-rounding (medium, react)
What does `find -mtime +1` match?
---
Files at least 2 days old. find counts whole 24-hour periods, rounded down,
then `+1` means "more than 1": a 47-hour-old file is 1 day old and isn't
matched. Use `-mmin +1440` for "over 24 hours", or `-newermt` for a moment.

## absolute
Which tools take free-form dates like `yesterday` or `'2026-03-01 12:00'`?
---
GNU `date -d`, `touch -d`, `find -newermt`: the same parser. `git log --since`
/`--until` (git's own approxidate: also `2.weeks.ago`). `journalctl --since`/
`--until`: systemd timestamps (`systemd.time(7)`): `yesterday`, `today`, `-1h`,
`+5min`, `'2 days ago'`, but not `next friday`, which `date -d` accepts. Test one
with `systemd-analyze timestamp '...'`.

## relative (medium)
"One hour ago" in `date`, `journalctl`, `git` and `find`?
---
`date -d '1 hour ago'` (or `-1 hour`), `journalctl --since -1h` (or `'1 hour
ago'`), `git log --since='1 hour ago'`, `find -mmin -60` (modified less than 60
minutes ago).

## git-lenient (medium, react)
What does git do with `--since='2 weks ago'`?
---
It doesn't complain: approxidate guesses and ignores words it doesn't know, so
a typo silently gives another date. `date -d` and `journalctl` refuse bad input
with an error.

## epoch
Seconds since 1970 in each tool?
---
`date +%s` prints it, `date -d @1700000000` reads it. `find -printf '%T@'`,
`stat -c %Y`, `git log --format=%ct`, `journalctl -o json` (`__REALTIME_TIMESTAMP`,
in microseconds), `journalctl --since @1700000000`.

## touch-t (medium)
`touch -d` vs `touch -t`?
---
`-d` takes free-form words like `date -d` (`'3 days ago'`). `-t` takes the old
POSIX stamp `[[CC]YY]MMDDhhmm[.ss]`: `touch -t 202603011200 f`.
