# Answer: Save one node of a manual

```sh
info coreutils 'sleep invocation' -o out.txt
```

- An info manual is a tree of nodes (sections). `info MANUAL NODE` opens one
  node; `-o FILE` writes it out instead (`-o -` to standard output).
- `info sleep` gets there too: the top menu (dir) has an entry for it.

**Remember:** `info MANUAL 'NODE'`, `-o FILE`.
