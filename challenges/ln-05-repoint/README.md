# Answer: Point a link somewhere else

```sh
ln -sfn releases/v2 current
```

- `-f` replaces an existing link. But a link to a folder counts as the folder,
  so `ln -sf releases/v2 current` makes a new link inside `releases/v1`. `-n`
  treats the link as a plain file.

**Remember:** `ln -sfn` to repoint a folder link.
