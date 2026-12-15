# Answer: Print a file's modification date

```sh
date -r build.log +%F > out.txt
```

- `-r` (`--reference`) shows the file's mtime instead of now, in any
  `+FORMAT`. `stat -c %y` gives it too, but only in one format.

**Remember:** `date -r FILE`: FILE's modification time.
