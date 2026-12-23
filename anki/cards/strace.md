# Reading strace output

## line
`19 openat(AT_FDCWD, "/etc/hosts", O_RDONLY) = 3` in a strace log: what is
each part?
---
`19`: the process ID (shown with `-f`). `openat`: the system call. In the
parentheses: its arguments, decoded. After `=`: what the kernel returned, here
the new file descriptor 3.

## execve-line
`execve("/usr/bin/ls", ["ls", "/etc"], 0x7ffc... /* 13 vars */) = 0` in
strace: what are the three arguments?
---
The file to run, its argument list (`argv`, starting with the program's name),
and the environment: strace prints only its address and how many variables it
holds. `-v` prints them all. `= 0`: the process is now `ls`.

## signal-line
Lines without a call in strace: `--- SIGTERM {..., si_pid=812, ...} ---` and
`+++ exited with 3 +++`?
---
- `---`: the process received a signal. The braces hold the kernel's
  `siginfo`: for a signal sent with `kill`, `si_pid` is the sender.
- `+++`: the process ended, with that exit status, or `+++ killed by SIGKILL
  +++` when a signal ended it.

## sigchld
In strace: `18 --- SIGCHLD {..., si_code=CLD_EXITED, si_pid=19, ...,
si_status=0, ...} ---`. Who ended, and who is told?
---
Process 19 ended, with exit status 0, and the kernel tells its parent, 18.
With `si_code=CLD_KILLED`, `si_status` is the signal that killed it.

## tree
How do you rebuild the process tree from a `strace -f` log?
---
- From the ends: `P --- SIGCHLD {... si_pid=C ...}` says P is C's parent.
- From the starts: also trace `clone`, `clone3`, `fork` and `vfork`. The call
  in P returns the child's PID: `P clone(...) = C`. `-e trace=process` covers
  these with execve, wait and exit.

## no-execve
In a `strace -f -e trace=execve` log, a process only shows signals and its
exit, no execve. What is it?
---
A process that forked and never ran another program. In a shell script that is
a subshell: `( ... )`, or a builtin in a pipeline or in the background. It is a
copy of the shell, so there was nothing to exec.

## builtins (medium)
A script runs `echo` and `cd`, but `strace -f -e trace=execve` shows neither.
Why?
---
They are shell builtins: the shell does the work itself, with no new program.
Their system calls do show in a full trace (`write`, `chdir`).

## unfinished (medium)
`18 wait4(-1 <unfinished ...>`, and further down `18 <... wait4 resumed>...) =
19`: what happened?
---
One call, printed in two parts: while 18 was inside `wait4`, strace had
something to print for another process. Match the two by PID and call name.
`-ff -o FILE` writes one file per process (`FILE.PID`), so nothing is split.
