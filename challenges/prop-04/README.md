# Answer: Make one mount private

```sh
mount --make-private /srv/data
findmnt -o TARGET,PROPAGATION /srv/data
```

- `--make-shared`, `--make-slave`, `--make-private` and `--make-unbindable`
  change one mount; the `--make-r...` forms change the whole subtree.

**Remember:** `mount --make-private MOUNTPOINT`.
