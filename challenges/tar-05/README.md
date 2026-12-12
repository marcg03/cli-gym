# Answer: Pack and compress

```sh
tar -czf logs.tar.gz logs
```

- `-z` compresses with gzip (`.tar.gz` or `.tgz`). `-j` uses bzip2, `-J` xz.
- When extracting, recent tar detects the compression on its own.

**Remember:** `tar -czf x.tar.gz dir`.
