# Answer: Repoint a symbolic link to a folder

```sh
ln -sfn v2 current
```

- `ln -sf v2 current` follows `current` (a link to a folder) and makes `v1/v2`
  inside it. `-n` (`--no-dereference`) treats the link itself as the target;
  `-f` replaces it.
- cp and mv behave alike: `cp -T`, `mv -T` treat the target as a file, not a
  folder to copy into.

**Remember:** Repoint a folder link: `ln -sfn new link`.
