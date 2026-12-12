# Answer: List commits on one branch only

```sh
git log main..feature --format=%s > out.txt
```

- `A..B` means reachable from B but not from A: what B has that A lacks.
  `git log feature..main` is the other way round.

**Remember:** `git log A..B` = in B, not in A.
