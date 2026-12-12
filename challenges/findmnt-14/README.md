# Answer: Find the broken fstab line

```sh
findmnt --verify 2>&1 | awk '/^\// { t = $1 } /ext5/ { print t; exit }' > out.txt
# /media/new
#    [E] unknown filesystem type 'ext5'
findmnt --verify --verbose     # every check, also the passing ones
```

- It checks each line: does the device exist, is the type known, is the target
  a folder, are lines in a sane order. Run it after every edit of fstab,
  before a reboot shows you.

**Remember:** `findmnt --verify`.
