# Answer: List where man looks

```sh
manpath
```

- Without `MANPATH`, man-db builds the list from `PATH`: for each `.../bin` it
  adds `.../share/man` or `.../man` if it exists, plus the folders that
  `MANPATH_MAP` in `man_db.conf` maps it to.
- `man -w` with no name prints the same list.

**Remember:** `manpath`.
