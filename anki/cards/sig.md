# Signals

## term-kill
SIGTERM vs SIGKILL?
---
SIGTERM (15, `kill`'s default) asks a process to exit: it can clean up, or
ignore it. SIGKILL (9) ends it at once and can't be caught, blocked or ignored.

## int-quit
What do SIGINT and SIGQUIT do?
---
SIGINT (2) is Ctrl-C: interrupt. SIGQUIT (3) is Ctrl-\: quit and dump core.
Both go to the terminal's foreground process group.

## hup
What is SIGHUP?
---
Signal 1, "hangup": sent when the terminal closes. Ends processes by default;
many daemons treat it as "reload your config".

## stop-tstp-cont
SIGSTOP, SIGTSTP and SIGCONT?
---
SIGSTOP (19) pauses a process and can't be caught. SIGTSTP (20) is Ctrl-Z, a
pause the program may handle. SIGCONT (18) resumes it.

## chld
What is SIGCHLD?
---
Sent to a parent when a child exits or stops. Ignored by default; a parent
handles it to call `wait()`.

## pipe
What is SIGPIPE?
---
Signal 13, sent when writing to a pipe or socket with no reader left. Ends the
writer: `yes | head -1` leaves yes with status 141 (128 + 13).

## segv-bus (medium)
SIGSEGV vs SIGBUS?
---
SIGSEGV (11): access to memory that isn't mapped or is forbidden (null pointer).
SIGBUS (7): a mapped address that can't be backed, e.g. past the end of a
truncated mmapped file, or misaligned access on some CPUs.

## other (medium)
What are SIGALRM, SIGUSR1/SIGUSR2 and SIGWINCH for?
---
SIGALRM: a timer from `alarm()` ran out. SIGUSR1/2: free for programs to define
(dd prints progress on USR1). SIGWINCH: the terminal was resized.

## uncatchable
Which signals can't be caught or ignored?
---
SIGKILL and SIGSTOP.

## disposition (medium)
What can a process do with a signal?
---
Take the default action (end, end with core dump, stop, or ignore), ignore it,
or catch it with a handler. Separately it can block it: blocked signals stay
pending until unblocked.

## exec (medium)
What happens to signal settings across `execve`?
---
Handlers are reset to the default (the code is gone). Ignored signals stay
ignored and the blocked mask is kept.

## kill-0 (medium)
What does `kill -0 PID` do?
---
Sends nothing: it only checks that the process exists and that you may signal
it (exit status 0 if so).

## exit-codes
Exit status above 128 from a shell?
---
The command was killed by signal (status - 128): 130 Ctrl-C (2), 137 SIGKILL
(9), 139 SIGSEGV (11), 143 SIGTERM (15).
