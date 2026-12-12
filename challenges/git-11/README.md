# Answer: Filter commits by author

```sh
git log --author=Ana --format=%s > out.txt
```

- `--author=` matches a regular expression against the name and email.
  `--since='2 weeks ago'` and `--until=` filter by date.

**Remember:** `git log --author=name`.
