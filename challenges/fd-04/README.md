# Answer: Match a whole name with a glob

```sh
fd -g README.md > out.txt
```

- By default the pattern is a regex that can match anywhere in the name. `-g`
  makes it a glob that must match the whole name. `-p` matches the full path.

**Remember:** `fd -g 'glob'`.
