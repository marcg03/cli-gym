# Answer: Treat each file separately

```sh
sed -s -n '$p' logs/*.log > out.txt
```

- By default sed reads all files as one stream: `$` is the last line of the
  last file and line numbers keep counting. `-s` (`--separate`) restarts both
  per file; `-i` implies it. `F` prints the current file name.

**Remember:** `sed -s`: each file on its own (`$` = each file's last line).
