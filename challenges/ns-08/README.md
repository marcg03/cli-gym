# Answer: Keep a namespace without a process

```sh
touch /run/gym-net
unshare --net=/run/gym-net true
nsenter --net=/run/gym-net ip link       # enter it later
umount /run/gym-net                      # let it go
```

- A namespace lives while a process uses it or something holds it open: a
  bind mount of its `/proc/PID/ns/` file onto a file keeps it. `ip netns add`
  does the same under `/run/netns/`.

**Remember:** `unshare --net=FILE` (FILE must exist) bind-mounts the namespace.
