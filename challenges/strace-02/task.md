`./start.sh` runs several programs, some of them from a child process, and one of
them fails without a word. Trace it so that every program it runs shows up,
tracing only execve, and save the trace to `out.txt` with strace's own output
option.

Then save the command that failed to `culprit.txt`: the program and its
arguments on one line, separated by spaces, like `cp -r src /srv/www`.
