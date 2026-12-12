# Answer: Use the team's shared hooks

```sh
git config core.hooksPath .githooks
```

- `.git/hooks` is not tracked, so teams commit hooks elsewhere and point
  `core.hooksPath` at it.

**Remember:** `core.hooksPath`.
