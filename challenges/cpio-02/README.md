# Answer: Unpack a cpio archive

```sh
cpio -id < site.cpio
```

- `-i` extracts (copy-in). `-d` creates the folders the files need: without it,
  a file in a folder the archive has no entry for fails with "Cannot open".
- `-v` lists names as they come out; `-u` overwrites newer files; `-m` keeps
  modification times.

**Remember:** `cpio -idv < archive.cpio`.
