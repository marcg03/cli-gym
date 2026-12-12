# Answer: Get the full history of a shallow clone

```sh
git fetch --unshallow
```

- `--unshallow` fetches all missing history; `--deepen=N` adds N commits.
  `git rev-parse --is-shallow-repository` tells you which kind you have.

**Remember:** `git fetch --unshallow`.
