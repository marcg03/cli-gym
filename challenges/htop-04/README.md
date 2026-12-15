# Answer: Open htop with a filter

```sh
htop -F worker
```

- `-F TEXT` / `--filter=TEXT` starts with a filter, as F4 (or `\`) does
  inside: a case-insensitive fixed string matched against the command
  line; `|` separates alternatives (`-F 'nginx|php'`). Esc in F4 clears it.
- Not saved to htoprc.

**Remember:** `htop -F text`; F4 inside.
