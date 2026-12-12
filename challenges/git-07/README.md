# Answer: See staged changes

```sh
git diff --staged > out.txt      # --cached is the same
```

- `--staged` compares the staging area with the last commit: exactly what
  `git commit` would record. `git diff HEAD` shows both kinds together.

**Remember:** `git diff --staged` = what will be committed.
