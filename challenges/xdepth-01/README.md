# Answer: Limit search depth in fd and find

```sh
fd -d 2 -e md . proj > fd.txt
find proj -maxdepth 2 -name '*.md' > find.txt
```

- Both count a direct child of the start folder as depth 1. fd says `-d` /
  `--max-depth`, find `-maxdepth` (a global option: put it before the tests),
  rg `--max-depth`, du `-d` / `--max-depth`, tree `-L`.
- `git clone --depth` is about history, not folders.

**Remember:** Depth: fd `-d`, find `-maxdepth`, du `-d`, tree `-L`, rg `--max-depth`.
