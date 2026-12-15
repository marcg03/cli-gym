# Answer: Start working on a branch from the server

```sh
git switch -q release
```

- This guess (`--guess`, on by default) works when exactly one remote has
  that branch. Long form: `git switch -c release --track origin/release`.
- Fetch first so `origin/release` exists.

**Remember:** `git switch NAME` creates NAME from `origin/NAME`, tracking it, when only the remote has it.
