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

## end-follow
Which journalctl options jump to the end or follow?
---
`-e` opens the pager at the end (with `-n 1000` lines by default), `-f`
follows new messages like `tail -f` (last 10 first), `-n N` limits to the
last N entries, `-r` newest first. `-fu nginx` follows one unit.

## identifier
How do you show messages of a script or a tag rather than a unit?
---
`-t ID` (`--identifier`): entries with `SYSLOG_IDENTIFIER=ID`, the tag set by
`logger -t ID` and `systemd-cat -t ID` (programs default to their name).
`-T ID` excludes one. Cron jobs and shell scripts often log without a unit
of their own, so `-u` doesn't find them.

## grep-case (medium, react)
Is `journalctl -g error` case-sensitive?
---
Smart case: a pattern in lower case matches any case, a pattern with a
capital letter is case-sensitive (like less `-i`). `--case-sensitive=true`
or `false` forces it. The pattern is a PCRE2 regex on MESSAGE.

## priority-range (medium)
How do you show a range of priorities with journalctl?
---
`-p err` means err and worse (emerg..err); `-p warning..err` shows only
those levels; names or numbers (0 emerg ... 7 debug) both work. Messages
from a service's stdout are `info` unless prefixed like `<3>` or using
SyslogLevel.

## timestamps
How do you change the timestamps journalctl prints?
---
`-o short-iso` (`2026-12-15T10:02:00+0000`), `short-precise` (microseconds),
`short-monotonic` (seconds since boot), `short-unix`, `--utc` for UTC. `-o
cat` drops them. Time filters `-S`/`--since` and `-U`/`--until` take
`2026-12-15 10:00`, `yesterday`, `-1h`, `@EPOCH`.

## other-journals (medium)
How do you read journal files that aren't the running system's?
---
`-D DIR` (`--directory`) reads the journal files in DIR, `--file GLOB` given
files, `-m` (`--merge`) all journals including remote ones, `--root DIR` the
journal of a system mounted at DIR (a rescue disk), `-M machine` a
container's. Files live in `/var/log/journal/MACHINE-ID/` (persistent) or
`/run/log/journal/` (volatile).

## user-journal (medium)
How do you read the logs of user services?
---
`journalctl --user` (your user journal) or `--user-unit=NAME` for one of
your `systemctl --user` services. As root, `_UID=1000` matches everything
a user's processes logged.

## vacuum-more (medium)
Which options trim the journal on disk?
---
`--vacuum-size=500M`, `--vacuum-time=2weeks`, `--vacuum-files=5`: delete the
oldest archived files until the limit is met (the active file is untouched;
`--rotate` archives it first). For a permanent limit, `SystemMaxUse=` in
`journald.conf`.

## cursor (hard)
How does a script read only the journal entries it hasn't seen yet?
---
Every entry has a cursor (`-o json` shows `__CURSOR`). `--cursor-file=FILE`
starts after the cursor saved in FILE and saves the last one back, so each
run prints only new entries. `--after-cursor=C` / `--cursor=C` do it by hand,
`--show-cursor` prints the last one.

## verify (hard)
What does `journalctl --verify` check?
---
The consistency of the journal files (corruption after a crash or full
disk) and, with Forward Secure Sealing set up (`--setup-keys`), that nobody
altered old entries. Corrupt files are renamed `*.journal~` by journald and
can still be read.
