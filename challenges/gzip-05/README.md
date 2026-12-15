# Answer: Read the original size of a gzip file

```sh
gzip -l dump.sql.gz | awk 'NR == 2 {print $2}' > out.txt
```

- `-l` reads the size stored in the trailer (modulo 4 GiB: wrong for bigger
  files). `zcat f.gz | wc -c` is always right but decompresses.

**Remember:** `gzip -l`: compressed and uncompressed size.
