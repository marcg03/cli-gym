# Answer: List the tracked files

```sh
git ls-files > out.txt
```

- Only tracked files; `-o` lists untracked ones, `-o -i --exclude-standard` the
  ignored ones.

**Remember:** `git ls-files`.
