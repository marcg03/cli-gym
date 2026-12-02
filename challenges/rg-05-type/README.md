# Answer: Search only one language

```sh
rg -t js port
```

- `-t TYPE` searches only that type, `-T TYPE` excludes it. `rg --type-list`
  lists the types and their globs (`js: *.js, *.jsx, ...`).

**Remember:** `-t type`, `-T type`, `--type-list`.
