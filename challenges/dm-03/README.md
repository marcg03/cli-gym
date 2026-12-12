# Answer: Fix a device that returns I/O errors

```sh
dmesg | tail                  # Buffer I/O error on dev dm-0
dmsetup table data            # the second half: error
dmsetup reload data --table "0 262144 linear /dev/vda 0"   # load the new table
dmsetup resume data           # switch to it
```

- I/O errors on a dm device can come from its table, not the disk: check
  `dmsetup table` before blaming hardware.
- `reload` loads a table on the side, `resume` swaps it in. LVM does this on every
  `lvextend`.

**Remember:** `dmsetup table`, then `dmsetup reload` + `resume`.
