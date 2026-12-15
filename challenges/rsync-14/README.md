# Answer: Remove excluded files from a mirror

```sh
rsync -a --delete --delete-excluded --exclude=cache site/ live/
```

- Excluded names are also protected from `--delete` on the receiving side.
  `--delete-excluded` deletes them there too. A filter rule `P cache`
  protects only, `H` hides only.

**Remember:** `--delete-excluded`.
