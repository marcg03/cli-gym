# Answer: Copy only files that are newer

```sh
cp -u new/* docs/
```

- `-u` (`--update`) copies only when the source is newer than the target or
  the target is missing. `--update=none` never overwrites (like the old `-n`),
  `--update=all` always does.

**Remember:** `cp -u`: update only.
