# Answer: Apply a diff without committing

```sh
git apply --check fix.diff     # test first
git apply fix.diff
```

- `git apply` changes the files only, like `patch`, but all or nothing.
  `--check` tests, `--stat` summarizes, `-R` reverses, `--3way` merges.

**Remember:** `git apply [--check] file.diff`.
