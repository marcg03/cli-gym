# Answer: Put aside the changes of one file only

```sh
git stash push -q -- config.ini
```

- `-m 'msg'` names the stash; `-p` picks hunks interactively; `-k`
  (`--keep-index`) stashes but leaves staged changes in place; `-u`
  includes untracked files.
- Plain `git stash` is `git stash push` of everything.

**Remember:** `git stash push -- PATH` stashes only those paths.
