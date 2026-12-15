# Answer: Compress but keep the original

```sh
gzip -k data.csv
```

- gzip replaces the file by default. `-k` keeps it; `-c` writes to stdout
  (`gzip -c f > other.gz`), leaving the file alone too.

**Remember:** `gzip -k`: keep the input.
