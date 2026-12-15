# date

## d-grammar
Which forms does `date -d` (GNU) accept?
---
Absolute dates (`2026-01-31 14:05`, `Jan 31`), words (`now`, `today`,
`tomorrow`, `next friday`, `last month`), relative items (`+3 days`,
`2 weeks ago`, `1 hour`), `@EPOCH`, combined: `2026-03-01 +1 month`.

## d-users (medium)
Which other commands read the same date grammar as `date -d`?
---
`touch -d`, `find -newermt`, `tar --newer-mtime`, `date -f`... (all GNU,
same parser: "Date input formats" in the coreutils info manual).

## month-rollover (medium, react)
`date -d '2026-01-31 +1 month'` prints March 3. Why?
---
Adding a month keeps the day number: February 31 rolls over to March 3.
Count from the 1st or the 15th of the month instead.

## iso
How do you print a date in ISO 8601 with date?
---
`date -I` (date only), `-Iseconds` or `--iso-8601=seconds` (with time and
offset: `2026-01-31T14:05:09+00:00`), `--rfc-3339=seconds` (space instead of
`T`).

## iso-8601 (medium)
What does ISO 8601 look like, and why use it?
---
`YYYY-MM-DDTHH:MM:SS±HH:MM` (`Z` for UTC), durations like `P1DT2H`. Biggest
unit first, so it sorts as text and is never ambiguous about day and month.

## utc-tz
How do you show a time in UTC, or in another zone, with date?
---
`date -u` for UTC, `TZ=Asia/Tokyo date` for any zone (the zone names come from
tzdata).

## fmt-date
Which date format codes print the parts of a date?
---
- `%Y` 2027, `%y` 27, `%C` century 20.
- `%m` month 01, `%d` day 03, `%e` day with a space ` 3`.
- `%F` = `%Y-%m-%d`, `%D` = `%m/%d/%y` (US order).
- `%j` day of the year 001 to 366.

## fmt-time
Which date format codes print the time of day?
---
- `%H` 00-23, `%I` 01-12 with `%p` AM/PM (`%P` am/pm), `%M` minutes, `%S`
  seconds.
- `%T` = `%H:%M:%S`, `%R` = `%H:%M`.
- `%N` nanoseconds; `%3N` milliseconds.
- `%s` seconds since 1970-01-01 UTC (epoch).

## fmt-names
Which date format codes print names and weekday numbers?
---
- `%a` Sun, `%A` Sunday, `%b` (or `%h`) Jan, `%B` January (in the locale's
  language).
- `%u` weekday 1-7 with Monday 1, `%w` 0-6 with Sunday 0.
- `%Z` zone name (UTC, CEST), `%z` offset +0200, `%:z` +02:00.

## fmt-week (medium, react)
`%V`, `%U`, `%W`, `%G`: which week and year do they give?
---
- `%V`: ISO 8601 week 01-53 (weeks start Monday; week 1 holds the first
  Thursday). Pair it with `%G`, the ISO week-based year: 2027-01-03 is
  `%G-W%V` = 2026-W53, while `%Y` says 2027.
- `%U`: week number with weeks starting Sunday, `%W`: starting Monday; days
  before the first such day are week 00.

## fmt-pad (medium)
How do you change padding and case in a date format?
---
After `%`: `-` no padding (`%-d` 3), `_` pad with spaces (`%_m`), `0` pad
with zeros, a width (`%10Y`), `^` upper case (`%^a` SUN), `#` swap case
(`%#Z` utc). GNU extensions, not POSIX.

## epoch
How do you convert between epoch seconds and dates?
---
`date +%s` prints now as epoch seconds; `date -d @1700000000` turns seconds
back into a date (`-u` for UTC). Epoch time is always UTC; only the display
depends on the time zone. The kernel keeps time this way (`clock_gettime`).

## ref-file
How do you print a file's modification time with date?
---
`date -r FILE` (`--reference`), with any format: `date -r build.log +%F`.
`stat -c %y FILE` gives the same time from stat.

## plus-after-time (hard, react)
Why does `date -u -d '2026-03-10 09:30 +3 days'` print March 11, 06:30?
---
After a time of day, `+3` is read as a time zone offset (UTC+3), and `days`
alone means one day. Write `2026-03-10 09:30 3 days`. `date --debug -d ...`
shows how the string was parsed.

## invalid
What does date do with a string it can't parse?
---
Prints `date: invalid date 'xx'` and exits 1, so `date -d "$s" +%s` can
validate a date in a script. It accepts surprising things though: `date -d
'last day'` is yesterday.

## set-clock (medium)
How do you set the system clock?
---
`date -s '2026-12-15 10:00'` as root (the kernel's `clock_settime`). On a
systemd machine use `timedatectl set-time`, which refuses while NTP sync
(`timedatectl set-ntp`) is on. The hardware clock is separate (`hwclock`).
