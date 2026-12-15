# top

## no-cursor
How do you act on one process in top?
---
top has no cursor: Up/Down and PgUp/PgDn only scroll the list. `k` (kill)
and `r` (renice) ask for a PID and offer the first row shown as the
default. So sort or scroll the target to the top and press Enter, or type
its PID.

## quit-help
How do you leave top, and get its key list?
---
`q` quits. `h` or `?` shows the help; `h` again shows the Ctrl keys, Esc
returns.

## line-one
What does top's first line show?
---
`top - 09:10:35 up 22 min, 2 users, load average: 0.79, 0.90, 0.58`: the
time, uptime, logged-in users and the 1, 5 and 15 minute load averages, as
`uptime` prints them. `l` hides it.

## load (medium)
What is the load average, and what is a high one?
---
The average number of tasks running or waiting to run over 1, 5 and 15
minutes. On Linux it also counts tasks in uninterruptible sleep (`D`, mostly
waiting on disk or NFS). Compare it with the CPU count (`nproc`): load 4 on
4 CPUs is full. The kernel computes it; top reads `/proc/loadavg`.

## load-io (medium, react)
Load average is 12, but `%Cpu(s)` shows 95% idle. What is going on?
---
Tasks stuck in `D` state (uninterruptible, waiting on I/O: a slow disk, a
hung NFS mount) count in Linux's load average without using CPU. Look for
`D` in the S column and at `wa`.

## tasks-line
What does top's Tasks line count?
---
`Tasks: 101 total, 1 running, 99 sleep, 0 d-sleep, 0 stopped, 1 zombie`:
processes by state. `d-sleep` is uninterruptible (D). In threads mode (`H`)
it reads `Threads:` and counts threads.

## cpu-us-sy-ni-id
In `%Cpu(s)`, what are `us`, `sy`, `ni` and `id`?
---
Shares of CPU time since the last update. `us`: user mode (programs' own
code), `sy`: kernel mode (system calls, kernel work), `ni`: user mode of
processes with a nice value above 0, `id`: idle.

## cpu-wa-hi-si-st (medium)
In `%Cpu(s)`, what are `wa`, `hi`, `si` and `st`?
---
`wa`: iowait, idle while some I/O is pending (idle time, not work). `hi`:
hardware interrupts. `si`: software interrupts (network, timers). `st`:
steal, time the hypervisor gave to other VMs while this VM wanted to run.

## wa-idle (medium, react)
`wa` is at 40%. Is the CPU busy?
---
No: iowait is idle time during which some I/O was pending. The CPU could run
other work; the disk is the bottleneck. A busy CPU would show it in `us` or
`sy`.

## mem-lines
In top's `MiB Mem` line, what are `total`, `free`, `used` and `buff/cache`?
---
`total` RAM; `free` unused; `buff/cache` page cache and buffers, which the
kernel drops when programs need memory; `used` = total minus available
(procps 4). All from `/proc/meminfo`.

## avail
What is `avail Mem` at the end of the swap line?
---
`MemAvailable` from `/proc/meminfo`: the kernel's estimate of how much
programs can get without swapping, counting free plus droppable cache. It is
the number to watch, not `free`.

## used-differs (medium, react)
top says 529 MiB used, htop says 236M on the same machine. Which is wrong?
---
Neither: they compute it differently. procps 4 (top, free) shows total minus
MemAvailable; htop shows total minus free, buffers and cache. Both come from
`/proc/meminfo`.

## pr-ni
What are top's PR and NI columns?
---
NI: the nice value, -20 (most CPU share) to 19 (least). PR: the kernel's
priority, 20 + NI for normal processes; `rt` for real-time ones. Lower PR
runs first.

## virt-res-shr
What are top's VIRT, RES and SHR?
---
VIRT: all address space mapped (ps VSZ). RES: resident in RAM now (ps RSS).
SHR: the part of RES backed by files or shared memory (RssFile + RssShmem),
which other processes may share. All in KiB, from `/proc/PID/statm`.

## pct-mem
How is `%MEM` computed?
---
RES divided by total RAM. So it sorts like RES and ignores VIRT.

## pct-cpu (medium)
Why can `%CPU` show 250%?
---
top's `%CPU` is a share of one CPU (Irix mode, the default). A process with
3 busy threads can use up to 300%. `I` switches to Solaris mode, which
divides by the number of CPUs so the most is 100%.

## states
What do the letters in top's S column mean?
---
`R` running or runnable, `S` sleeping (interruptible), `D` uninterruptible
sleep (usually I/O), `Z` zombie, `T` stopped by a signal, `t` stopped by a
debugger, `I` idle kernel thread. The kernel reports them in
`/proc/PID/stat`.

## time-plus
What is `TIME+`?
---
CPU time the process has used (user + system), as minutes:seconds.hundredths:
not how long it has existed. `TIME` without `+` drops the hundredths.

## units (medium)
What units do top's memory numbers use?
---
Process columns (VIRT, RES, SHR): KiB, plain numbers. Summary lines: MiB in
procps 4 (shown as `MiB Mem`). `e` and `E` (or `-e`, `-E`) rescale them;
letters k, m, g... are powers of 1024.

## toprc
Where does top keep settings, and how do you save them?
---
`W` writes them to `~/.config/procps/toprc` (or `~/.toprc` if that file
exists). Every top reads it at start, batch mode included.

## not-saved (medium, react)
You pressed `H` and set a filter with `o`, then `W`. Next time top opens
without either. Why?
---
`W` saves fields, sort, toggles like `c`, `i`, `V`, `1`, units and the delay,
but not threads mode (`H`), user filters (`u`) or other filters (`o`). Use
`top -H` on the command line.

## toggle-flags (medium, react)
Your toprc has `c` on. What does `top -c` do?
---
Turns it off: `-c`, `-i`, `-1` and `-S` reverse the state remembered in
toprc, they don't force it on.

## sort-keys
Which keys sort top's list?
---
`P` %CPU, `M` %MEM, `T` TIME+, `N` PID; `R` reverses the order; `<` and `>`
move the sort to the column on the left or right. `f` then `s` picks any
field. Every sort starts high to low.

## locate
How do you search for text in top?
---
`L` asks for a string and highlights the first match; `&` finds the next. It
doesn't make that process the first row, so `k` still defaults to the top
row.

## user-filter
How do you show one user's processes in interactive top?
---
`u` then a name or uid (effective user); `U` matches any of real, effective,
saved or filesystem user. `!name` inverts. An empty answer shows everyone
again.

## other-filter (medium)
How does top's `o` filter work?
---
`o` asks for `FIELD=value` (case-insensitive substring), `FIELD>n` or
`FIELD<n`, `!` in front to invert, as `COMMAND=python` or `%CPU>5.0`. `O` is
case-sensitive. Filters add up; `Ctrl-O` lists them, `=` clears them.

## filter-truncated (hard, react)
In top, `o` with `COMMAND=4343` matches nothing, though `c` shows
`/bin/sh /tmp/worker 4343`. Why?
---
The filter compares the text as displayed in the column, and the COMMAND
column was too narrow to show `4343`. A wider window helps; `-p PID` is the
sure way.

## header-toggles
What do `l`, `t` and `m` do in top?
---
They toggle the summary area: `l` the load average line, `t` the task and
CPU lines (text, bars, off), `m` the memory lines (text, bars, off).

## batch-width (medium, react)
`top -b | grep worker` misses a process you know is there. Why?
---
Written to a file or pipe, top's lines stop at 80 columns, so a command
line past that is cut and ends in `+`. Add `-w 512` (and `-c` for command
lines).

## list-fields
How do you list the field names that `top -o` accepts?
---
`top -O` prints one per line, then quits. `-o -FIELD` sorts low to high,
`-o +FIELD` high to low.

## kill-signal
In top, what does `k` send if you just press Enter at the signal prompt?
---
15, SIGTERM. You can type a number (`9`) or a name (`KILL`, `HUP`, `CONT`).

## ctrl-inspect (hard)
Which Ctrl keys show details of top's first-row process?
---
`Ctrl-K` its command line, `Ctrl-N` environment, `Ctrl-G` cgroups, `Ctrl-P`
namespaces, `Ctrl-A` capabilities, `Ctrl-U` supplementary groups, each in a
window at the bottom; pressing it again closes it. `Ctrl-L` shows top's
recent messages.

## cumulative (hard)
What does `-S` (or `S`) change in top?
---
Cumulative time: each process's TIME+ also counts the CPU time of its
children that have exited and been waited for. Useful for a shell whose
commands come and go.

## where-from (medium)
Where does top get its numbers?
---
From files the kernel provides: `/proc/loadavg`, `/proc/stat` (CPU times),
`/proc/meminfo`, and per process `/proc/PID/stat`, `statm` and `status`. top
only reads, computes rates (`%CPU`) and formats.
