# Answer: Partition a disk

```sh
fdisk /dev/vda      # g (new GPT), n (new partition, Enter for every default), w (write)
lsblk /dev/vda
```

or, in one line: `parted -s /dev/vda mklabel gpt mkpart data 1MiB 100%`, or
`sgdisk -n 1:0:0 /dev/vda`.

- GPT is the partition table of every modern disk. MBR (`o` in fdisk) is the old
  one, limited to 2 TiB and four primary partitions.
- Partitions appear as `vda1`, `vda2`... (`nvme0n1p1` on NVMe).

**Remember:** `fdisk dev`: `g`, `n`, `w`.
