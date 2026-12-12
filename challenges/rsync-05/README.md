# Answer: Copy files rsync thinks are unchanged

```sh
rsync -ac data/ copy/
```

- By default rsync skips a file when its size and mtime match ("quick check").
  `-c` compares checksums instead: slower, but it catches same-size edits with
  a preserved or faked time.

**Remember:** rsync skips same size + mtime; `-c` checksums.
