# Answer: Look at an old commit without a branch

```sh
git switch --detach HEAD~2     # older: git checkout HEAD~2
```

- On a detached HEAD you're on a commit, not a branch. New commits there belong
  to no branch and are easy to lose. `git switch -` goes back.

**Remember:** `git switch --detach rev`.
