# Answer: Copy only some files

```sh
rsync -a --include '*/' --include '*.md' --exclude '*' -m site/ notes/
```

- Filters apply in order, first match wins. `--exclude '*'` alone would also
  exclude folders, so rsync would never look inside them: include `*/` first.
  `-m` (`--prune-empty-dirs`) drops folders left empty.

**Remember:** include `*/`, include wanted, exclude `*`: order matters.
