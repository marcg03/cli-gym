# Answer: Mirror a folder

```sh
rsync -a --delete site/ backup/
```

- Without `--delete`, rsync only adds and updates. With it, files missing from
  the source are removed from the destination; try it with `-n` first.

**Remember:** `--delete` for a mirror; `-n` first.
