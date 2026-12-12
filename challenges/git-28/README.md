# Answer: Bring back an older version of a file

```sh
git restore --source=<first-commit> config.ini
```

- `--source=` takes the file from any commit. `git rev-list --max-parents=0 HEAD`
  gives the first commit.

**Remember:** `git restore --source=REV file`.
