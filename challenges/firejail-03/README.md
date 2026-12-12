# Answer: Cut a firejail sandbox off the network

```sh
firejail --quiet --noprofile --net=none "$@"
```

- A new network namespace with only `lo`. `--net=eth0` gives it its own
  macvlan interface instead.

**Remember:** `--net=none`.
