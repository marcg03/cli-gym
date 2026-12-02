# Answer: Delete all files but some

```sh
shopt -s extglob
rm build/!(*.keep)
```

- extglob adds `!(pat)` (anything but), `@(a|b)` (one of), `*(pat)`, `+(pat)`,
  `?(pat)`. Check with `echo build/!(*.keep)` before `rm`.

**Remember:** `shopt -s extglob`; `!(pattern)`.
