# Answer: Cut off the network four ways

```sh
# unshare.sh
unshare -n "$@"
# bwrap.sh
bwrap --bind / / --dev /dev --unshare-net "$@"
# systemd.sh
systemd-run -P -q -E PATH -p PrivateNetwork=yes "$@"
# podman.sh
podman run --rm --network none gym-app:1 "$@"
```

- The same kernel feature at every level: a new network namespace, which holds
  only `lo`. The tools differ in what else they do and in how you ask.
- `/proc/net/dev` lists the devices of the reader's network namespace.

**Remember:** No network = a new network namespace, whatever the tool.
