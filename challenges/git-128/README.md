# Answer: Delete build output but keep new files

```sh
git clean -fdqX
```

- Plain `git clean -f` removes untracked files that are not ignored; `-d`
  adds folders (without it `build/` stays); `-n` (dry run) lists what would
  go; `-i` asks.
- `-X` is the "make clean" of git: wipe `build/`, `*.o` and the like.

**Remember:** `git clean -fdX` removes only ignored files and folders; `-x` removes ignored and untracked.
