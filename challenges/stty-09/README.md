# Answer: Free Ctrl-S from flow control

```sh
stty -ixon
```

- `ixon` is software flow control: Ctrl-S (stop) pauses output, Ctrl-Q (start)
  resumes it, from the days of slow printers. `-ixon` frees both keys.
- Put it in `~/.bashrc` to keep it.

**Remember:** `stty -ixon`; Ctrl-Q unfreezes.
