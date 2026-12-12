# Answer: A file the flake can't see

```sh
git -C site add page.html
```

- A flake in a git repository is copied to the store with only the files git
  tracks; untracked ones don't exist for it. Staging is enough, no commit
  needed (`git add -N` works too).
- The classic newcomer trap: a new module or file that "isn't found".

**Remember:** flake in git? `git add` new files.
