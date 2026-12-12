# Answer: Throw away changes to a file

```sh
git restore config.ini       # older: git checkout -- config.ini
```

- It overwrites the file with the staged (or committed) version. The lost edits
  are not recoverable.

**Remember:** `git restore file`.
