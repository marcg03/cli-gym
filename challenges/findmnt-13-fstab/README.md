# Answer: Read fstab with findmnt

```sh
findmnt -s -n -o SOURCE /media/old > out.txt
findmnt -s /media/old     # one entry: LABEL=archive  /media/old  ext4  noauto,nofail
findmnt -k                # the kernel's table: what is mounted now (the default)
```

- `-s` (`--fstab`) shows what should be mounted, `-k` what is.

**Remember:** `findmnt -s`.
