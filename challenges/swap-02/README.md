# Answer: Add swap

```sh
mkswap /dev/vda
swapon /dev/vda
swapon --show
free -h
```

- At boot: `UUID=... none swap defaults 0 0` in fstab.
- A swap file works too: `fallocate -l 1G /swapfile; chmod 600 /swapfile;
  mkswap /swapfile; swapon /swapfile` (on btrfs: `btrfs filesystem mkswapfile`).
- `swapoff` moves the pages back to memory, then stops using it.

**Remember:** `mkswap`, then `swapon`.
