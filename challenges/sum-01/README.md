# Answer: Make checksums

```sh
sha256sum *.iso > SHA256SUMS
```

- One line per file: the hash, two spaces, the name. Any change to a file
  changes its hash. `md5sum` and `sha1sum` work the same, but are not safe.

**Remember:** `sha256sum files > SHA256SUMS`.
