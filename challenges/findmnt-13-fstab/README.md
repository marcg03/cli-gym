# Answer: Read fstab with findmnt

```sh
findmnt -s                # read /etc/fstab, as a table
findmnt -s /media/old     # one entry: LABEL=archive  /media/old  ext4  noauto,nofail
findmnt -k                # the kernel's table: what is mounted now (the default)
```

- `-s` (`--fstab`) shows what should be mounted, `-k` what is.

**Remember:** `findmnt -s`.
