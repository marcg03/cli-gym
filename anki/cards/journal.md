# The systemd journal

## what
What is the journal?
---
systemd's log store, written by `systemd-journald`: every service's output,
syslog messages and the kernel log, with fields, read with `journalctl`.

## priorities
What are the journal priorities, from 0 to 7?
---
emerg, alert, crit, err, warning, notice, info, debug.

## priority-filter
What does `journalctl -p err` show?
---
Messages of priority err and more severe (0 to 3). A range: `-p warning..err`.

## message-field
Which field holds the log text itself?
---
`MESSAGE`.

## trusted-fields (medium)
What does a leading underscore mean, as in `_PID` or `_SYSTEMD_UNIT`?
---
A trusted field, added by journald itself; the program logging can't fake it.

## common-fields (medium)
What are `_SYSTEMD_UNIT`, `_COMM`, `_UID` and `SYSLOG_IDENTIFIER`?
---
The unit the process belongs to, its command name, its user ID, and the tag
it logged under.

## unit-match (medium)
Is `journalctl -u nginx` the same as `journalctl _SYSTEMD_UNIT=nginx.service`?
---
No: `-u` also shows systemd's own messages about the unit (started, failed)
and its core dumps.

## match-logic (medium)
How do several matches combine, as in `journalctl _COMM=a _COMM=b _UID=0`?
---
The same field is OR, different fields are AND: (a or b) and UID 0. A `+`
between groups means OR.

## list-values (medium)
How do you list every value a field has, such as every unit that logged?
---
`journalctl -F _SYSTEMD_UNIT`.

## output-modes
Which `-o` output modes are useful?
---
`cat` (messages only), `short-iso` (ISO times), `verbose` (every field),
`json` (one JSON object per line).

## boots
What does `journalctl -b -1` show?
---
The previous boot's messages. `-b` alone is this boot; `--list-boots` lists
them.

## volatile (medium, react)
Logs from before the last reboot are gone. Why?
---
The journal is volatile, in `/run/log/journal`. With the default
`Storage=auto` it is kept only if `/var/log/journal` exists.

## rate-limit (hard, react)
The journal says "Suppressed N messages from unit". What happened?
---
The unit hit journald's rate limit (`RateLimitBurst=` messages per
`RateLimitIntervalSec=`, 10000 per 30 s by default) and the rest was dropped.

## explain
What does `journalctl -x` add?
---
Explanations from the message catalog for known messages, such as why a unit
failed.

## write-to-journal (medium)
How do you write to the journal from a shell?
---
`logger -t tag 'text'`, or `systemd-cat -t tag cmd` to log a command's output.

## cgroup-attribution (medium)
A service starts a child process that logs. Under which unit do its lines
appear?
---
Under the service's: journald sets `_SYSTEMD_UNIT` from the cgroup of the
process that logged, and children stay in the service's cgroup. So `-u`
shows the service's own lines, its children's, and systemd's lines about it.

## since-format (medium)
Which time grammar do `journalctl --since` and `--until` take?
---
systemd timestamps (systemd.time(7)): `'2026-01-31 14:00'`, `today`,
`yesterday`, `'-1h'`, `'10 min ago'`, `@EPOCH`. Test with `systemd-analyze
timestamp`.
