# Answer: Sort names ignoring letter case

```sh
LC_ALL=C sort -f names.txt > out.txt
```

- In the C locale, uppercase sorts before all lowercase. `sort -f` (fold case)
  compares as if all were uppercase. Many locales ignore case already, which
  hides the problem.
- `-f` elsewhere: `rm -f` / `cp -f` force, `tail -f` follow, `cut -f` fields,
  `tar -f` archive file, `grep -f` patterns from a file, `ssh -f` go to
  background.

**Remember:** `sort -f` folds case; `-f` is force only in rm, cp, mv, ln.
