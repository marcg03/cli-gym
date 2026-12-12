# Answer: Index your own man pages

```sh
mandb ~/man
```

- apropos and whatis read an index (`index.db`) that `mandb` builds; man itself
  finds a new page without it.
- Run as root with no folder, mandb only updates the system folders and skips
  users' folders such as `~/man`: name the folder, or use `mandb --user-db`.

**Remember:** `mandb FOLDER` after adding pages.
