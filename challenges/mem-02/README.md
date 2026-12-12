# Answer: See how much of a file is cached

```sh
fincore -nbo RES /data/big | tr -d ' ' > out.txt
fincore /data/big           # RES 24M  PAGES 6144  SIZE 64M
fincore -b /data/big        # in bytes
```

- The kernel keeps file contents it has read in free memory, the page cache: the
  "buff/cache" column of `free`. Reading a cached file again costs no disk I/O.
- That memory is given back as soon as programs need it, so a "full" RAM that is
  mostly cache is healthy.

**Remember:** `fincore file`.
