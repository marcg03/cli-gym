# Answer: Tell if a folder is a mount point

```sh
mountpoint /srv/www       # /srv/www is not a mountpoint (exit 1)
findmnt /srv/www          # nothing, exit 1: only exact mount points match
findmnt -T /srv/www       # the mount that holds it: /srv
```

- `findmnt path` and `mountpoint` match a mount point only. `-T` (`--target`)
  walks up to the mount the path lives on.

**Remember:** `mountpoint -q dir`, `findmnt -T path`.
