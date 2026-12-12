# Answer: Always skip formatting commits in blame

```sh
git config blame.ignoreRevsFile .git-blame-ignore-revs
```

- Projects list mass-reformat commits in that file. GitHub reads it too.

**Remember:** `blame.ignoreRevsFile`.
