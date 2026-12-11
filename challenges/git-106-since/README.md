# Answer: Show the commits of the last two weeks

```sh
git log --since='2 weeks ago' --format=%s
```

- `--since`/`--after` and `--until`/`--before` take git's loose date grammar:
  `'2 weeks ago'`, `2.weeks.ago`, `yesterday`, `'last friday'`, `2026-01-31`.
  They filter by committer date.

**Remember:** `git log --since='2 weeks ago'`.
