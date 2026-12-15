# df

## basics
What does `df -h` show, and `df PATH`?
---
Each mounted filesystem: size, used, available, use%, mount point, in human
units. `df PATH` shows only the filesystem holding PATH.

## columns (medium)
`-T`, `-i`, `--output`?
---
- `-T`: add the filesystem type.
- `-i`: inodes instead of blocks (a disk can be "full" with free space when
  inodes run out).
- `--output=source,fstype,size,used,avail,pcent,ipcent,target`: pick columns.

## filters (medium)
`-x TYPE`, `-t TYPE`, `-l`, `-a`?
---
`-x tmpfs` hides a type, `-t ext4` shows only one, `-l` local filesystems
only, `-a` includes pseudo and duplicate filesystems.

## df-vs-du (medium, react)
Why can df say the disk is full while du finds far less?
---
df asks the kernel (statfs) about the whole filesystem; du adds up files it
can see. Space held by deleted-but-open files, files hidden under a mount
point, and reserved blocks (5% for root on ext4) count in df only.
