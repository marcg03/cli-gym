# Answer: Pass grep's file list to xargs safely

```sh
grep -rlZ DRAFT docs | xargs -0 rm --
```

- `-Z` (`--null`) ends each *file name* that grep prints (with `-l`, or before
  matches) with NUL. `-z` is something else: it reads *input* as NUL-separated
  records instead of lines.
- Each tool has its own letter: `find -print0`, `grep -Z`, `rg -0`, `fd -0`, `git
  ls-files -z`, `du -0`, `sort -z`, `xargs -0`, `read -d ''`.

**Remember:** grep's NUL output is `-lZ` (`--null`); `-z` reads NUL input.
