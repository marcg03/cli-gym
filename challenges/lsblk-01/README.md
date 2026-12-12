# Answer: List block devices

```sh
lsblk -dn -o NAME > out.txt
```

- `lsblk` shows disks and their partitions as a tree. `-d` disks only, `-n` no
  header, `-o` columns (`NAME,SIZE,TYPE,FSTYPE,MOUNTPOINTS`), `-f` filesystems.

**Remember:** `lsblk`, `-d`, `-f`, `-o`.
