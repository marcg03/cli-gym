# Answer: Overwrite a file but keep a backup

```sh
cp -b new.conf app.conf
```

- `-b` renames the file about to be overwritten to `name~`. `--suffix=.bak`
  changes the suffix; `--backup=numbered` keeps `name.~1~`, `name.~2~`...
  `mv -b` and `ln -b` work the same way.

**Remember:** `cp -b`: back up the target as `name~`.
