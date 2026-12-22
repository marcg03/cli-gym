# Filesystems

## label
What is a filesystem label, and where is it stored?
---
A short name you choose for a filesystem. It is a field in the filesystem's
own superblock, on the disk, not a mount option. It moves with the disk, and a
full copy of the filesystem has it too.

## label-lookup (medium)
Who turns `LABEL=data` into a device when you mount it: the kernel or
userspace?
---
Userspace. `mount` (through libblkid) reads the superblocks, finds the
filesystem with that label and gives the kernel the real device, like
`/dev/vda`. The `mount()` system call itself doesn't understand `LABEL=`.
udev reads the same field to make the links in `/dev/disk/by-label/`.

## label-uuid (medium)
How does a filesystem's label differ from its UUID?
---
- Label: optional, chosen by you, easy to read, nothing keeps it unique.
- UUID: always there, random, made by `mkfs`, unique unless you clone the disk.

Both are in the superblock, so both survive a change of device name. A new
`mkfs` replaces the UUID, and drops the label unless you give it again.

## label-length (medium)
How long can a label be on ext4, XFS, FAT and btrfs?
---
ext4 16 bytes, XFS 12, FAT 11 (uppercase is safest), btrfs 255. `e2label`
cuts a longer name to 16 with only a warning; the `mkfs` of the other three
refuses it.

## partlabel (medium)
What is the difference between `LABEL=` and `PARTLABEL=`?
---
`LABEL=` is the filesystem's name, in its superblock. `PARTLABEL=` is the
partition's name, in the GPT, outside the filesystem. So `mkfs` erases the
first and leaves the second. A disk with no partition table has no PARTLABEL.

## label-duplicate (medium, react)
Two disks have a filesystem labeled `data`. What does `mount LABEL=data /mnt`
do?
---
It mounts one of them, with no error or warning, and you don't choose which.
`/dev/disk/by-label/data` can point to only one too. `lsblk -f` shows both:
rename one, or mount by `UUID=`.
