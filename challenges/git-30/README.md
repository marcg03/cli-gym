# Answer: Delete untracked files

```sh
git clean -n -d     # preview
git clean -f -d
```

- `-n` shows what would go, `-f` is required to delete, `-d` includes folders,
  `-x` also ignored files.

**Remember:** `git clean -nd` then `-fd`.
