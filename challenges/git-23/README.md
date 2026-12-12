# Answer: Unstage a file

```sh
git restore --staged config.ini     # older: git reset config.ini
```

- `--staged` resets the index entry only; the file keeps your edits.

**Remember:** `git restore --staged file`.
