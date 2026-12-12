# Answer: List commits only on a branch

```sh
git -C repo log --format=%s main..feature > out.txt
```

- `A..B`: commits reachable from B but not from A, "what B adds". `A...B`
  in log: commits on either side but not both, so it also lists `main later`.
- In `git diff` the dots mean something else: `git diff A..B` is the same as
  `git diff A B`, and `git diff A...B` diffs from the merge base to B.

**Remember:** `git log main..feature` = what feature adds; `...` = both sides.
