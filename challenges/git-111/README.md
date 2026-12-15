# Answer: Summarize what changed since a release

```sh
git diff --stat v1.0 main > out.txt
```

- `--numstat` prints plain added/deleted counts (for scripts),
  `--shortstat` only the total line, `--name-only` / `--name-status` only
  paths. They all work with `git log` and `git show` too.
- The bar width follows the terminal; `--stat=100` sets it.

**Remember:** `git diff --stat A B`: one line per file with a +/- bar, plus a total.
