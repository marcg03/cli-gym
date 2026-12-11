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
`touch -d`, `find -newermt`, `tar --newer-mtime`, `sort -M`... (all GNU,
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
