# ps (procps-ng)

## syntaxes
What are ps's three option syntaxes?
---
- UNIX: grouped, with one dash: `ps -ef`, `ps -eo pid,comm`.
- BSD: grouped, with no dash: `ps aux`, `ps axjf`.
- GNU: long options with two dashes: `--sort`, `--forest`, `--no-headers`.

They can be mixed in one command (`ps -eo pid,rss --sort=-rss`), but the same
letter can mean different things with and without the dash.

## where-from
Where does ps get its information?
---
From the files the kernel exposes in `/proc` (`/proc/PID/stat`, `status`,
`cmdline`, `environ`...). ps itself is plain userspace with no privileges:
it reads, formats, filters and sorts. The kernel only keeps the counters.

## default-selection
What does a plain `ps` with no options select and show?
---
Processes with your effective user ID that are on your current terminal.
Columns: PID, TTY, TIME (CPU time) and CMD (the executable name). Without a
terminal (cron, a service, ssh with a command) it matches every process of
yours that has no terminal, which for root can look like `ps -e`.

## all-unix
`ps -e` vs `ps -A`?
---
The same: every process on the system. Both are UNIX syntax (POSIX).

## dash-a (medium)
What does UNIX `ps -a` select?
---
Every process that has a terminal, except session leaders (such as your
login shells). Different from BSD `a`, which keeps session leaders.

## bsd-a-x-u
What do the BSD options `a`, `x` and `u` of `ps aux` each do?
---
- `a`: lift "only yours": processes of all users that have a terminal.
- `x`: lift "must have a terminal": also daemons and anything without one.
- `u`: the user-oriented format: USER, PID, %CPU, %MEM, VSZ, RSS, TTY, STAT,
  START, TIME, COMMAND.

`ax` together = every process (like `-e`); `u` only picks the columns.

## bsd-defaults (medium)
What changes as soon as you use any BSD-style (no dash) option?
---
The selection becomes "your processes, on any terminal" (until `a` or `x`
lifts a limit), a STAT column is added, and COMMAND shows the full command
line (args) instead of the executable name.

## dash-aux (medium, react)
Why is `ps -aux` not the same command as `ps aux`?
---
With the dash it is UNIX syntax: `-a` plus `-u x`, "processes of user x".
procps only falls back to the BSD meaning because no user named x exists.
Create a user x and the output changes. Write `ps aux`.

## additive (medium, react)
`ps -C worker -p 1`: workers, PID 1, or only PID 1 if it is a worker?
---
Workers and PID 1. Selection options add up (a union): the default selection
is dropped, then every process matching any option is shown. To narrow a set,
filter the output (or use `-N` to invert).

## deselect (medium)
What do `-N` and `--deselect` do?
---
Invert the selection: every process except the ones the other selection
options match. `ps -N -C sleep` lists everything but `sleep`s.

## by-name
How does `-C` select processes?
---
By command name (`comm`, the executable's name), a comma-separated list:
`ps -C nginx,sshd -o pid=`. Not the command line: for arguments, use
`ps -eo pid,args` with grep, or `pgrep -f`.

## comm-15 (hard, react)
`ps -o comm` shows `a-really-long-p` for `a-really-long-process-name`. Why,
and what does `-C` match?
---
The kernel stores a task's name (`/proc/PID/comm`) in 16 bytes: 15
characters and a NUL. procps 4.0.7 compares only those 15 characters, so
`-C a-really-long-process-name` matches, and so does any longer name that
starts with the same 15 characters. `args` keeps the full command line.

## script-comm (hard, react)
A script `/tmp/job.py` starts with `#!/usr/bin/env python3`. What does ps show
as its comm, and why does `ps -C job.py` find nothing?
---
`python3`. The kernel names a task after the file it execs: running
`/tmp/job.py` sets comm to `job.py`, but then `env` execs `python3`, which
renames it again. With `#!/usr/bin/python3` (no env) comm stays `job.py`;
`python3 job.py` gives `python3`. Search `args` for the script instead.

## by-pid
How do you select processes by PID with ps, and by parent PID?
---
- `-p 1,42` (also `p` and `--pid`): these PIDs.
- `--ppid 42`: the children of 42 (direct children only).

## quick-pid (medium)
What is `-q PID` (quick mode)?
---
Like `-p`, but ps reads only the listed PIDs from `/proc` and keeps their
order. Faster on a busy system; sorting, forest and other selection options
are refused with it.

## by-user (medium)
`-u` vs `-U` (and `U`, `--user`, `--User`)?
---
- `-u`, `U`, `--user`: by effective user ID, whose permissions the process
  uses.
- `-U`, `--User`: by real user ID, who started it.

They differ for setuid programs: `passwd` run by alice has real user alice,
effective user root. `ps -U root -u root` = root both ways.

## by-group (hard)
`-G`, `--group` and `-g` in ps?
---
- `-G`, `--Group`: real group ID or name.
- `--group`: effective group ID or name.
- `-g`: ambiguous: session IDs if the list is all numbers, effective groups
  otherwise. Prefer `-s` or `--group`.

## by-session
How do you select every process in session 1234?
---
`ps -s 1234` (also `--sid 1234`). Find a process's session with
`ps -o sid= -p PID`.

## by-tty (medium)
How do you select processes by terminal, and ones with no terminal?
---
- `-t pts/1` (also `--tty`, BSD `t`): processes on that terminal. Forms:
  `/dev/pts/1`, `pts/1`.
- `-t -`: processes without a controlling terminal (daemons).
- `T` (or `t` with no list): the terminal ps runs on.

## running-only (medium)
What does BSD `r` do?
---
Restricts the selection to processes that are running or runnable (state R).
`ps r` on an idle system often shows only ps itself.

## full-format
What columns does `ps -f` add, and what is `-F`?
---
`-f`: UID, PID, PPID, C (CPU %, integer), STIME (start), TTY, TIME, CMD
(full command line). `-F` adds SZ (pages), RSS (KiB) and PSR (CPU last run
on). Both are UNIX syntax: `ps -ef`, `ps -eF`.

## long-format (medium)
`ps -l` vs `ps -ly` vs BSD `l`?
---
- `-l`: F, S, UID, PID, PPID, C, PRI, NI, ADDR, SZ, WCHAN, TTY, TIME, CMD.
- `-ly`: drops F, shows RSS in place of ADDR (always `-`).
- `l`: BSD long: adds VSZ and RSS. PRI differs: for nice 0 `-l` shows 80,
  `l` shows 20.

## job-format (medium)
`ps -j` vs BSD `j`?
---
- `-j`: PID, PGID, SID, TTY, TIME, CMD.
- `j`: PPID, PID, PGID, SID, TTY, TPGID, STAT, UID, TIME, COMMAND.

For job control questions: process group, session, and TPGID (the terminal's
foreground process group, -1 without a terminal).

## bsd-formats (medium)
What do the BSD format letters `u`, `v`, `s`, `j`, `l` show?
---
- `u`: user-oriented (USER, %CPU, %MEM, VSZ, RSS, START...).
- `v`: virtual memory (MAJFL, TRS, DRS, RSS, %MEM).
- `s`: signals (PENDING, BLOCKED, IGNORED, CAUGHT masks).
- `j`: job control (PPID, PGID, SID, TPGID).
- `l`: long (F, PRI, NI, VSZ, RSS, WCHAN).

## user-format
What does `-o` take, and how do you rename or widen a column?
---
A comma (or space) separated list of format keywords: `-o pid,ppid,comm`.
`pid=ID` renames the header, `pid=` empties it. `args:20` sets a width (the
last column overflows anyway). `ps L` lists every keyword.

## headers (medium, react)
`ps -o pid= -o comm=` vs `ps -o pid= -o comm=NAME` vs `--no-headers`?
---
- All headers empty: no header line at all.
- One empty, one named: a header line still prints (with a blank for PID).
- `--no-headers` (also `--no-heading`): never a header, whatever the format.

## header-comma (hard)
`ps -o pid=X,comm=Y`: one column or two?
---
Two in procps 4.0.7 (X and Y), but it depends on the personality: elsewhere
it is one column named `X,comm=Y`. Use one `-o` per renamed column:
`-o pid=X -o comm=Y`.

## dash-O (medium)
What does `-O` do?
---
Like `-o`, but with default columns around yours: `ps -O rss` gives PID, RSS,
S, TTY, TIME, COMMAND. BSD `O` is overloaded: it guesses between this and an
old sort syntax. Use `-O` or `--sort` to be explicit.

## name-columns (medium)
`comm` vs `args` vs `cmd` vs `exe` in `ps -o`?
---
- `comm` (also `ucmd`, `ucomm`): the executable name, 15 characters max.
- `args` (also `cmd`, `command`): the full command line from argv, which the
  program can rewrite.
- `exe`: the path of the executable file (`/proc/PID/exe`).
- `fname`: the first 8 characters of comm.

## id-columns
`pid`, `ppid`, `pgid`, `sid`, `tpgid`, `tty`?
---
Process ID, parent's PID, process group ID, session ID, the foreground
process group of its terminal, and the controlling terminal (`?` if none).
`tty`, `tt` and `tname` are the same column.

## user-columns (medium)
`user` vs `euser`, `ruser`, `suser`, `fuser` (and the `*uid` forms)?
---
- `user`/`euser`/`uid`: effective user, used for permission checks.
- `ruser`/`ruid`: real user, who started the process.
- `suser`/`suid`: saved user, kept so a setuid program can switch back.
- `fuser`/`fuid`: filesystem user (Linux only), normally = effective.

Add `n` (BSD) to print numbers instead of names.

## pcpu (medium, react)
A process burned CPU for 2 seconds, then slept. `ps -o %cpu` shows 65 after 3
seconds, 33 after 6. Why does it never drop to 0 like top?
---
ps's %CPU is CPU time divided by the whole lifetime of the process, not the
current usage. top measures between two refreshes. For "now", use top or
`pidstat`. `c` is the same ratio as an integer.

## pmem
What is `%mem` in ps?
---
RSS as a percentage of physical RAM. Shared pages count in full in every
process that maps them, so summing the column overstates the RAM in use.

## time-columns (medium)
`time` vs `etime` vs `etimes` in ps?
---
- `time` (TIME): CPU time used, `[DD-]hh:mm:ss`.
- `etime` (ELAPSED): wall time since start, `[[DD-]hh:]mm:ss`.
- `etimes`: the same in seconds, easy to compare in scripts.

## start-columns (medium)
`start` vs `stime` vs `start_time` vs `lstart` in ps?
---
- `start`: `HH:MM:SS` if under 24 hours ago, else `Dec 14`.
- `stime` (= `start_time`): `HH:MM` the same day, `Dec14` the same year,
  else just the year. `bsdstart`: `HH:MM` under 24 hours, else `Dec 14`.
- `lstart`: the full date, `Tue Dec 15 08:56:40 2026`; `-D '%F %T'` (or
  `--date-format`) reformats it with strftime.

## state-letters
What do the ps STAT letters R, S, D, T, t, Z, I mean?
---
- R: running or runnable (on a run queue).
- S: interruptible sleep (waiting for an event).
- D: uninterruptible sleep, usually I/O; signals wait until it ends.
- T: stopped by job control (SIGSTOP, Ctrl-Z).
- t: stopped by a debugger.
- Z: zombie: exited, not yet reaped by its parent (`<defunct>`).
- I: idle kernel thread.

The state is the kernel's (`/proc/PID/stat`); ps only prints it.

## state-flags (medium)
What do the extra STAT characters `<`, `N`, `L`, `s`, `l`, `+` mean?
---
- `<`: high priority (negative nice).
- `N`: low priority (positive nice).
- `L`: has pages locked in memory.
- `s`: session leader.
- `l`: multi-threaded.
- `+`: in the foreground process group of its terminal.

`stat` shows them; `state` and `s` give only the letter.

## priority-columns (hard)
`ni`, `pri`, `rtprio`, `cls`/`policy` in ps?
---
- `ni`: nice value, -20 (most favoured) to 19.
- `pri`: priority; its scale depends on the format: for nice 0, `-l`
  shows 80, BSD `l` shows 20, `-o pri` shows 19.
- `rtprio`: real-time priority, `-` for normal processes.
- `cls`/`policy`: scheduling class: TS (normal), FF (FIFO), RR, B (batch),
  IDL (idle).

## wchan (hard)
What is the `wchan` column?
---
The kernel function a sleeping process waits in (`hrtimer_nanosleep` shows as
`hrtime`, `do_select`, `pipe_read`...). `-` when running. Useful for D-state
processes: it names what they block on.

## flags-column (hard)
What do 1 and 4 mean in ps's F column?
---
The sum of process flags: 1 = forked but didn't exec, 4 = used superuser
privileges. So 5 is both, 0 neither.

## thread-display (medium)
How do `-L`, `-T`, `H` and `m` show threads?
---
- `-L`: one line per thread, adds LWP (thread ID); with `-f`, NLWP too.
- `-T`: one line per thread, adds SPID (thread ID).
- `H`: threads as if they were processes.
- `m` / `-m`: threads after their process, on their own lines.

`nlwp` (or `thcount`) is the thread count; `lwp`, `tid`, `spid` the thread ID.

## trees (medium)
`--forest` vs BSD `f` vs `-H`?
---
- `--forest` and `f`: ASCII art branches (`\_`) under each parent.
- `-H`: indentation only.

Common: `ps -ejH`, `ps axjf`, `ps -ef --forest`. Children follow their
parent, so ps's own sort is replaced.

## sort
What is ps's sort syntax?
---
`--sort=key[,key...]` (BSD `k`), keys from the format keywords, `-` for
decreasing, `+` (default) for increasing: `--sort=-rss`,
`--sort=comm,-%cpu`. The key needn't be a shown column.

## width (medium, react)
Why does `ps aux` cut long command lines on screen but not in a pipe?
---
On a terminal ps cuts lines at the terminal's width. Into a pipe or file it
doesn't, unless `COLUMNS` is set (then it cuts there too). `w` widens to 132,
`ww` (or `-ww`) means unlimited; `--width N` (or `--cols N`) sets a width.

## grep-itself (react)
Why does `ps -ef | grep nginx` also show a `grep nginx` line?
---
grep runs at the same time as ps, with `nginx` in its arguments. Use
`grep '[n]ginx'` (the pattern no longer matches itself), `ps -C nginx`, or
`pgrep nginx`.

## no-header-bsd (hard)
What does BSD `h` do in ps?
---
Drops the header in Linux procps (like `--no-headers`), but in the BSD
personality it repeats the header on each page. `--no-headers` and
`--headers` mean the same everywhere.

## true-name (medium)
What do BSD `c`, `e` and `n` change?
---
- `c`: show the executable name instead of the command line (args as comm).
- `e`: append the environment to the command (`ps eww -p PID`).
- `n`: numbers instead of names for USER and WCHAN.

## env-var (hard)
What is `PS_FORMAT`?
---
An environment variable with a default `-o` list, used when no format option
is given: `PS_FORMAT=pid,comm ps -p 1`. A format option (`-f`, `u`) still wins.

## delimiter (medium)
How do you make ps print columns separated by a comma, with no padding?
---
`--delimiter ,` (one character): `ps --delimiter , -o pid,ppid,comm`.

## cumulative (hard)
What do BSD `S` and `--cumulative` add?
---
The CPU time of dead children that were reaped is summed into their
parent. Useful for a parent that forks many short-lived workers.

## signal-masks (hard)
How do you read which signals a process blocks, ignores or catches with ps?
---
BSD `s` shows the PENDING, BLOCKED, IGNORED and CAUGHT masks as hex;
`--signames` names them (`HUP,PIPE`). The masks come from the `Sig*` lines of
`/proc/PID/status`.

## help (medium)
How do you list every `-o` keyword, and get help by section?
---
`ps L` lists the format keywords and their headers. `ps --help s|l|o|t|m|a`:
simple, list, output, threads, misc, all.

## padded-list (medium, react)
`ps -p "$(ps -o pid= -C nginx)"` fails with `error: improper list`. Why?
---
ps right-aligns numbers, so `-o pid=` prints `   812` with leading blanks,
and list options (`-p`, `--ppid`, `-s`, `-C`) refuse a list that starts or
ends with a blank. Strip them (`tr -d ' '`), drop the quotes (word splitting
eats them), or use `pgrep`, which prints bare PIDs.
