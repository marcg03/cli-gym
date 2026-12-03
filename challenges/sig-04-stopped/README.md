# Answer: Wake a stopped process

```sh
ps -o pid,stat,comm           # STAT T: stopped
kill -CONT <PID>
```

- SIGSTOP stops a process and can't be caught; SIGTSTP (Ctrl-Z) is the polite
  version a program may handle. SIGCONT resumes either. `fg` and `bg` send it.
- POSIX.

**Remember:** `kill -CONT PID`.
