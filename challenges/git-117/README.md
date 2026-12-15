# Answer: Find the branches that contain a fix

```sh
git branch --contains 754045e > out.txt
```

- `--no-contains` lists the others; `git tag --contains` does it for tags
  (which releases have the fix?).
- `--merged` / `--no-merged` ask the reverse: branches whose tips are (not)
  in the current branch.
- A cherry-picked copy is another commit (new hash): main has the same fix
  but doesn't contain 754045e. `git cherry` and `git log --cherry-mark` spot
  such copies by their patch.

**Remember:** `git branch --contains COMMIT` lists branches whose history includes COMMIT.
