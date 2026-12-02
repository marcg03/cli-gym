# Answer: Grow a logical volume and its filesystem

```sh
lvextend -r -L +100M data/web
df -h /srv
```

- `-L +100M` adds, `-L 300M` sets the size, `-l +100%FREE` takes all that's free.
- `-r` (`--resizefs`) grows the filesystem in the same step. Without it you need
  `resize2fs /dev/data/web` (ext4) or `xfs_growfs /srv` (XFS).
- ext4 and XFS grow while mounted. Shrinking needs ext4 unmounted, and XFS can't.

**Remember:** `lvextend -r -L +size vg/lv`.
