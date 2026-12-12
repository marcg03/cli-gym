# Answer: Work on two branches at once

```sh
git worktree add /tmp/hotfix hotfix
```

- A worktree is another folder checked out from the same repository: same
  history, its own branch and files. No stash, no second clone.
- A branch can be checked out in only one worktree at a time.

**Remember:** `git worktree add path branch`.
