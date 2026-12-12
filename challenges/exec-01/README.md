# Answer: Let a wrapper become the program

```sh
exec ./app "$@"      # last line of a wrapper
```

- `exec` makes the shell call execve itself instead of forking first: the
  program takes over the process, with the same PID and open files. Nothing
  after it runs.
- Wrappers and container entrypoints end with `exec`, so signals from systemd or
  docker reach the program, not a shell in between.
- POSIX.

**Remember:** `exec cmd` replaces the shell.
