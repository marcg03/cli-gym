# Answer: Drop the last commits entirely

```sh
git reset --hard HEAD~2
```

- `--hard` moves the branch and resets the files: uncommitted work is gone. The
  dropped commits stay in `git reflog` for a while.

**Remember:** `git reset --hard HEAD~N`.
