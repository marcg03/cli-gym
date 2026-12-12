# Answer: Record a terminal session

```sh
script session.log
ls
date
exit
```

- `script FILE` starts a shell on a new pty and copies everything that shell
  prints, escape sequences included, to FILE (the typescript), between a
  `Script started` and a `Script done` line.
- `-a` appends instead of overwriting, `-q` skips the start and end messages
  on screen.

**Remember:** `script FILE`, then `exit` to stop.
