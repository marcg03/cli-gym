# Answer: Move a branch to another base

```sh
git rebase --onto main topic feature
```

- Read it as: take the commits of `feature` that are not in `topic`, and replay
  them onto `main`. A plain `git rebase main` would bring topic's commits too.

**Remember:** `rebase --onto NEWBASE OLDBASE branch`.
