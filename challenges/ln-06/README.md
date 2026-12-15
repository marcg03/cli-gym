# Answer: Make a relative symlink without counting dots

```sh
ln -sr media/logo.png www/html/assets/logo.png
```

- A symlink's text is resolved from the link's own folder. `-r`
  (`--relative`) takes both paths as you'd type them from here and writes
  the right `../../../media/logo.png`.
- `realpath --relative-to=DIR FILE` prints such a path.

**Remember:** `ln -sr`: relative symlink, computed for you.
