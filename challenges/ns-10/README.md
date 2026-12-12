# Answer: Mount something only one process sees

```sh
unshare -m sh -c 'mount -t tmpfs none /srv; exec sleep 1000' &
```

- Mounts made in a new mount namespace stay there. `unshare -m` also makes
  every mount private first, so nothing propagates back.

**Remember:** `unshare -m` then mount inside.
