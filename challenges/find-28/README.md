# Answer: Find files with more than one name

```sh
find data -type f -links +1 > out.txt
```

- `-links N` tests the link count (`+N` more, `-N` fewer). Folders always
  have 2 or more (`.` and each subfolder's `..`), so keep `-type f`.
- `-samefile F` (or `-inum N`) finds the other names of one given file.
  `%n` in `-printf` prints the count.

**Remember:** `-links +1`: more than one hard link.
