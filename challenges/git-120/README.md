# Answer: Merge and let one side win conflicts

```sh
git merge -q -X theirs --no-edit feature
```

- `-X ours` / `-X theirs` are options of the default strategy: they only
  decide conflicting hunks. Non-conflicting changes from both sides merge
  as usual.
- `git checkout --theirs FILE` instead takes the whole file from their side,
  dropping your other changes in it. `-s ours` (a strategy) ignores the other
  branch completely.

**Remember:** `git merge -X theirs B`: in conflicting hunks only, take B's side.
