# Answer: Compress the same way every time

```sh
gzip -nk report.txt
```

- By default gzip stores the original name and modification time in the
  header, so two compressions of the same content can differ. `-n`
  leaves both out; `-N` restores them on decompression. Reproducible builds
  rely on `-n`.

**Remember:** `gzip -n`: no name, no timestamp.
