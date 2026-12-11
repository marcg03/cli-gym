# Answer: Stack two read-only layers

```sh
mount -t overlay overlay -o lowerdir=/srv/ovl/patch:/srv/ovl/base /srv/ovl/merged
```

- `lowerdir=A:B:C` lists layers from top to bottom: the leftmost wins. Without
  `upperdir` the overlay is read-only and needs no work folder.

**Remember:** `lowerdir=top:...:bottom`: leftmost wins.
