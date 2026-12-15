# Answer: Reapply an older stash and keep it

```sh
git stash apply -q stash@{1}
```

- `git stash list` shows them, newest is `stash@{0}`. Names come from
  `git stash push -m`.
- `git stash show -p stash@{1}` previews it; `git stash drop stash@{1}`
  deletes one; `git stash branch NAME stash@{1}` makes a branch from it.

**Remember:** `git stash apply stash@{N}` applies a given stash and keeps it; `pop` also drops it.
