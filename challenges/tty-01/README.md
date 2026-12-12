# Answer: Find your terminal

```sh
tty                       # /dev/pts/3
ps -o pid,tty,comm        # TT column: pts/3
```

- A pseudo-terminal (`/dev/pts/N`) is what a terminal window or ssh gives each
  shell. Processes without one (daemons) show `?`.
- POSIX: tty.

**Remember:** `tty`.
