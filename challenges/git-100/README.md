# Answer: Find where two branches split

```sh
git merge-base main feature > out.txt
```

- The merge base is the newest common ancestor, the starting point of a merge.
  `git merge-base --is-ancestor A B` tests ancestry in scripts.

**Remember:** `git merge-base A B`.
