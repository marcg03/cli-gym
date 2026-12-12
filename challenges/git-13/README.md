# Answer: List the commits that touched a file

```sh
git log --format=%s -- config.ini > out.txt
```

- Paths after `--` limit the log to commits touching them. `-p` shows each
  change too, `--follow` keeps going through renames.

**Remember:** `git log -- path`.
