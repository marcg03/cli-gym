# Answer: Blame code that moved between files

```sh
git blame -C --line-porcelain util.py | sed -n 's/^author //p' | sed -n 4p > out.txt
git blame -C util.py
```

- `-M` detects lines moved within a file, `-C` from other files changed in the
  same commit (`-C -C` any commit). Without them, the mover gets the blame.
- Moves are found only in blocks of 40 or more characters, so blaming just one
  line with `-L` can miss them.

**Remember:** `git blame -C -M`.
