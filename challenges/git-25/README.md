# Answer: Undo a commit, keep its changes

```sh
git reset --soft HEAD~1
```

- `reset` moves the branch to another commit. `--soft` leaves the index and
  files as they are, `--mixed` (default) unstages, `--hard` also resets files and
  loses the changes.

**Remember:** `--soft` keeps staged, `--mixed` unstages, `--hard` deletes.
