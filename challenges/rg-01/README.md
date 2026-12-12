# Answer: Search a tree

```sh
rg -n TODO > out.txt
```

- `rg PATTERN [PATH]` searches recursively by default, with line numbers on a
  terminal (`-n` forces them in a pipe). The pattern is a regular expression.
- It skips hidden files, binary files, and paths in `.gitignore`, `.ignore` and
  `.rgignore`: here `.env` and `build/` are left out.
- With no path and a pipe as input, rg searches the pipe instead of the
  folder. In scripts, give the path: `rg TODO .`.

**Remember:** `rg pattern`; hidden and ignored files are skipped.
