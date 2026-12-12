# Answer: Always make a merge commit

```sh
git merge --no-ff feature
```

- `--no-ff` records a merge commit, so the history shows the branch as a unit.
  `--ff-only` refuses unless it can fast-forward.

**Remember:** `--no-ff` always merges, `--ff-only` never does.
