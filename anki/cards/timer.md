# systemd timers

## what-starts
Which unit does `backup.timer` start?
---
`backup.service`, the service with the same name, unless `Unit=` names
another.

## enable-timer (react)
You enabled `backup.service` but the timer never fires after a reboot. What should be enabled?
---
The timer: `systemctl enable --now backup.timer`. The service usually has no
`[Install]` section at all.

## timers-target
What goes in a timer's `[Install]` section?
---
`WantedBy=timers.target`.

## on-calendar
What does `OnCalendar=` set?
---
Wall-clock times to fire at, such as `daily` or `Mon..Fri 09:00`.

## calendar-shorthands
What do `daily`, `weekly` and `monthly` mean in `OnCalendar=`?
---
`*-*-* 00:00:00`, `Mon *-*-* 00:00:00` and `*-*-01 00:00:00`: at midnight.

## calendar-format (medium)
What is the full form of a calendar expression?
---
`DayOfWeek Year-Month-Day Hour:Minute:Second`, each part optional:
`Sat *-*-* 03:30:00`, or just `03:30`.

## calendar-step (medium)
How do you fire every 15 minutes with `OnCalendar=`?
---
`*:0/15`: every hour, minutes 0, 15, 30 and 45.

## on-boot-sec
What does `OnBootSec=10min` do?
---
Fires once, 10 minutes after the machine booted.

## on-unit-active-sec (medium)
What does `OnUnitActiveSec=1h` do?
---
Fires 1 hour after the service was last started, so with `OnBootSec=` it
repeats every hour.

## monotonic-vs-realtime (medium)
Monotonic versus realtime timers?
---
`OnBootSec=`, `OnStartupSec=`, `OnActiveSec=`, `OnUnitActiveSec=`,
`OnUnitInactiveSec=` count time from an event; `OnCalendar=` follows the
wall clock.

## on-startup-vs-boot (hard)
`OnStartupSec=` versus `OnBootSec=`?
---
`OnStartupSec=` counts from the start of the service manager itself; it
differs from boot for user managers, which start at login.

## persistent (medium)
What does `Persistent=true` do?
---
If the machine was off when an `OnCalendar=` time passed, the job runs as soon
as the timer starts again. Only for `OnCalendar=`.

## accuracy-sec (medium, react)
A timer set for 09:00:00 fires at 09:00:40. Why?
---
`AccuracySec=` defaults to 1 minute, so systemd may fire anywhere in that
window to batch wakeups. Set `AccuracySec=1s` for precision.

## randomized-delay (medium)
What does `RandomizedDelaySec=` do?
---
Adds a random delay up to that value, so many machines don't all fire at
once.

## list-timers-columns
What do the columns of `systemctl list-timers` mean?
---
`NEXT` and `LEFT`: when it fires next; `LAST` and `PASSED`: when it last
fired; then the timer and the unit it starts.

## oneshot-service
What `Type=` does a timer's service usually have?
---
`Type=oneshot`: it runs the job and ends, ready for the next tick.

## transient-timer (medium)
How do you schedule a command with a timer without writing unit files?
---
`systemd-run --on-calendar='*:0/5' cmd` (or `--on-active=30s`) creates a
transient timer and service.
