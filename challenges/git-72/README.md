# Answer: Follow a file through a rename

```sh
git log --follow --format=%s -- login.py > out.txt
```

- Without `--follow`, the log stops at the rename. It works for one file at a
  time.

**Remember:** `git log --follow file`.
