# Answer: Your MANPATH hides the system pages

```sh
export MANPATH=~/opt/tool/share/man:
```

- A set `MANPATH` replaces the whole search path. An empty part, from a
  leading or trailing `:` or a `::`, stands for the default path, so the
  trailing colon keeps the system pages.
- Adding `~/opt/tool/bin` to `PATH` instead works too: man-db finds
  `../share/man` next to every bin folder on `PATH`.

**Remember:** `MANPATH=dir:` (trailing colon keeps the defaults).
