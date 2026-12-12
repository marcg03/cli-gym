# Answer: Stop tracking a file but keep it

```sh
git rm --cached secrets.env
git commit -m 'Stop tracking secrets.env'
```

- `--cached` removes it from the index only. Add it to `.gitignore` too. It is
  still in old commits: a leaked secret must be changed.

**Remember:** `git rm --cached file`.
