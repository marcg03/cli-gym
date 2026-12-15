# Answer: Rename a tracked file

```sh
git mv app.py login.py
```

- Same as `mv` plus `git rm --cached OLD` and `git add NEW`. Git doesn't
  store renames: it detects them by content (`git log --follow`, `-M`).
- `git rm` deletes and stages; `git rm --cached` only untracks.

**Remember:** `git mv OLD NEW` renames the file and stages both sides.
