# Answer: Compare two versions of a branch

```sh
git range-diff main feature-v1 feature-v2 > out.txt
```

- It pairs up the commits of two versions of a series and shows what changed in
  each: the tool for reviewing a re-pushed branch. `A...B` works too.

**Remember:** `git range-diff base old new`.
