# Answer: Find a disk's exact size

```sh
lsblk /dev/vda           # 96M: rounded, for people
lsblk -b /dev/vda        # in bytes
lsblk -bndo SIZE /dev/vda > out.txt   # only the number: -n no header, -d nothing that sits on it, -o columns
```

- `blockdev --getsize64 /dev/vda` gives the same number.

**Remember:** `lsblk -b` for bytes, `-o` to pick columns.
