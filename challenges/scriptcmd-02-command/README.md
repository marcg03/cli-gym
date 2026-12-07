# Answer: Capture a command as on a terminal

```sh
script -q -c ./status out.log
```

- `-c CMD` runs one command on the pty instead of a shell; it sees a terminal,
  so it colors (and line-buffers) as if you watched it.
- `-q` keeps script's own messages off the screen.
- `-e` (`--return`) makes script exit with the command's exit status.

**Remember:** `script -q -c CMD FILE`.
