# Answer: Find who adopts an orphan

```sh
ps -o pid,ppid,comm -p "$(cat child.pid)"
```

- When a parent exits, its children are reparented to PID 1 of their PID
  namespace (here the sandbox's own init), or to the nearest ancestor marked
  as a subreaper. That process will `wait()` for them, so they don't stay zombies.
- POSIX: orphans go to "an implementation-defined system process". Linux only:
  subreapers (`PR_SET_CHILD_SUBREAPER`, used by systemd and container inits).

**Remember:** orphans go to PID 1 or a subreaper.
