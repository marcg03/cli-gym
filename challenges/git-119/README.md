# Answer: Give up a merge halfway

```sh
git merge --abort
```

- It resets the index and files to before the merge (it can't save
  uncommitted changes you had before starting, so merge from a clean tree).
- Same pattern: `git rebase --abort`, `git cherry-pick --abort`, `git revert
  --abort`, and `--continue` after resolving.

**Remember:** `git merge --abort` undoes a conflicted merge and restores the pre-merge state.
