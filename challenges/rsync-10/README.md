# Answer: Copy only the files a list names

```sh
rsync -a --files-from=ship.txt site/ out/
```

- `--files-from` reads paths relative to the source folder and implies `-R`
  (paths are kept) but not `-r`: a listed folder is copied without its
  contents unless you add `-r`. `--from0` reads a NUL-separated list.

**Remember:** `--files-from=FILE`.
