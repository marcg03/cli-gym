# Answer: Keep grep's colors in a file

```sh
grep --color=always ERROR app.log > out.txt
```

- `--color=auto` (the usual alias) colors only when writing to a terminal, so a
  file or pipe gets plain text. `always` forces it, `never` turns it off.
- Same three words in ls, diff, rg, fd, `git -c color.ui=always`, `ip -c=always`.
  jq says `-C` / `-M`; systemd tools read `SYSTEMD_COLORS=0/1`; many tools honor
  `NO_COLOR=1` (git and grep don't).

**Remember:** `--color=always` keeps colors in a pipe or file.
