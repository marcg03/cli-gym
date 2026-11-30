# Answer: Ignore a kind of file

```sh
echo '*.log' >> .gitignore
git add .gitignore
git commit -m 'Ignore logs'
```

- `.gitignore` patterns: `*.log`, `build/` for a folder, `/top.txt` only at the
  root, `!keep.log` to un-ignore. Files already tracked stay tracked.

**Remember:** `.gitignore`, committed.
