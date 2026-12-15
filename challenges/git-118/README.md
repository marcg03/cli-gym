# Answer: Merge a branch as one new commit

```sh
git merge --squash feature
git commit -q -m 'Add the cart'
```

- The result is one ordinary commit on main: feature's commits stay out of
  main's history, and git won't see feature as merged (delete it with
  `branch -D`).
- Platforms' "Squash and merge" button does the same.

**Remember:** `git merge --squash B` stages B's combined changes; you then commit them as one.
