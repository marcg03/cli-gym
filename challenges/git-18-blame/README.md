# Answer: Find who last changed a line

```sh
git blame -L 4,4 app.py
```

- `blame` shows, for each line, the commit, author and date that last changed it.
  `-L start,end` limits the lines.

**Remember:** `git blame -L 4,4 file`.
