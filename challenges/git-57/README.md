# Answer: Clean up a worktree deleted by hand

```sh
git worktree prune
```

- Deleting a worktree folder by hand leaves its record in `.git/worktrees`, which
  still locks its branch. `prune` drops records whose folder is gone.

**Remember:** `git worktree prune` after an rm.
