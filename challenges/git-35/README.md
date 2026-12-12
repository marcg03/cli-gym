# Answer: Merge a branch

```sh
git switch main
git merge feature
```

- Merge into the branch you're on. If main has no new commits, git just moves it
  forward (fast-forward), with no merge commit.

**Remember:** be on the target, then `git merge other`.
