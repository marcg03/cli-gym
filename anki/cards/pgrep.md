# pgrep, pkill, pidof, killall (procps-ng, psmisc)

## what-for
What do pgrep and pkill do?
---
pgrep prints the PIDs of processes that match; pkill sends them a signal
(TERM by default). They take the same selection options and read `/proc`
like ps. The signal itself is delivered by the kernel (`kill(2)`).

## pattern (react)
Why does `pgrep work` also list `kworker/0:1` and `pool_workqueue`?
---
The pattern is an extended regex matched anywhere in the process name, so
it is a substring search. `-x` (`--exact`) requires the whole name to match:
`pgrep -x worker`. Anchors work too (`^worker$`).

## name-15 (react)
`pgrep -x my-long-daemon-name` finds nothing although it runs. Why?
---
pgrep matches the name the kernel keeps (`comm`), cut to 15 characters. pgrep
warns when the pattern is longer. Use `pgrep -f` to match the full command
line, or the first 15 characters with `-x`.

## full (react)
What does `-f` change, and what is its trap?
---
`-f` (`--full`) matches the pattern against the whole command line
(`/proc/PID/cmdline`), not just the name: `pkill -f 'worker 4343'`. Trap: a
shell script or `sh -c` that contains the pattern matches itself, so `pkill
-f` in a script can kill the script. pgrep never lists itself; `-A`
(`--ignore-ancestors`) also skips its parent shells.

## output
Which options change what pgrep prints?
---
- `-l`: PID and name. `-a`: PID and full command line.
- `-c`: only the count of matches.
- `-d SEP`: separator between PIDs (default newline): `pgrep -d, nginx`.
- `-w`: thread IDs (TIDs) instead of PIDs.

## newest-oldest
What do `pgrep -n` and `pgrep -o` select?
---
Only the most recently started (`-n`, newest) or the earliest started (`-o`,
oldest) of the matches. `pgrep -o nginx` finds the master process, which
starts before its workers.

## select-by
Besides the name, which attributes can pgrep and pkill select on?
---
- `-u USER`: effective user (`-U`: real user). `-G GROUP`: real group.
- `-P PPID`: children of that parent. `-s SID`: session. `-g PGID`: group.
- `-t TTY`: controlling terminal (`-t pts/3`).
- `-r STATE`: run state (`-r D`, `-r Z`). `-O SECS`: older than SECS.
- `-v`: invert. `-i`: ignore case. `-F FILE`: PIDs from a pid file.
Several options must all match (AND); lists within one option are OR.

## exit-codes
What exit status do pgrep and pkill return?
---
0: something matched (and for pkill, was signalled). 1: nothing matched.
2: syntax error (like an unknown user). 3: fatal error. Handy in scripts:
`pgrep -x sshd > /dev/null || start_it`.

## pkill-signal
How do you choose which signal pkill sends, and see what it hit?
---
`pkill -HUP -x nginx`, `pkill -SIGHUP`, `pkill -1` or `pkill --signal HUP`.
`-e` (`--echo`) prints each process it signalled; `-c` prints the count.
pkill has no `-l`: to see first, run `pgrep -a` with the same options.

## pidof
What is pidof, and how does it differ from pgrep?
---
`pidof sshd` prints the PIDs of processes whose program is exactly that name
(no regex), all on one line. `-s`: only one PID. `-x`: also match scripts by
their name. Simpler than pgrep, but with no other selection options.

## killall (react)
What does `killall nginx` do, and why be careful with killall?
---
On Linux (psmisc) it signals every process named exactly `nginx`. `-u USER`,
`-i` (ask each), `-w` (wait until they die), `-r` (regex), `-SIGNAL`. On
Solaris and other old Unixes `killall` kills every process on the system,
which is why scripts tend to use pkill.
