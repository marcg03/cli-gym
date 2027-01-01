# Answer: Search the files of an older commit

```sh
git grep -n host HEAD~2 > out.txt
```

- The commit comes after the pattern. Any name for a commit works: a hash, a
  tag, a branch. Nothing is checked out, and your working folder stays as it is.
- Without a commit, `git grep -n host` searches the tracked files of the working
  folder, and skips untracked ones.

**Remember:** `git grep -n pattern COMMIT`.
