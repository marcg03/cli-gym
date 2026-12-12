# Answer: Find the file of a manual

```sh
info -w sed
```

- `-w` (`--where`) prints the file instead of opening it. info looks in
  `INFOPATH` and the folders it knows, such as `../share/info` next to each
  folder on `PATH`.

**Remember:** `info -w MANUAL`.
