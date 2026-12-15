# Answer: List what a branch changed since it split off

```sh
git diff --name-only main...feature > out.txt
```

- `git diff main..feature` (or `main feature`) compares the two tips, so it
  also shows main's newer changes, reversed.
- In `git log` the dots mean something else: `A..B` commits in B not in A,
  `A...B` commits in either but not both.

**Remember:** `git diff A...B` compares B with the merge base of A and B: only B's side.
