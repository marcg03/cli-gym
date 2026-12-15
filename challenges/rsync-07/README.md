# Answer: Keep what a sync overwrites

```sh
rsync -a --backup --backup-dir=../old site/ live/
```

- `--backup` (`-b`) keeps replaced or deleted files; `--backup-dir` puts
  them in DIR (relative to the destination) with their paths, instead of
  `name~` next to them. Combine with `--delete` for a mirror with history.

**Remember:** `--backup --backup-dir=DIR`.
