# Answer: Find a swap file's resume offset

```sh
filefrag -v /mnt/swapfile | awk '$1 == "0:" { sub(/\.\./, "", $4); print $4 }' > out.txt
filefrag -v /mnt/swapfile | head -4
```

```
 ext:     logical_offset:        physical_offset: length:   expected: flags:
   0:        0..   16383:      34816..     51199:  16384:
```

- `resume_offset` is the first physical block of the file: `34816` here, in the
  first row's physical_offset.
- On btrfs use `btrfs inspect-internal map-swapfile -r /swapfile` instead:
  filefrag's numbers are wrong there.
- With `resume=` (the disk holding the file), it goes on the kernel command line.

**Remember:** `filefrag -v swapfile`, first physical offset.
