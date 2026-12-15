# Answer: Open htop as a process tree

```sh
htop -t
```

- `-t` / `--tree` starts in tree view; `--tree=soft` or `=hard` picks how
  stable the tree stays while it updates. Inside htop, `t` or F5 toggles it.
- Surprise: htop writes its settings to `~/.config/htop/htoprc` when it
  quits, and some flags go in with them (`-t`, `-s`, `-d`, `-H`, `-M`), so
  plain `htop` keeps opening as a tree afterwards.

**Remember:** `htop -t`.
