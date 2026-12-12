# Answer: Find the file behind a page

```sh
man -w 7 systemd.time
```

- `-w` (`--where`) prints the source file instead of showing it: a roff file,
  usually gzipped, under `.../share/man/manN/`.

**Remember:** `man -w`.
