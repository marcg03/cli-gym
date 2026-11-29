# Answer: Find files by name

```sh
find project -name '*.log' > out.txt
```

- `-name` keeps the paths whose last part (the file name) matches a pattern, with
  the same `*` and `?` as in the shell.
- Quote the pattern. Without quotes, the shell expands `*.log` itself before find
  runs, if any `.log` files sit in the current folder.

**Remember:** `find dir -name '*.log'`, with the quotes.
