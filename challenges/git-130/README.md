# Answer: Commit on someone else's behalf

```sh
git commit -q --author='Ana Ruiz <ana@example.com>' -m 'Fix the typo'
```

- Every commit has an author (who wrote it) and a committer (who made the
  commit). `git log --format='%an / %cn'` shows both.
- `--date=...` sets the author date; `git commit --amend --reset-author`
  takes the authorship over.

**Remember:** `git commit --author='Name <email>'` sets the author; you stay the committer.
