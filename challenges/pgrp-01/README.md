# Answer: Find a job's process group

```sh
ps -o pid,ppid,pgid,sid,tty,comm
#  PID  PPID  PGID   SID TT    COMMAND
#  812   640   812   640 pts/0 farm
#  813   812   812   640 pts/0 sleep
```

- Each job of an interactive shell gets its own process group, led by its first
  process (PGID = its PID). Ctrl-C, Ctrl-Z and `kill %1` reach the whole group.
- A session (SID) holds the process groups of one login, tied to one terminal.
- POSIX.

**Remember:** `ps -o pid,pgid,sid,tty`.
