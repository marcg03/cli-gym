# Answer: Skip folders while searching

```sh
find . -name node_modules -prune -o -name '*.js' -print > out.txt
```

- `-prune` stops find from entering a matched folder. Read it as "if
  node_modules, prune; otherwise, if *.js, print". Without the final `-print`,
  find prints the pruned folders too.

**Remember:** `-name X -prune -o ... -print`.
