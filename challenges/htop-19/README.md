# Answer: Stop htop from always opening as a tree

```sh
htop     # press t (or F5), then q: the setting is saved on quit
```

- htop saves its settings to `~/.config/htop/htoprc` on every quit, and
  `htop -t` once is enough to save `tree_view=1`. Toggle it off and quit,
  or delete the file for all defaults.
- The same goes for `-s`, `-d`, `-H` and `-M`; `-p`, `-u` and `-F` are not
  saved.

**Remember:** htop saves on quit, flags included.
