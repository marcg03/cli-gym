# Answer: Move files with rsync

```sh
rsync -a --remove-source-files inbox/ done/
```

- After a file is transferred (and verified), rsync deletes it from the
  source. Folders are never removed: clean them with `find inbox -type d
  -empty -delete`.

**Remember:** `--remove-source-files`.
