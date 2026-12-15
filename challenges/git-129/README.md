# Answer: Make a new file show up in git diff

```sh
git add -N new.py
```

- `git diff` then shows the file as new, and `git add -p` can stage parts
  of it. `git commit -a` would include it.
- `-N` is also needed before `git diff` reviews of new files in scripts.

**Remember:** `git add -N` (intent to add) records a path in the index with no content.
