# Answer: Skip one folder but not its namesakes

```sh
find project -path project/build -prune -o -type f -print > out.txt
```

- `-name build` would prune every `build`. `-path` compares the whole path, so
  it picks out one folder.
- The pattern must match the path as find prints it, starting point included:
  from `find .` it is `-path ./build`, and plain `build` never matches. No
  slash at the end either.

**Remember:** `-path START/dir -prune`, written as find prints it.
