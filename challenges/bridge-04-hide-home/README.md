# Answer: Hide /home four ways

```sh
# unshare.sh
unshare -m sh -c 'mount -t tmpfs none /home && exec "$@"' sh "$@"
# bwrap.sh
bwrap --bind / / --dev /dev --tmpfs /home "$@"
# systemd.sh
systemd-run -P -q -E PATH -p ProtectHome=tmpfs "$@"
# nsjail.sh
nsjail -Mo -Q -c / -E PATH -T /home -- "$@"
```

- A tmpfs mounted over `/home` in a new mount namespace each time.
  `ProtectHome=yes` would hide it too, but as an inaccessible folder rather than
  an empty one.

**Remember:** Hide a path = mount over it in a new mount namespace.
