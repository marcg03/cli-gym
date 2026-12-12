# Answer: Fix a mount that shows the wrong disk

```sh
lsblk -f                    # vda has LABEL data, vdb has scratch
grep /data /etc/fstab       # /dev/vdb /data ...
sed -i 's|^/dev/vdb /data|LABEL=data /data|' /etc/fstab
umount /data && mount -a
```

- `sda`, `vdb`, `nvme1n1` are given in the order disks are found: adding a disk,
  a USB stick or a firmware change can shift them.
- Mount by `UUID=` or `LABEL=` (or `/dev/disk/by-id/...`) in fstab, and the right
  filesystem is found wherever it is.

**Remember:** wrong or missing mounts after a hardware change: fstab uses device
names. Switch to `UUID=`.
