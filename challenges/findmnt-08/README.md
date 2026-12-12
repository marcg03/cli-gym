# Answer: Get mount points without the tree

```sh
findmnt -o TARGET          # a tree: └─/persist
findmnt -l -o TARGET       # a list, no tree
findmnt -rn -o TARGET > out.txt      # raw: no alignment, odd characters escaped (\x20)
```

- `-l` is for reading, `-r` for scripts: one entry per line, columns split by a
  single space. Add `-n` to drop the header.

**Remember:** `findmnt -rn` in scripts.
