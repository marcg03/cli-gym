# Answer: Compare disk use with file size

```sh
du -b vm.img | cut -f1 > out.txt
```

- du measures allocated blocks: a sparse file (holes never written) uses
  far less than its size. `--apparent-size` reports the size instead; `-b` is
  that in bytes.
- `ls -ls` shows both: blocks on the left, size in the middle.

**Remember:** `du --apparent-size` (`-b` = in bytes).
