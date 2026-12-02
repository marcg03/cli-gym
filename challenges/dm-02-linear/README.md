# Answer: Map part of a disk with device-mapper

```sh
blockdev --getsz /dev/vda                     # size in 512-byte sectors: 262144
dmsetup create half --table "0 131072 linear /dev/vda 0"
lsblk /dev/vda                                # half shows under vda
dmsetup remove half
```

- The table line: start, length, target, then the target's arguments: for `linear`,
  the device and the offset on it.
- Other targets: `error` (fails every I/O), `zero`, `crypt`, `snapshot`, `thin`,
  `delay` and `flakey` (to test how software handles bad disks).

**Remember:** `dmsetup create name --table "start len linear dev offset"`.
