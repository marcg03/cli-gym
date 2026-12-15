# Answer: Copy a commit and record where it came from

```sh
git cherry-pick -x $(git log main --format=%H --grep='Fix the tax rounding')
```

- Useful when backporting fixes to release branches: anyone can find the
  original.
- `-n` applies without committing; `A..B` picks a range; `-e` edits the
  message; `--continue`/`--abort` after conflicts.

**Remember:** `git cherry-pick -x` appends `(cherry picked from commit HASH)` to the message.
