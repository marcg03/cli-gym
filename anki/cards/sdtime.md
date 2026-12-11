# systemd time grammar (systemd.time(7))

## three-kinds
Which three kinds of time value does systemd.time(7) define?
---
Time spans (`2h 30min`), timestamps (`2026-01-31 14:05`, `yesterday`, `-3h`),
and calendar events (`Mon..Fri 09:00`), each with its own grammar.

## span-units
Which units does a systemd time span take?
---
`us`, `ms`, `s`, `min`, `h`, `d`, `w`, `M` (month, 30.44 days), `y`, and long
forms (`sec`, `minutes`, `hours`, `weeks`). Several are summed: `1h 30min`,
spaces optional (`1h30min`).

## span-bare (medium)
What does a bare number mean in a systemd time span?
---
Seconds in most settings (`RestartSec=5`), but some settings say otherwise in
their docs (some take microseconds or minutes). Always add a unit.

## m-vs-M (medium, react)
In a systemd time span, what are `5m` and `5M`?
---
`5m` five minutes, `5M` five months. Write `5min` to be clear.

## timestamp-forms (medium)
Which forms does a systemd timestamp accept?
---
`[Weekday] YYYY-MM-DD [HH:MM[:SS[.frac]]] [zone]`, `HH:MM` (today), `now`,
`today`, `yesterday`, `tomorrow`, `+5min`, `-2d`, `3h ago`, `@EPOCH`.

## timestamp-users
Which commands read systemd timestamps?
---
`journalctl --since/--until`, `systemctl list-timers`, `systemd-run
--on-calendar`, `timedatectl set-time`, and `systemd-analyze timestamp`.

## calendar-lists (medium)
How do you write lists, ranges and steps in a calendar event?
---
Commas list values (`Mon,Wed`, `08,18`), `..` a range (`Mon..Fri`, `9..17`),
`~` counts from the end of the month (`*-*~01` is the last day).

## calendar-comma-trap (hard, react)
`OnCalendar=08:00,18:00` fires at 08:00 and 08:18. Why?
---
Commas list values inside one field: it is hour 08, minutes `00,18`. Write
`08,18:00`, or two `OnCalendar=` lines.

## calendar-timezone (medium)
How do you pin a calendar event to a time zone?
---
End it with the zone: `*-*-* 09:00 Europe/Berlin`. Without one, it follows the
system's local time.

## analyze
How do you check how systemd reads a time value?
---
`systemd-analyze timespan 'SPAN'`, `systemd-analyze timestamp 'WHEN'`,
`systemd-analyze calendar 'EXPR'` (with `--iterations=N` for the next N
times, `--base-time=` to count from another moment).

## nixos-dates (medium)
Which grammar do NixOS options like `nix.gc.dates` or
`system.autoUpgrade.dates` take?
---
systemd calendar events: they become a timer's `OnCalendar=`, so `weekly` or
`Sun 03:00` work, and `systemd-analyze calendar` tests them.
