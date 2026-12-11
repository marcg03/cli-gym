# Answer: Stack a writable layer on a read-only one

```sh
mount -t overlay overlay -o lowerdir=/srv/ovl/lower,upperdir=/srv/ovl/upper,workdir=/srv/ovl/work /srv/ovl/merged
```

- overlayfs shows the upper layer over the lower ones as one tree. Reads fall
  through to the lower layer; writes go to the upper. The work folder must be
  empty and on the same file system as the upper.
- It is how container images work: read-only image layers plus one writable
  layer per container.

**Remember:** `mount -t overlay overlay -o lowerdir=,upperdir=,workdir= DIR`.
