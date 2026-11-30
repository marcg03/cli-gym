# Answer: Limit one command only

```sh
(ulimit -f 1; ./grow.sh)
```

- `ulimit` changes the current shell and everything it starts. A subshell
  `( )` keeps the change to that command. Writing past `-f` raises SIGXFSZ.

**Remember:** limit one command with `(ulimit ...; cmd)`.
