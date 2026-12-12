# Answer: Pull without a merge commit

```sh
git pull --rebase
```

- A plain pull merges, which adds a merge commit when both sides moved.
  `--rebase` replays your commits on top instead. `git config pull.rebase true`
  makes it the default.

**Remember:** `git pull --rebase`.
