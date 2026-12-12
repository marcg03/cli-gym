# Answer: See unstaged changes

```sh
git diff > out.txt
```

- `git diff` compares your files with the staging area: what `git add` would
  still add. Staged changes don't show here.

**Remember:** `git diff` = not staged yet.
