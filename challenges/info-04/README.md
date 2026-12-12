# Answer: Save a whole manual as text

```sh
info --subnodes sed -o sed.txt
```

- `-o` alone writes one node; `--subnodes` adds every node below it, in menu
  order: from the top, the whole manual. Handy to read with grep or less.

**Remember:** `info --subnodes MANUAL -o FILE`.
