# Answer: Add a file to an existing archive

```sh
tar -rf dist.tar CHANGELOG
tar -tf dist.tar > out.txt
```

- `-r` appends members at the end; `-u` appends only files newer than their
  copy in the archive (the old copy stays, the last one wins on
  extraction). Neither works on compressed archives.

**Remember:** `tar -r`: append.
