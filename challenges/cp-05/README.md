# Answer: Copy files with their folder path

```sh
cp --parents src/net/http.c src/db/pg.c bak
```

- `--parents` appends each source path, as given, to the target folder and
  creates the folders in between. `rsync -R` does the same.

**Remember:** `cp --parents`: keep the source path under the target.
