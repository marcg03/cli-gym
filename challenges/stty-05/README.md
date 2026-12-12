# Answer: Move the interrupt key

```sh
stty intr ^X        # ^X typed as caret and X, or Ctrl-V Ctrl-X
```

- `intr` is the key the line discipline turns into SIGINT for the foreground
  job. `quit` (SIGQUIT, `^\\`) and `susp` (SIGTSTP, `^Z`) work the same way.
- `stty intr undef` disables it; `stty sane` brings back `^C`.

**Remember:** `stty intr ^X` sets the interrupt key.
