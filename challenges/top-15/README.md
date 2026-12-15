# Answer: Get a missing column back

```sh
rm ~/.config/procps/toprc
```

- `W` in interactive top writes its settings (columns, sort, toggles) to
  `~/.config/procps/toprc` (or `~/.toprc` if that exists), and every later
  top reads it, batch mode included. So a script's `top -b` output depends
  on the toprc of whoever runs it.
- To keep the file, add the column back in top instead: `f`, move to `%MEM`,
  `d` or Space, `q`, then `W`.

**Remember:** toprc changes `top -b` too.
