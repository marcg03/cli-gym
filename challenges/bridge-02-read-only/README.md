# Answer: Make the root read-only four ways

```sh
# unshare.sh
unshare -m sh -c 'mount -o remount,bind,ro / && exec "$@"' sh "$@"
# bwrap.sh
bwrap --ro-bind / / --dev /dev "$@"
# systemd.sh
systemd-run -P -q -E PATH -p ProtectSystem=strict "$@"
# podman.sh
podman run --rm --read-only gym-app:1 "$@"
```

- A read-only bind mount in a new mount namespace each time: by hand
  (`remount,bind,ro` only touches that namespace's copy), bwrap's
  `--ro-bind`, systemd's `ProtectSystem=strict`, podman's `--read-only` (no
  writable layer).

**Remember:** Read-only root = a read-only mount in a new mount namespace.
