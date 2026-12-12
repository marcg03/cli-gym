# Answer: Check files against checksums

```sh
sha256sum -c --quiet SHA256SUMS > out.txt
```

- `-c` reads a checksum file and checks each file: `OK` or `FAILED`.
  `--quiet` prints only the failures. The exit status says whether all passed.

**Remember:** `sha256sum -c SHA256SUMS`.
