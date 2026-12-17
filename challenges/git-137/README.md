# Answer: Roll a folder back for the next commit

```sh
git restore --source=stable --staged --worktree src
```

- `git restore` writes the working tree only by default (`-W`, `--worktree`); `-S` (`--staged`) writes the index only; both flags write both.
- Without `--source`, the working tree is restored from the index and `--staged` from `HEAD`. `-s REV` (`--source`) takes any commit, tag or tree.
- restore works in no-overlay mode: a file under PATH that REV doesn't have is deleted (here `src/lexer.py`).
- Gotcha: `git checkout stable -- src` writes index and working tree too, but in overlay mode: it only adds and overwrites, so `src/lexer.py` stays. `git checkout --no-overlay stable -- src` matches restore.
- `git diff --cached` shows what the next commit will change.

**Remember:** `git restore -s REV -SW PATH` makes PATH exactly REV's version in the index and the working tree, deleting files REV didn't have.
