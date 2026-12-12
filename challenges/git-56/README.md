# Answer: Remove a worktree

```sh
git worktree remove /tmp/review
```

- `git worktree list` shows them all. `remove` deletes the folder and the
  record; it refuses if the folder has changes (`--force` overrides).

**Remember:** `git worktree list`, `git worktree remove path`.
