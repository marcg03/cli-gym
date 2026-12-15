# Answer: See a change word by word

```sh
git diff --word-diff README.md > out.txt
```

- Good for prose and long lines, where a one-word edit otherwise shows as a
  whole removed and added line.
- `--word-diff=color` uses colors instead of markers; `--word-diff-regex`
  defines what a word is; `--color-words` is short for color mode.

**Remember:** `git diff --word-diff` shows `[-old-]{+new+}` words inside lines.
