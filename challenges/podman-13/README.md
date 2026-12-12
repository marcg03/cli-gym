# Answer: Find where a rootless container's uids land

```sh
su - alice
podman unshare cat /proc/self/uid_map
#          0       1000          1
#          1     100000      65536
echo 100000 > ~/out.txt
```

- Rootless podman maps the container's root to your own uid, and uids from 1 up
  to your range in `/etc/subuid` (through `newuidmap`). `podman unshare` runs a
  command in that user namespace.

**Remember:** `podman unshare cat /proc/self/uid_map`.
