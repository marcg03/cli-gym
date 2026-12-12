# Answer: Put aside new files too

```sh
git stash -u
```

- Plain `git stash` leaves untracked files behind. `-u` (`--include-untracked`)
  takes them too.

**Remember:** `git stash -u`.
