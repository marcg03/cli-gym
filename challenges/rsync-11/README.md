# Answer: Copy only what isn't there yet

```sh
rsync -a --ignore-existing site/ live/
```

- `--ignore-existing` skips files present at the destination;
  `--existing` is the opposite (only update files already there). `-u`
  skips files that are newer at the destination.

**Remember:** `--ignore-existing`.
