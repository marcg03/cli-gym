# Answer: Make a logical volume

```sh
lvcreate -L 100M -n web data     # -L size, -n name, then the group
lvs
mkfs.ext4 /dev/data/web          # then use it like a partition
```

- `-l 100%FREE` takes all the free space instead of a size.

**Remember:** `lvcreate -L size -n name vg`.
