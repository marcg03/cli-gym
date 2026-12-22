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

## label-convention (medium)
Is the filesystem label a standard shared by all filesystems?
---
Only a convention. Each filesystem that has one defines its own field: its
own place in the superblock, its own maximum length, its own tool to change it
(`e2label` works only on ext2/3/4, `xfs_admin -L` only on XFS). It looks uniform
because libblkid (userspace) knows every format and shows them all as `LABEL`,
for `blkid`, `lsblk -f`, `mount` and udev.

## option-layers (medium)
Who can interpret an option you pass to `mount -o`?
---
- Userspace, never sent to the kernel: `nofail`, `noauto`, `_netdev`, `user`,
  `x-systemd.*` (read by `mount` or systemd).
- The kernel's VFS, the same for every filesystem: `ro`, `nosuid`, `nodev`,
  `noexec`, `noatime`. `mount` turns them into flags (`MS_RDONLY`...).
- The filesystem's driver, only its own: ext4 `data=journal`, XFS `logbufs=8`.
  `mount` passes the text through without understanding it.

## option-unknown (medium, react)
`mount` says "wrong fs type, bad option, bad superblock". You suspect an option.
How do you find which one?
---
Look at `dmesg`: the filesystem's driver names it, like `ext4: Unknown parameter
'logbufs'` (an XFS option given to ext4). `mount` can't say, because the kernel
returned only `EINVAL`.

## mkfs-options (medium)
Are `mkfs` options the same for every filesystem?
---
No. `mkfs.ext4`, `mkfs.xfs`, `mkfs.btrfs` and `mkfs.vfat` are separate programs, each
with its own options: `-N` sets the number of inodes on ext4 and is an error on
XFS; the label is `-L` on the first three and `-n` on vfat. `mkfs -t TYPE` only
runs `mkfs.TYPE`.

## option-persistence (medium)
What is the difference between a `mkfs` option and a mount option?
---
A `mkfs` option shapes what is written on the disk (block size, inode count,
label) and stays. A mount option lasts for that mount only; `/etc/fstab` just
gives it again each time. ext4 can also store default mount options in its
superblock: `tune2fs -o journal_data dev`.

## detect-type (medium)
`mount /dev/vda /mnt`, with no `-t`: who finds out that it is ext4?
---
Userspace. `mount` (through libblkid) recognizes the magic number and calls
`mount("/dev/vda", "/mnt", "ext4", ...)`. The kernel doesn't guess: it needs
the name, and `auto` is not one it knows (`ENODEV`).

## driver-setup (medium)
What does the kernel do with the type name `mount()` gives it?
---
1. It looks the name up in its list of registered filesystems (`cat
   /proc/filesystems`). If it's missing, it asks for the module `fs-<name>`
   and looks again; still missing is `ENODEV`.
2. That driver reads the superblock and checks its own magic number. A wrong
   one is `EINVAL`.
3. It fills in a VFS superblock and the root folder's inode, with pointers to its
   own functions. From then on the VFS calls those.

## magic (hard)
Where is ext4's magic number, and does it identify ext4?
---
`0xEF53`, 2 bytes at offset 1080: the superblock starts at 1024, and the field is
at 56 in it. ext2, ext3 and ext4 share it, so libblkid looks at the superblock's
feature flags to tell them apart.

## no-magic (medium, react)
`mount /dev/vda /mnt` fails with "wrong fs type, bad option, bad superblock", and
`blkid /dev/vda` prints nothing. What does that tell you?
---
No known magic number was found: the disk is blank, its superblock is
damaged, or the filesystem is elsewhere (in a partition like `/dev/vda1`).
`mount` then tried the types in `/proc/filesystems` one by one, and
each driver refused.

## root-type (hard)
Without an initrd there is no `mount` program yet. How does the kernel know the
root filesystem's type?
---
It tries every registered block filesystem in turn until one accepts the disk.
`rootfstype=ext4` on the kernel command line gives it the list to try instead.
The driver must be built in, since modules would be on the disk it can't
read yet.
