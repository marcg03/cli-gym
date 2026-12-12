# Answer: Keep a file open in your shell

```sh
exec 5>> log.txt      # open for appending, as fd 5 of this shell
echo started >&5
exec 5>&-             # close it
ls -l /proc/$$/fd
```

- `exec` with only redirections changes the shell's own fds instead of a
  command's. One open, many writes: cheaper than `>> log.txt` on every line.
- `exec 5< file` opens for reading (`read -u 5 line`), `exec 5<> file` both.
- POSIX.

**Remember:** `exec N>> file`, then `>&N`.
