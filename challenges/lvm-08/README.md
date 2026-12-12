# Answer: Fix a filesystem smaller than its volume

```sh
lvs data/web        # 300 MiB
df -h /srv          # ~190 MiB
resize2fs /dev/data/web      # grows ext4 to fill the volume, mounted or not
```

- Growing a volume (or a partition, or a cloud disk) doesn't grow the filesystem
  on it. The usual cause: `lvextend` without `-r`.
- XFS: `xfs_growfs /srv`. Btrfs: `btrfs filesystem resize max /srv`.

**Remember:** volume bigger than `df` shows: grow the filesystem.
