# Answer: Find the device behind a mount

```sh
findmnt /media/archive                 # TARGET SOURCE FSTYPE OPTIONS
findmnt -n -o SOURCE /media/archive > out.txt    # /dev/vdb
```

- `-o` picks the columns, `-n` drops the header line. The usual ones: TARGET
  (the mount point), SOURCE (the device), FSTYPE, OPTIONS, FSROOT. `findmnt -h`
  lists them all.

**Remember:** `findmnt -no SOURCE dir`.
