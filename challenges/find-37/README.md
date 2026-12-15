# Answer: Remove every empty folder

```sh
find tree -mindepth 1 -type d -empty -delete
```

- `-delete` turns on `-depth`: find visits `a/b/c` before `a/b` before `a`,
  so each folder is already empty when its turn comes.
- `-mindepth 1` spares `tree` itself. `-empty` matches empty files too, hence
  `-type d`. `-delete` and `-prune` don't mix: `-depth` disables `-prune`.

**Remember:** `-type d -empty -delete`.
