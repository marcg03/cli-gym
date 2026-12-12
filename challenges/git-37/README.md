# Answer: Settle a conflict with their side

```sh
git checkout --theirs config.ini
git add config.ini
git commit --no-edit
```

- During a merge, `--ours` is the branch you're on, `--theirs` the one coming
  in. `git add` marks the file resolved. `git merge --abort` gives up.

**Remember:** `--ours` = here, `--theirs` = incoming.
