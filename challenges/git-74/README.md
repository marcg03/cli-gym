# Answer: Blame past a reformat

```sh
git blame -w -L 4,4 --porcelain app.py | sed -n 's/^author //p' > out.txt
git blame -w -L 4,4 app.py
```

- `-w` ignores whitespace changes, so a reformat doesn't take the blame.
  `--ignore-rev <hash>` skips any one commit.

**Remember:** `git blame -w`.
