# Answer: List commits briefly

```sh
git log --oneline > out.txt
```

- One line per commit: short hash and subject, newest first. Add `--graph` to see
  branches and `--all` for every branch.

**Remember:** `git log --oneline --graph --all`.
